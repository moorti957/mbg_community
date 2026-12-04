import 'package:flutter/foundation.dart';
import 'package:mbg_community/core/network/api_client.dart';
import 'package:mbg_community/core/network/api_endpoints.dart';

import '../models/profile_models.dart';

class ProfileApiService {
  final ApiClient _apiClient;
  final bool _ownsApiClient;

  ProfileApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      _ownsApiClient = apiClient == null;

  // ========================================
  // GET PROFILE
  // ========================================

  Future<ProfileResponse> getProfile({required String token}) async {
    if (kDebugMode) {
      debugPrint('GET Profile API');
    }

    final response = await _apiClient.get(ApiEndpoints.profile, token: token);

    if (kDebugMode) {
      debugPrint('GET Profile Status: ${response.statusCode}');
    }

    if (response.data != null) {
      return ProfileResponse.fromJson(response.data!);
    }

    return ProfileResponse(
      success: false,
      message: response.message,
      data: null,
      errors: response.errors,
    );
  }

  // ========================================
  // UPDATE PROFILE (MULTIPART REAL PUT)
  // ========================================

  Future<ProfileResponse> updateProfile({
    required String token,
    required String name,
    required String phone,
    required String headline,
    required String bio,
    required String gender,
    required String dateOfBirth,
    required String occupation,
    required String organization,
    required String city,
    required String state,
    required String country,
    required String website,
    String? avatarFilePath,
  }) async {
    // Send all fields, including empty strings.
    // Empty values allow users to clear existing profile fields.

    final Map<String, String> fields = {
      'name': name,
      'phone': phone,
      'headline': headline,
      'bio': bio,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'occupation': occupation,
      'organization': organization,
      'city': city,
      'state': state,
      'country': country,
      'website': website,
    };

    // Upload avatar only when a new image is selected.
    final Map<String, String>? files =
        (avatarFilePath != null && avatarFilePath.trim().isNotEmpty)
        ? {'avatar': avatarFilePath}
        : null;

    if (kDebugMode) {
      debugPrint('PUT Profile API');
      debugPrint('PUT Profile Fields: ${fields.keys.toList()}');
      debugPrint('PUT Avatar Selected: ${files != null}');
    }

    final response = await _apiClient.multipartPut(
      ApiEndpoints.profile,
      fields: fields,
      files: files,
      token: token,
    );

    if (kDebugMode) {
      debugPrint('PUT Profile Status: ${response.statusCode}');
    }

    if (response.data != null) {
      return ProfileResponse.fromJson(response.data!);
    }

    return ProfileResponse(
      success: false,
      message: response.message,
      data: null,
      errors: response.errors,
    );
  }

  // ========================================
  // DISPOSE
  // ========================================

  void dispose() {
    // Dispose only if this service created the ApiClient.
    if (_ownsApiClient) {
      _apiClient.dispose();
    }
  }
}
