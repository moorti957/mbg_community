// lib/features/field_notes/services/saved_resources_service.dart
//
// Single source of truth for bookmarks. Every screen listens to the same
// instance, so the bookmark icon, the Field Notes screen and My Saved
// Resources stay in sync. Persisted with shared_preferences.

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/field_resource.dart';

class SavedResourcesService extends ChangeNotifier {
  SavedResourcesService._();

  static final SavedResourcesService instance = SavedResourcesService._();

  static final String _storageKey = 'mbg.saved_resources.v1';

  /// Newest first. Ids are unique — enforced on every write.
  final List<FieldResource> _items = [];

  Future<void>? _loading;
  bool _loaded = false;
  Object? _error;

  bool get isLoaded => _loaded;
  bool get isLoading => _loading != null && !_loaded;
  Object? get error => _error;

  List<FieldResource> get items => List.unmodifiable(_items);
  int get count => _items.length;

  bool isSaved(String id) => _items.any((r) => r.id == id);

  /// Safe to call many times (from main() and from each screen).
  Future<void> ensureLoaded() => _loading ??= _load();

  /// Re-read storage after a failed load.
  Future<void> retry() {
    _loading = null;
    _error = null;
    _loaded = false;
    notifyListeners();
    return ensureLoaded();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      final seen = <String>{};
      final loaded = <FieldResource>[];

      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final entry in decoded) {
            if (entry is! Map) continue;
            try {
              final snapshot = FieldResource.fromJson(
                Map<String, dynamic>.from(entry),
              );
              if (!seen.add(snapshot.id)) continue; // drop duplicates
              // Prefer the current catalogue copy so content edits appear;
              // fall back to the stored snapshot if the item was retired.
              loaded.add(FieldResources.byId(snapshot.id) ?? snapshot);
            } catch (_) {
              // Skip one corrupt entry instead of losing every bookmark.
            }
          }
        }
      }

      _items
        ..clear()
        ..addAll(loaded);
      _error = null;
      _loaded = true;
    } catch (e) {
      _error = e;
      _loaded = false;
      debugPrint('SavedResourcesService: load failed: $e');
    } finally {
      notifyListeners();
    }
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final ok = await prefs.setString(
      _storageKey,
      jsonEncode(_items.map((r) => r.toJson()).toList()),
    );
    if (!ok) throw StateError('Could not write saved resources');
  }

  /// Adds the resource (no-op if already saved).
  Future<void> save(FieldResource resource) async {
    await ensureLoaded();
    if (isSaved(resource.id)) return;
    _items.insert(0, resource);
    notifyListeners();
    try {
      await _persist();
    } catch (e) {
      _items.removeWhere((r) => r.id == resource.id);
      notifyListeners();
      rethrow;
    }
  }

  /// Removes by id (no-op if not saved). Returns the removed index, or -1.
  Future<int> remove(String id) async {
    await ensureLoaded();
    final index = _items.indexWhere((r) => r.id == id);
    if (index < 0) return -1;
    final removed = _items.removeAt(index);
    notifyListeners();
    try {
      await _persist();
    } catch (e) {
      _items.insert(index, removed);
      notifyListeners();
      rethrow;
    }
    return index;
  }

  /// Puts a just-removed resource back at its old position (for Undo).
  Future<void> restore(FieldResource resource, int index) async {
    await ensureLoaded();
    if (isSaved(resource.id)) return;
    final at = index < 0 ? 0 : (index > _items.length ? _items.length : index);
    _items.insert(at, resource);
    notifyListeners();
    try {
      await _persist();
    } catch (e) {
      _items.removeWhere((r) => r.id == resource.id);
      notifyListeners();
      rethrow;
    }
  }

  /// Removes every saved resource.
  Future<void> clearAll() async {
    await ensureLoaded();
    if (_items.isEmpty) return;
    final backup = List<FieldResource>.of(_items);
    _items.clear();
    notifyListeners();
    try {
      await _persist();
    } catch (e) {
      _items
        ..clear()
        ..addAll(backup);
      notifyListeners();
      rethrow;
    }
  }

  /// Returns the new state: true = now saved, false = now removed.
  Future<bool> toggle(FieldResource resource) async {
    await ensureLoaded();
    if (isSaved(resource.id)) {
      await remove(resource.id);
      return false;
    }
    await save(resource);
    return true;
  }
}
