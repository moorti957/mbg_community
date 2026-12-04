/// Login Response Model
class LoginResponse {
  final bool success;
  final String message;
  final LoginData? data;

  LoginResponse({required this.success, required this.message, this.data});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'] != null
          ? LoginData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

/// Login Data Model
class LoginData {
  final UserModel user;
  final String token;
  final String tokenType;

  LoginData({required this.user, required this.token, required this.tokenType});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String? ?? '',
      tokenType: json['token_type'] as String? ?? 'Bearer',
    );
  }
}

/// User Model
class UserModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final String role;
  final String status;
  final bool emailVerified;
  final String? lastActiveAt;
  final UserProfile? profile;
  final String? createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    required this.role,
    required this.status,
    required this.emailVerified,
    this.lastActiveAt,
    this.profile,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String? ?? 'member',
      status: json['status'] as String? ?? 'active',
      emailVerified: json['email_verified'] as bool? ?? false,
      lastActiveAt: json['last_active_at'] as String?,
      profile: json['profile'] != null
          ? UserProfile.fromJson(json['profile'] as Map<String, dynamic>)
          : null,
      createdAt: json['created_at'] as String?,
    );
  }
}

/// User Profile Model
class UserProfile {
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

  UserProfile({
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

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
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
}

// ========================================
// REGISTER RESPONSE MODEL
// ========================================

class RegisterResponse {
  final bool success;
  final String message;
  final LoginData? data;
  final Map<String, List<String>>? errors; // ← backend validation errors

  RegisterResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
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

    return RegisterResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data:
          json['data'] != null &&
              json['data'] is Map &&
              (json['data'] as Map).isNotEmpty
          ? LoginData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      errors: parsedErrors,
    );
  }
}
