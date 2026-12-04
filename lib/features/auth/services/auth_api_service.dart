import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../models/auth_models.dart';

/// Authentication API Service
/// Handles all authentication-related API calls
class AuthApiService {
  final ApiClient _apiClient;

  AuthApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  // ========================================
  // LOGIN
  // ========================================

  Future<LoginResponse> login({
    required String email,
    required String password,
    String deviceName = 'flutter',
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.login,
      body: {'email': email, 'password': password, 'device_name': deviceName},
    );

    if (response.success && response.data != null) {
      return LoginResponse.fromJson(response.data!);
    }

    return LoginResponse(success: false, message: response.message, data: null);
  }

  // ========================================
  // REGISTER
  // ========================================

  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
    String deviceName = 'flutter',
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.register,
      body: {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'device_name': deviceName,
      },
    );

    // Always return a RegisterResponse (success or error)
    if (response.success && response.data != null) {
      return RegisterResponse.fromJson(response.data!);
    }

    // Error response — pass through backend message + validation errors
    return RegisterResponse(
      success: false,
      message: response.message,
      data: null,
      errors: response.errors,
    );
  }

  void dispose() {
    _apiClient.dispose();
  }
}
