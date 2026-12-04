/// ========================================
/// PROFILE RESPONSE (envelope)
/// Handles both API shapes:
///   1) { data: { id, name, profile: {...} } }
///   2) { data: { user: { id, name, profile: {...} } } }
/// ========================================
class ProfileResponse {
  final bool success;
  final String message;
  final UserProfileData? data;
  final Map<String, List<String>>? errors;

  ProfileResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    // ── Parse errors ──────────────────────────────────────
    Map<String, List<String>>? parsedErrors;
    if (json['errors'] is Map) {
      parsedErrors = {};
      (json['errors'] as Map).forEach((key, value) {
        if (value is List) {
          parsedErrors![key.toString()] = value
              .map((e) => e.toString())
              .toList();
        }
      });
    }

    // ── Parse data (tolerates both shapes) ────────────────
    UserProfileData? parsedUser;
    final rawData = json['data'];

    if (rawData is Map<String, dynamic>) {
      // Case 2 — nested under `user`
      if (rawData['user'] is Map<String, dynamic>) {
        parsedUser = UserProfileData.fromJson(
          rawData['user'] as Map<String, dynamic>,
        );
      }
      // Case 1 — direct user object (must have id or name)
      else if (rawData.containsKey('id') || rawData.containsKey('name')) {
        parsedUser = UserProfileData.fromJson(rawData);
      }
    }

    return ProfileResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: parsedUser,
      errors: parsedErrors,
    );
  }
}

/// ========================================
/// USER PROFILE DATA (top-level user)
/// ========================================
class UserProfileData {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final String role;
  final String status;
  final bool emailVerified;
  final UserProfileDetails? profile;

  UserProfileData({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    required this.role,
    required this.status,
    required this.emailVerified,
    this.profile,
  });

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      // tolerate both `avatar_url` and `avatar`
      avatarUrl: (json['avatar_url'] ?? json['avatar']) as String?,
      role: json['role'] as String? ?? 'member',
      status: json['status'] as String? ?? 'active',
      emailVerified: json['email_verified'] as bool? ?? false,
      profile: json['profile'] is Map<String, dynamic>
          ? UserProfileDetails.fromJson(json['profile'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'avatar_url': avatarUrl,
    'role': role,
    'status': status,
    'email_verified': emailVerified,
    'profile': profile?.toJson(),
  };
}

/// ========================================
/// USER PROFILE DETAILS (nested under `profile`)
/// ========================================
class UserProfileDetails {
  final String? headline;
  final String? bio;
  final String? gender;
  final String? dateOfBirth;
  final String? occupation;
  final String? organization;
  final String? city;
  final String? state;
  final String? country;
  final String? website;
  final List<dynamic> socialLinks;

  UserProfileDetails({
    this.headline,
    this.bio,
    this.gender,
    this.dateOfBirth,
    this.occupation,
    this.organization,
    this.city,
    this.state,
    this.country,
    this.website,
    this.socialLinks = const [],
  });

  factory UserProfileDetails.fromJson(Map<String, dynamic> json) {
    return UserProfileDetails(
      headline: json['headline'] as String?,
      bio: json['bio'] as String?,
      gender: json['gender'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      occupation: json['occupation'] as String?,
      organization: json['organization'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      website: json['website'] as String?,
      socialLinks: json['social_links'] as List<dynamic>? ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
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
    'social_links': socialLinks,
  };
}
