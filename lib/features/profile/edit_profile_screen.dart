import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';
import '../../core/network/auth_storage.dart';
import 'data/location_data.dart';
import 'services/profile_api_service.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _headlineController = TextEditingController();
  final _bioController = TextEditingController();
  final _occupationController = TextEditingController();
  final _organizationController = TextEditingController();
  final _websiteController = TextEditingController();

  // Selector state
  String? _selectedGender;
  DateTime? _selectedDob;
  String? _selectedCountry;
  String? _selectedState;
  String? _selectedCity;
  String? _isSocialWorker;

  // State
  bool _isLoading = true;
  bool _isSaving = false;

  String? _existingAvatarUrl;
  String? _userEmail; // display only
  File? _selectedAvatarFile;

  // Field-level errors from API
  final Map<String, String> _fieldErrors = {};

  // ─── Design tokens (derived from existing theme) ───
  // Single brand colour for focus, icons, chips and the Save button
  // (same AppColors.primary used across the rest of the app).
  // NOTE: getters (not `static final`) so hot reload picks up changes.
  Color get _brand => AppColors.primary;

  // Inputs: white fill + soft neutral border; brand colour only on focus.
  Color get _inputFill => AppColors.surface;
  static const double _radius = 14.0;
  Color get _accentOrange => AppColors.primary;
  Color get _accentPurple => AppColors.primary;
  Color get _accentBlue => AppColors.primary;

  // Input border — pehle bahut halka tha (dikhta nahi tha). Ab teal tint,
  // white card par saaf dikhta hai; focus par full brand colour.
  Color get _borderColor => AppColors.primary.withOpacity(0.32);
  static const double _borderWidth = 1.2;

  /// Card border + shadow — same family as other redesigned screens.
  Color get _cardBorder => AppColors.primary.withOpacity(0.18);
  List<BoxShadow> get _cardShadow => [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.08),
      blurRadius: 18.0,
      offset: Offset(0, 6),
    ),
  ];
  Color get _mint => _brand.withOpacity(0.08);

  /// Marcellus heading style built on top of the existing AppTypography.
  TextStyle _heading(double size, {Color? color}) {
    return AppTypography.style(
      fontSize: size,
      color: color ?? AppColors.darkGray,
    ).copyWith(fontWeight: FontWeight.w400, height: 1.2);
  }

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _headlineController.dispose();
    _bioController.dispose();
    _occupationController.dispose();
    _organizationController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  // ========================================
  // LOAD PROFILE
  // ========================================

  Future<void> _loadProfile() async {
    try {
      final token = await AuthStorage.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        _showErrorSnackBar('Session expired. Please log in again.');
        return;
      }

      final service = ProfileApiService();
      final response = await service.getProfile(token: token);
      service.dispose();

      if (!mounted) return;

      if (response.success && response.data != null) {
        final user = response.data!;
        final p = user.profile;

        // Parse DOB safely
        DateTime? parsedDob;
        if (p?.dateOfBirth != null && p!.dateOfBirth!.isNotEmpty) {
          try {
            parsedDob = DateTime.parse(p.dateOfBirth!);
          } catch (_) {
            parsedDob = null;
          }
        }

        setState(() {
          _nameController.text = user.name;
          _phoneController.text = user.phone ?? '';
          _headlineController.text = p?.headline ?? '';
          _bioController.text = p?.bio ?? '';
          _occupationController.text = p?.occupation ?? '';
          _organizationController.text = p?.organization ?? '';
          _websiteController.text = p?.website ?? '';
          _selectedGender = (p?.gender != null && p!.gender!.isNotEmpty)
              ? p.gender
              : null;
          _selectedDob = parsedDob;
          _selectedCountry = (p?.country != null && p!.country!.isNotEmpty)
              ? p.country
              : null;
          _selectedState = (p?.state != null && p!.state!.isNotEmpty)
              ? p.state
              : null;
          _selectedCity = (p?.city != null && p!.city!.isNotEmpty)
              ? p.city
              : null;
          _existingAvatarUrl = user.avatarUrl;
          _userEmail = user.email;
          _isLoading = false;
        });

        // Sync basic user info
        final tokenType = await AuthStorage.getTokenType() ?? 'Bearer';
        await AuthStorage.saveSession(
          token: token,
          tokenType: tokenType,
          userId: user.id,
          userName: user.name,
          userEmail: user.email,
          userRole: user.role,
        );
      } else {
        if (!mounted) return;
        setState(() => _isLoading = false);
        _showErrorSnackBar(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to load profile.',
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showErrorSnackBar('Failed to load profile.');
    }
  }

  // ========================================
  // AVATAR PICKER
  // ========================================

  void _showAvatarOptions() {
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.0, 0, 16.0, 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSheetHandle(),
              SizedBox(height: 16.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Text('Profile Photo', style: _heading(18.0)),
              ),
              SizedBox(height: 4.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Text(
                  'Choose how you want to update your photo',
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: AppColors.mediumGray,
                  ),
                ),
              ),
              SizedBox(height: 12.0),
              _buildSheetOption(
                icon: Icons.camera_alt_outlined,
                label: 'Take Photo',
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.camera);
                },
              ),
              _buildSheetOption(
                icon: Icons.photo_library_outlined,
                label: 'Choose from Gallery',
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.gallery);
                },
              ),
              _buildSheetOption(
                icon: Icons.folder_outlined,
                label: 'Choose from Files',
                onTap: () {
                  Navigator.pop(ctx);
                  _pickFromFiles();
                },
              ),
              _buildSheetOption(
                icon: Icons.close,
                label: 'Cancel',
                onTap: () => Navigator.pop(ctx),
                isDestructive: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetHandle() {
    return Center(
      child: Container(
        margin: EdgeInsets.only(top: 10.0),
        width: 40.0,
        height: 4.0,
        decoration: BoxDecoration(
          color: AppColors.loginInputBorder,
          borderRadius: BorderRadius.circular(2.0),
        ),
      ),
    );
  }

  Widget _buildSheetOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color = isDestructive ? AppColors.error : AppColors.darkGray;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.0),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
            child: Row(
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: isDestructive
                        ? AppColors.error.withOpacity(0.08)
                        : _mint,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(
                    icon,
                    size: 20.0,
                    color: isDestructive
                        ? AppColors.error
                        : _brand,
                  ),
                ),
                SizedBox(width: 14.0),
                Expanded(
                  child: Text(
                    label,
                    style: AppTypography.bodyMedium(
                      fontSize: 15.0,
                      color: color,
                    ).copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1200,
      );
      if (picked == null) return;
      if (!mounted) return;
      setState(() => _selectedAvatarFile = File(picked.path));
    } catch (_) {
      if (!mounted) return;
      _showErrorSnackBar('Failed to pick image.');
    }
  }

  Future<void> _pickFromFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      if (result == null || result.files.single.path == null) return;
      if (!mounted) return;
      setState(() => _selectedAvatarFile = File(result.files.single.path!));
    } catch (_) {
      if (!mounted) return;
      _showErrorSnackBar('Failed to pick file.');
    }
  }

  // ========================================
  // GENDER SELECTOR
  // ========================================

  void _showGenderSelector() {
    FocusScope.of(context).unfocus();
    const genders = ['Male', 'Female', 'Other', 'Prefer not to say'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.0, 0, 16.0, 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSheetHandle(),
              SizedBox(height: 16.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Text('Select Gender', style: _heading(18.0)),
              ),
              SizedBox(height: 12.0),
              ...genders.map(
                    (g) => _buildChoiceTile(
                  label: g,
                  isSelected: _selectedGender == g,
                  onTap: () {
                    setState(() {
                      _selectedGender = g;
                      _fieldErrors.remove('gender');
                    });
                    Navigator.pop(ctx);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _showSocialWorkerSelector() {
    FocusScope.of(context).unfocus();

    const options = ['Yes', 'No'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.0),
        ),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSheetHandle(),
              SizedBox(height: 16.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Text(
                  'Are you a social worker?',
                  style: _heading(18.0),
                ),
              ),
              SizedBox(height: 12.0),
              ...options.map(
                    (option) => _buildChoiceTile(
                  label: option,
                  isSelected: _isSocialWorker == option,
                  onTap: () {
                    setState(() {
                      _isSocialWorker = option;
                    });
                    Navigator.pop(ctx);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChoiceTile({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.0),
      child: Material(
        color: isSelected ? _mint : Colors.transparent,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: isSelected ? _brand : _borderColor,
                width: _borderWidth,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style:
                    AppTypography.bodyMedium(
                      fontSize: 15.0,
                      color: AppColors.darkGray,
                    ).copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle_rounded,
                    color: _brand,
                    size: 20.0,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ========================================
  // DATE OF BIRTH PICKER
  // ========================================

  Future<void> _showDatePicker() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final initial = _selectedDob ?? DateTime(now.year - 25, now.month, now.day);

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _brand,
              onPrimary: AppColors.surface,
              onSurface: AppColors.darkGray,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDob = picked;
        _fieldErrors.remove('date_of_birth');
      });
    }
  }

  String _formatDobDisplay() {
    if (_selectedDob == null) return 'Select date';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${_selectedDob!.day} ${months[_selectedDob!.month - 1]} ${_selectedDob!.year}';
  }

  String? _formatDobForApi() {
    if (_selectedDob == null) return null;
    final m = _selectedDob!.month.toString().padLeft(2, '0');
    final d = _selectedDob!.day.toString().padLeft(2, '0');
    return '${_selectedDob!.year}-$m-$d';
  }

  // ========================================
  // COUNTRY SELECTOR (searchable)
  // ========================================

  void _showCountrySelector() {
    final countries = LocationData.countries;
    _showSearchableSelector(
      title: 'Select Country',
      items: countries,
      selected: _selectedCountry,
      onSelected: (value) {
        setState(() {
          _selectedCountry = value;
          _selectedState = null; // reset
          _selectedCity = null; // reset
          _fieldErrors.remove('country');
        });
      },
    );
  }

  // ========================================
  // STATE SELECTOR
  // ========================================

  void _showStateSelector() {
    if (_selectedCountry == null || _selectedCountry!.isEmpty) {
      _showErrorSnackBar('Please select a country first.');
      return;
    }
    final states = LocationData.statesFor(_selectedCountry);
    if (states.isEmpty) {
      _showErrorSnackBar('No states available for this country.');
      return;
    }
    _showSearchableSelector(
      title: 'Select State',
      items: states,
      selected: _selectedState,
      onSelected: (value) {
        setState(() {
          _selectedState = value;
          _selectedCity = null; // reset
          _fieldErrors.remove('state');
        });
      },
    );
  }

  // ========================================
  // CITY SELECTOR
  // ========================================

  void _showCitySelector() {
    if (_selectedState == null || _selectedState!.isEmpty) {
      _showErrorSnackBar('Please select a state first.');
      return;
    }
    final cities = LocationData.citiesFor(_selectedState);
    if (cities.isEmpty) {
      _showErrorSnackBar('No cities available for this state.');
      return;
    }
    _showSearchableSelector(
      title: 'Select City',
      items: cities,
      selected: _selectedCity,
      onSelected: (value) {
        setState(() {
          _selectedCity = value;
          _fieldErrors.remove('city');
        });
      },
    );
  }

  // ========================================
  // GENERIC SEARCHABLE SELECTOR
  // ========================================

  void _showSearchableSelector({
    required String title,
    required List<String> items,
    required String? selected,
    required ValueChanged<String> onSelected,
  }) {
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (ctx) {
        String query = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filtered = items
                .where((i) => i.toLowerCase().contains(query.toLowerCase()))
                .toList();

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.65,
                child: SafeArea(
                  top: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSheetHandle(),
                      SizedBox(height: 16.0),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(title, style: _heading(18.0)),
                      ),
                      SizedBox(height: 12.0),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: TextField(
                          autofocus: true,
                          cursorColor: _brand,
                          onChanged: (v) => setModalState(() => query = v),
                          style: AppTypography.inputText(fontSize: 15.0),
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            hintStyle: AppTypography.inputPlaceholder(),
                            filled: true,
                            fillColor: _inputFill,
                            isDense: true,
                            prefixIcon: Icon(
                              Icons.search,
                              color: AppColors.mediumGray,
                              size: 20.0,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 14.0,
                            ),
                            enabledBorder: _outline(
                              _borderColor,
                              width: _borderWidth,
                            ),
                            focusedBorder: _outline(
                              _brand,
                              width: 1.4,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Expanded(
                        child: filtered.isEmpty
                            ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 36.0,
                                color: AppColors.mediumGray,
                              ),
                              SizedBox(height: 8.0),
                              Text(
                                'No results found',
                                style: AppTypography.bodyMedium(
                                  fontSize: 14.0,
                                  color: AppColors.mediumGray,
                                ),
                              ),
                            ],
                          ),
                        )
                            : ListView.builder(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 4.0,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (_, i) {
                            final item = filtered[i];
                            return _buildChoiceTile(
                              label: item,
                              isSelected: selected == item,
                              onTap: () {
                                onSelected(item);
                                Navigator.pop(ctx);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ========================================
  // SAVE PROFILE
  // ========================================

  Future<void> _handleSave() async {
    FocusScope.of(context).unfocus();
    setState(() => _fieldErrors.clear());

    if (_nameController.text.trim().isEmpty) {
      setState(() => _fieldErrors['name'] = 'Name is required');
      return;
    }

    setState(() => _isSaving = true);

    try {
      final token = await AuthStorage.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() => _isSaving = false);
        _showErrorSnackBar('Session expired. Please log in again.');
        return;
      }

      // ============================================
      // STEP 1: PUT /profile  (multipart)
      // ============================================
      final service = ProfileApiService();
      final putResponse = await service.updateProfile(
        token: token,
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        headline: _headlineController.text.trim(),
        bio: _bioController.text.trim(),
        gender: _selectedGender ?? '',
        dateOfBirth: _formatDobForApi() ?? '',
        occupation: _occupationController.text.trim(),
        organization: _organizationController.text.trim(),
        city: _selectedCity ?? '',
        state: _selectedState ?? '',
        country: _selectedCountry ?? '',
        website: _websiteController.text.trim(),
        avatarFilePath: _selectedAvatarFile?.path,
      );

      if (!mounted) return;

      // ============================================
      // STEP 2: Handle PUT failure
      // ============================================
      if (!putResponse.success) {
        // Field-level errors from backend
        if (putResponse.errors != null && putResponse.errors!.isNotEmpty) {
          setState(() {
            _isSaving = false;
            putResponse.errors!.forEach((key, value) {
              if (value.isNotEmpty) _fieldErrors[key] = value.first;
            });
          });
          _showErrorSnackBar(
            putResponse.message.isNotEmpty
                ? putResponse.message
                : 'Please fix the errors above.',
          );
          service.dispose();
          return;
        }

        // 401 / unauthenticated
        if (putResponse.message.toLowerCase().contains('unauthenticated')) {
          setState(() => _isSaving = false);
          _showErrorSnackBar('Session expired. Please log in again.');
          service.dispose();
          return;
        }

        setState(() => _isSaving = false);
        _showErrorSnackBar(
          putResponse.message.isNotEmpty
              ? putResponse.message
              : 'Failed to update profile.',
        );
        service.dispose();
        return;
      }

      // ============================================
      // STEP 3: Re-fetch GET /profile  (source of truth)
      // ============================================
      final freshResponse = await service.getProfile(token: token);
      service.dispose();

      if (!mounted) return;

      if (!freshResponse.success || freshResponse.data == null) {
        setState(() => _isSaving = false);
        _showErrorSnackBar(
          'Profile was updated on server but could not be re-loaded. '
              'Please reopen the screen.',
        );
        return;
      }

      // ============================================
      // STEP 4: Re-populate controllers from fresh data
      // ============================================
      final user = freshResponse.data!;
      final p = user.profile;

      // Parse DOB
      DateTime? parsedDob;
      if (p?.dateOfBirth != null && p!.dateOfBirth!.isNotEmpty) {
        try {
          parsedDob = DateTime.parse(p.dateOfBirth!);
        } catch (_) {
          parsedDob = null;
        }
      }

      setState(() {
        _nameController.text = user.name;
        _phoneController.text = user.phone ?? '';
        _headlineController.text = p?.headline ?? '';
        _bioController.text = p?.bio ?? '';
        _occupationController.text = p?.occupation ?? '';
        _organizationController.text = p?.organization ?? '';
        _websiteController.text = p?.website ?? '';
        _selectedGender = (p?.gender != null && p!.gender!.isNotEmpty)
            ? p.gender
            : null;
        _selectedDob = parsedDob;
        _selectedCountry = (p?.country != null && p!.country!.isNotEmpty)
            ? p.country
            : null;
        _selectedState = (p?.state != null && p!.state!.isNotEmpty)
            ? p.state
            : null;
        _selectedCity = (p?.city != null && p!.city!.isNotEmpty)
            ? p.city
            : null;
        _existingAvatarUrl = user.avatarUrl;
        _userEmail = user.email;
        _selectedAvatarFile = null; // clear local selection after upload
        _isSaving = false;
      });

      // ============================================
      // STEP 5: Sync AuthStorage with fresh data
      // ============================================
      final tokenType = await AuthStorage.getTokenType() ?? 'Bearer';
      await AuthStorage.saveSession(
        token: token,
        tokenType: tokenType,
        userId: user.id,
        userName: user.name,
        userEmail: user.email,
        userRole: user.role,
      );

      if (!mounted) return;
      _showSuccessSnackBar('Profile updated successfully');
      AppRouter.goBack(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      _showErrorSnackBar('Something went wrong. Please try again.');
    }
  }

  // ========================================
  // SNACKBARS
  // ========================================

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: AppColors.surface,
              size: 20.0,
            ),
            SizedBox(width: 10.0),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: _brand,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColors.surface,
              size: 20.0,
            ),
            SizedBox(width: 10.0),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  // ========================================
  // BUILD
  // ========================================

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        // Halka mint page background — white cards alag dikhte hain.
        backgroundColor: AppColors.backgroundSoft,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _isLoading
                    ? Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _brand,
                    ),
                  ),
                )
                    : GestureDetector(
                  onTap: () => FocusScope.of(context).unfocus(),
                  behavior: HitTestBehavior.translucent,
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                    // Left/right gap = shared app bar ka gap.
                    padding: EdgeInsets.fromLTRB(
                      MbgAppHeader.screenH * MbgAppHeader.scale(context),
                      8.0,
                      MbgAppHeader.screenH * MbgAppHeader.scale(context),
                      24.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ─── Identity ─────────────
                        _buildIdentityCard(),
                        SizedBox(height: 20.0),

                        // ─── Personal ─────────────
                        _buildSection(
                          icon: Icons.person_outline_rounded,
                          title: 'Personal Information',
                          subtitle: 'Your basic personal details',
                          children: [
                            _buildTextField(
                              label: 'Full Name',
                              controller: _nameController,
                              errorKey: 'name',
                              icon: Icons.badge_outlined,
                              hint: 'Enter your full name',
                              isRequired: true,
                              keyboardType: TextInputType.name,
                              textCapitalization:
                              TextCapitalization.words,
                            ),
                            _buildTextField(
                              label: 'Phone',
                              controller: _phoneController,
                              errorKey: 'phone',
                              icon: Icons.phone_outlined,
                              hint: 'Enter your phone number',
                              keyboardType: TextInputType.phone,
                            ),
                            _buildSelectorField(
                              label: 'Gender',
                              value: _selectedGender,
                              placeholder: 'Select',
                              leadingIcon: Icons.wc_outlined,
                              trailingIcon:
                              Icons.keyboard_arrow_down_rounded,
                              onTap: _showGenderSelector,
                              errorText: _fieldErrors['gender'],
                            ),
                            _buildSelectorField(
                              label: 'Date of Birth',
                              value: _selectedDob == null
                                  ? null
                                  : _formatDobDisplay(),
                              placeholder: 'Select date',
                              leadingIcon: Icons.cake_outlined,
                              trailingIcon: Icons.calendar_today_outlined,
                              onTap: _showDatePicker,
                              errorText: _fieldErrors['date_of_birth'],
                            ),

                            _buildSelectorField(
                              label: 'Are you a social worker?',
                              value: _isSocialWorker,
                              placeholder: 'Select Yes or No',
                              leadingIcon: Icons.volunteer_activism_outlined,
                              trailingIcon: Icons.keyboard_arrow_down_rounded,
                              onTap: _showSocialWorkerSelector,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.0),

                        // ─── Professional ─────────
                        _buildSection(
                          icon: Icons.work_outline_rounded,
                          accent: _accentOrange,
                          title: 'Professional Information',
                          subtitle: 'How the community knows you',
                          children: [
                            _buildTextField(
                              label: 'Professional Title',
                              controller: _headlineController,
                              errorKey: 'headline',
                              icon: Icons.workspace_premium_outlined,
                              hint: 'e.g. Licensed Clinical Counselor',
                              textCapitalization:
                              TextCapitalization.words,
                            ),
                            _buildTextField(
                              label: 'Occupation',
                              controller: _occupationController,
                              errorKey: 'occupation',
                              icon: Icons.business_center_outlined,
                              hint: 'Enter your occupation',
                              textCapitalization:
                              TextCapitalization.words,
                            ),
                            _buildTextField(
                              label: 'Organization',
                              controller: _organizationController,
                              errorKey: 'organization',
                              icon: Icons.apartment_outlined,
                              hint: 'Enter your organization',
                              textCapitalization:
                              TextCapitalization.words,
                            ),
                            _buildTextField(
                              label: 'Bio',
                              controller: _bioController,
                              errorKey: 'bio',
                              hint: 'Tell the community about yourself',
                              maxLines: 4,
                              keyboardType: TextInputType.multiline,
                              textCapitalization:
                              TextCapitalization.sentences,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.0),

                        // ─── Location ─────────────
                        _buildSection(
                          icon: Icons.location_on_outlined,
                          accent: _accentPurple,
                          title: 'Location',
                          subtitle: 'Where you are based',
                          children: [
                            _buildSelectorField(
                              label: 'Country',
                              value: _selectedCountry,
                              placeholder: 'Select country',
                              leadingIcon: Icons.public_outlined,
                              trailingIcon:
                              Icons.keyboard_arrow_down_rounded,
                              onTap: _showCountrySelector,
                              errorText: _fieldErrors['country'],
                            ),
                            _buildSelectorField(
                              label: 'State',
                              value: _selectedState,
                              placeholder: 'Select state',
                              leadingIcon: Icons.map_outlined,
                              trailingIcon:
                              Icons.keyboard_arrow_down_rounded,
                              onTap: _showStateSelector,
                              errorText: _fieldErrors['state'],
                              isDimmed: _selectedCountry == null,
                            ),
                            _buildSelectorField(
                              label: 'City',
                              value: _selectedCity,
                              placeholder: 'Select city',
                              leadingIcon: Icons.location_city_outlined,
                              trailingIcon:
                              Icons.keyboard_arrow_down_rounded,
                              onTap: _showCitySelector,
                              errorText: _fieldErrors['city'],
                              isDimmed: _selectedState == null,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.0),

                        // ─── Contact ──────────────
                        _buildSection(
                          icon: Icons.link_rounded,
                          accent: _accentBlue,
                          title: 'Contact',
                          subtitle: 'Links you want to share',
                          children: [
                            _buildTextField(
                              label: 'Website',
                              controller: _websiteController,
                              errorKey: 'website',
                              icon: Icons.language_outlined,
                              hint: 'https://yourwebsite.com',
                              keyboardType: TextInputType.url,
                              textInputAction: TextInputAction.done,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!_isLoading) _buildBottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  // ========================================
  // HEADER  (matches Profile screen: large serif title + subtitle)
  // ========================================

  Widget _buildHeader() {
    // Shared app bar — same as every other screen (back + title).
    return Padding(
      padding: MbgAppHeader.pagePadding(context, bottom: 0)
          .copyWith(bottom: 12.0),
      child: MbgAppHeader(
        title: 'Edit Profile',
        showActions: false,
        onBack: () => AppRouter.goBack(context),
      ),
    );
  }

  // ========================================
  // IDENTITY CARD  (same style as Profile screen card)
  // ========================================

  Widget _buildIdentityCard() {
    final name = _nameController.text.trim();
    final headline = _headlineController.text.trim();
    final email = _userEmail ?? '';
    final location = [
      _selectedCity,
      _selectedState,
      _selectedCountry,
    ].where((e) => e != null && e.isNotEmpty).join(', ');

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.0),
      child: Container(
        decoration: BoxDecoration(
          // Teal card — same as My Trainings / Consultation overview.
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primaryDark, AppColors.primary],
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Stack(
          children: [
            // Decorative soft circles (right side, like Profile card)
            Positioned(
              right: -50.0,
              top: -40.0,
              child: _decorCircle(150.0, 0.06),
            ),
            Positioned(
              right: -25.0,
              bottom: -60.0,
              child: _decorCircle(130.0, 0.08),
            ),
            Padding(
              padding: EdgeInsets.all(14.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildAvatar(),
                  SizedBox(width: 16.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name.isEmpty ? 'Your Name' : name,
                          style: AppTypography.style(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.surface,
                          ),

                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.0),
                        Text(
                          headline.isEmpty
                              ? 'Add a professional title'
                              : headline,
                          style: AppTypography.bodyMedium(
                            fontSize: 13.0,
                            color: AppColors.surface.withOpacity(
                              headline.isEmpty ? 0.7 : 0.92,
                            ),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (email.isNotEmpty || location.isNotEmpty)
                          SizedBox(height: 10.0),
                        if (email.isNotEmpty)
                          _buildInfoRow(Icons.mail_outline_rounded, email),
                        if (email.isNotEmpty && location.isNotEmpty)
                          SizedBox(height: 5.0),
                        if (location.isNotEmpty)
                          _buildInfoRow(Icons.location_on_outlined, location),
                        SizedBox(height: 10.0),
                        // White pill button on the teal card.
                        Material(
                          color: AppColors.surface,
                          shape: StadiumBorder(),
                          child: InkWell(
                            customBorder: StadiumBorder(),
                            onTap: _showAvatarOptions,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 6.0,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.photo_camera_outlined,
                                    size: 15.0,
                                    color: _brand,
                                  ),
                                  SizedBox(width: 6.0),
                                  Text(
                                    _selectedAvatarFile != null
                                        ? 'New photo selected'
                                        : 'Change photo',
                                    style: AppTypography.bodyMedium(
                                      fontSize: 12.5,
                                      color: _brand,
                                    ).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _decorCircle(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface.withOpacity(opacity),
      ),
    );
  }

  Widget _buildAvatar() {
    return GestureDetector(
      onTap: _showAvatarOptions,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 96.0,
            height: 110.0,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14.0),
              border: Border.all(color: AppColors.surface, width: 3.0),
              boxShadow: [
                BoxShadow(
                  color: _brand.withOpacity(0.15),
                  blurRadius: 14.0,
                  offset: Offset(0, 5),
                ),
              ],
              image: _buildAvatarDecoration(),
            ),
          ),
          Positioned(
            right: -6.0,
            bottom: -6.0,
            child: Container(
              width: 30.0,
              height: 30.0,
              decoration: BoxDecoration(
                color: _brand,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2.5),
              ),
              child: Icon(
                Icons.edit_outlined,
                color: AppColors.surface,
                size: 14.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 15.0, color: AppColors.surface.withOpacity(0.85)),
        SizedBox(width: 6.0),
        Expanded(
          child: Text(
            text,
            style: AppTypography.bodyMedium(
              fontSize: 12.5,
              color: AppColors.surface.withOpacity(0.9),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  DecorationImage? _buildAvatarDecoration() {
    if (_selectedAvatarFile != null) {
      return DecorationImage(
        image: FileImage(_selectedAvatarFile!),
        fit: BoxFit.cover,
      );
    }
    if (_existingAvatarUrl != null && _existingAvatarUrl!.isNotEmpty) {
      return DecorationImage(
        image: NetworkImage(_existingAvatarUrl!),
        fit: BoxFit.cover,
        onError: (_, __) {},
      );
    }
    return DecorationImage(
      image: AssetImage('assets/images/profile1av.jpg'),
      fit: BoxFit.cover,
    );
  }

  // ========================================
  // SECTION CARD
  // ========================================

  Widget _buildSection({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? accent,
    required List<Widget> children,
  }) {
    final accentColor = accent ?? _brand;
    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) spaced.add(SizedBox(height: 16.0));
      spaced.add(children[i]);
    }

    return Container(
      padding: EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: _cardBorder, width: 1.2),
        boxShadow: _cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header row — same pattern as Profile menu tiles
          Row(
            children: [
              Container(
                width: 42.0,
                height: 42.0,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Icon(icon, size: 21.0, color: AppColors.surface),
              ),
              SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.style(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: 2.0),
                      Text(
                        subtitle,
                        style: AppTypography.bodyMedium(
                          fontSize: 12.5,
                          color: AppColors.mediumGray,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 14.0),
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: _cardBorder,
          ),
          SizedBox(height: 16.0),
          ...spaced,
        ],
      ),
    );
  }

  // ========================================
  // FIELD LABEL
  // ========================================

  Widget _buildFieldLabel(String label, bool isRequired) {
    return Padding(
      padding: EdgeInsets.only(left: 2.0, bottom: 8.0),
      child: Row(
        children: [
          Text(
            label,
            style: AppTypography.bodyMedium(
              fontSize: 13.0,
              color: AppColors.textPrimary,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
          if (isRequired)
            Text(
              ' *',
              style: AppTypography.style(
                fontSize: 13.0,
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  OutlineInputBorder _outline(Color color, {double width = 1.0}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  // ========================================
  // TEXT FIELD
  // ========================================

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String errorKey,
    IconData? icon,
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool isRequired = false,
  }) {
    final errorText = _fieldErrors[errorKey];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label, isRequired),
        TextField(
          controller: controller,
          maxLines: maxLines,
          minLines: maxLines > 1 ? maxLines : 1,
          keyboardType: keyboardType,
          textInputAction:
          textInputAction ??
              (maxLines > 1 ? TextInputAction.newline : TextInputAction.next),
          textCapitalization: textCapitalization,
          cursorColor: _brand,
          onChanged: (_) => setState(() {
            _fieldErrors.remove(errorKey);
          }),
          style: AppTypography.inputText(fontSize: 15.0),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.inputPlaceholder(fontSize: 14.5),
            filled: true,
            fillColor: _inputFill,
            isDense: true,
            prefixIcon: icon == null
                ? null
                : Icon(icon, size: 20.0, color: _brand),
            prefixIconConstraints: BoxConstraints(
              minWidth: 46.0,
              minHeight: 48.0,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: icon == null ? 14.0 : 0.0,
              vertical: 15.0,
            ),
            border: _outline(_borderColor, width: _borderWidth),
            enabledBorder: _outline(_borderColor, width: _borderWidth),
            focusedBorder: _outline(_brand, width: 1.6),
            errorBorder: _outline(AppColors.error, width: _borderWidth),
            focusedErrorBorder: _outline(AppColors.error, width: 1.6),
            errorText: errorText,
            errorMaxLines: 2,
            errorStyle: AppTypography.style(
              fontSize: 11.5,
              color: AppColors.error,
            ),
          ),
        ),
      ],
    );
  }

  // ========================================
  // SELECTOR FIELD (Gender / DOB / Country / State / City)
  // ========================================

  Widget _buildSelectorField({
    required String label,
    required String? value,
    required String placeholder,
    required IconData leadingIcon,
    required IconData trailingIcon,
    required VoidCallback onTap,
    String? errorText,
    bool isRequired = false,
    bool isDimmed = false,
  }) {
    final hasValue = value != null && value.isNotEmpty;
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label, isRequired),
        Opacity(
          opacity: isDimmed ? 0.55 : 1.0,
          child: Material(
            color: _inputFill,
            borderRadius: BorderRadius.circular(_radius),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(_radius),
              child: Container(
                constraints: BoxConstraints(minHeight: 50.0),
                padding: EdgeInsets.symmetric(horizontal: 13.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_radius),
                  border: Border.all(
                    color: hasError ? AppColors.error : _borderColor,
                    width: _borderWidth,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(leadingIcon, size: 20.0, color: _brand),
                    SizedBox(width: 12.0),
                    Expanded(
                      child: Text(
                        hasValue ? value : placeholder,
                        style: hasValue
                            ? AppTypography.inputText(fontSize: 15.0)
                            : AppTypography.inputPlaceholder(fontSize: 14.5),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8.0),
                    Container(
                      width: 28.0,
                      height: 28.0,
                      decoration: BoxDecoration(
                        color: _mint,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Icon(
                        trailingIcon,
                        size: trailingIcon == Icons.calendar_today_outlined
                            ? 15.0
                            : 20.0,
                        color: _brand,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: EdgeInsets.only(top: 6.0, left: 12.0),
            child: Text(
              errorText,
              style: AppTypography.style(
                fontSize: 11.5,
                color: AppColors.error,
              ),
            ),
          ),
      ],
    );
  }

  // ========================================
  // STICKY BOTTOM BAR + SAVE BUTTON
  // ========================================

  Widget _buildBottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: _cardBorder),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.04),
            blurRadius: 12.0,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 12.0),
          child: _buildSaveButton(),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 54.0,
      child: ElevatedButton(
        onPressed: _isSaving ? null : _handleSave,
        style: ElevatedButton.styleFrom(
          backgroundColor: _brand,
          foregroundColor: AppColors.surface,
          disabledBackgroundColor: _brand.withOpacity(0.6),
          disabledForegroundColor: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radius),
          ),
        ),
        child: _isSaving
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 18.0,
              height: 18.0,
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.surface,
                ),
              ),
            ),
            SizedBox(width: 12.0),
            Text(
              'Saving...',
              style: AppTypography.bodyMedium(
                fontSize: 15.0,
                color: AppColors.surface,
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_rounded, size: 20.0),
            SizedBox(width: 8.0),
            Text(
              'Save Changes',
              style: AppTypography.bodyMedium(
                fontSize: 15.0,
                color: AppColors.surface,
              ).copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.2),
            ),
          ],
        ),
      ),
    );
  }
}