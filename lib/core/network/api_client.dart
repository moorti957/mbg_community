import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  String _buildUrl(String endpoint) {
    final base = ApiConfig.baseUrl.endsWith('/')
        ? ApiConfig.baseUrl.substring(0, ApiConfig.baseUrl.length - 1)
        : ApiConfig.baseUrl;
    final path = endpoint.startsWith('/') ? endpoint : '/$endpoint';
    return '$base$path';
  }

  Map<String, String> _buildHeaders({String? token}) {
    final headers = Map<String, String>.from(ApiConfig.defaultHeaders);
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // ========================================
  // GET
  // ========================================
  Future<ApiResponse> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    String? token,
  }) async {
    try {
      final uri = Uri.parse(
        _buildUrl(endpoint),
      ).replace(queryParameters: queryParams);
      final response = await _client
          .get(uri, headers: _buildHeaders(token: token))
          .timeout(ApiConfig.requestTimeout);
      return _handleResponse(response);
    } on TimeoutException {
      return ApiResponse.error(
        message: 'Request timed out. Please try again.',
        statusCode: 408,
      );
    } on SocketException {
      return ApiResponse.error(
        message: 'No internet connection. Please check your network.',
        statusCode: 0,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'An unexpected error occurred. Please try again.',
        statusCode: -1,
      );
    }
  }

  // ========================================
  // MULTIPART PUT  ✅ real PUT (fixes PUT /profile)
  // ========================================
  Future<ApiResponse> multipartPut(
    String endpoint, {
    required Map<String, String> fields,
    Map<String, String>? files,
    String? token,
  }) async {
    try {
      final uri = Uri.parse(_buildUrl(endpoint));
      final request = http.MultipartRequest('PUT', uri); // ✅ REAL PUT

      request.headers['Accept'] = 'application/json';
      if (token != null && token.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      request.fields.addAll(fields);

      if (files != null && files.isNotEmpty) {
        for (final entry in files.entries) {
          if (entry.value.isNotEmpty) {
            request.files.add(
              await http.MultipartFile.fromPath(entry.key, entry.value),
            );
          }
        }
      }

      final streamedResponse = await request.send().timeout(
        ApiConfig.requestTimeout,
      );
      final response = await http.Response.fromStream(streamedResponse);
      return _handleResponse(response);
    } on TimeoutException {
      return ApiResponse.error(
        message: 'Request timed out. Please try again.',
        statusCode: 408,
      );
    } on SocketException {
      return ApiResponse.error(
        message: 'No internet connection. Please check your network.',
        statusCode: 0,
      );
    } catch (_) {
      return ApiResponse.error(
        message: 'An unexpected error occurred. Please try again.',
        statusCode: -1,
      );
    }
  }

  // ========================================
  // POST
  // ========================================
  Future<ApiResponse> post(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse(_buildUrl(endpoint));
      final response = await _client
          .post(
            uri,
            headers: _buildHeaders(token: token),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.requestTimeout);
      return _handleResponse(response);
    } on TimeoutException {
      return ApiResponse.error(
        message: 'Request timed out. Please try again.',
        statusCode: 408,
      );
    } on SocketException {
      return ApiResponse.error(
        message: 'No internet connection. Please check your network.',
        statusCode: 0,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'An unexpected error occurred. Please try again.',
        statusCode: -1,
      );
    }
  }

  // ========================================
  // PUT (JSON)
  // ========================================
  Future<ApiResponse> put(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse(_buildUrl(endpoint));
      final response = await _client
          .put(
            uri,
            headers: _buildHeaders(token: token),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.requestTimeout);
      return _handleResponse(response);
    } on TimeoutException {
      return ApiResponse.error(
        message: 'Request timed out. Please try again.',
        statusCode: 408,
      );
    } on SocketException {
      return ApiResponse.error(
        message: 'No internet connection. Please check your network.',
        statusCode: 0,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'An unexpected error occurred. Please try again.',
        statusCode: -1,
      );
    }
  }

  // ========================================
  // DELETE
  // ========================================
  Future<ApiResponse> delete(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse(_buildUrl(endpoint));
      final response = await _client
          .delete(
            uri,
            headers: _buildHeaders(token: token),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.requestTimeout);
      return _handleResponse(response);
    } on TimeoutException {
      return ApiResponse.error(
        message: 'Request timed out. Please try again.',
        statusCode: 408,
      );
    } on SocketException {
      return ApiResponse.error(
        message: 'No internet connection. Please check your network.',
        statusCode: 0,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'An unexpected error occurred. Please try again.',
        statusCode: -1,
      );
    }
  }

  // ========================================
  // RESPONSE HANDLER
  // ========================================
  ApiResponse _handleResponse(http.Response response) {
    Map<String, dynamic>? data;
    try {
      if (response.body.isNotEmpty) {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      }
    } catch (_) {
      return ApiResponse.error(
        message: 'Invalid response from server.',
        statusCode: response.statusCode,
      );
    }

    final statusCode = response.statusCode;
    final isSuccess = statusCode >= 200 && statusCode < 300;
    final message = data?['message'] as String? ?? _defaultMessage(statusCode);

    Map<String, List<String>>? validationErrors;
    if (data != null && data['errors'] is Map) {
      validationErrors = {};
      (data['errors'] as Map).forEach((key, value) {
        if (value is List) {
          validationErrors![key.toString()] = value
              .map((e) => e.toString())
              .toList();
        }
      });
    }

    if (isSuccess) {
      return ApiResponse.success(
        data: data,
        statusCode: statusCode,
        message: message,
      );
    }
    return ApiResponse.error(
      data: data,
      message: message,
      statusCode: statusCode,
      errors: validationErrors,
    );
  }

  String _defaultMessage(int statusCode) {
    switch (statusCode) {
      case 400:
        return 'Invalid request. Please check your input.';
      case 401:
        return 'Invalid credentials. Please try again.';
      case 403:
        return 'You don\'t have permission to perform this action.';
      case 404:
        return 'The requested resource was not found.';
      case 422:
        return 'Validation failed. Please check your input.';
      case 500:
        return 'Server error. Please try again later.';
      case 503:
        return 'Service temporarily unavailable. Please try again later.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  void dispose() {
    _client.close();
  }
}

// ========================================
// API RESPONSE MODEL
// ========================================
class ApiResponse {
  final bool success;
  final Map<String, dynamic>? data;
  final String message;
  final int statusCode;
  final Map<String, List<String>>? errors;

  ApiResponse({
    required this.success,
    this.data,
    required this.message,
    required this.statusCode,
    this.errors,
  });

  factory ApiResponse.success({
    Map<String, dynamic>? data,
    required int statusCode,
    required String message,
  }) {
    return ApiResponse(
      success: true,
      data: data,
      message: message,
      statusCode: statusCode,
    );
  }

  factory ApiResponse.error({
    Map<String, dynamic>? data,
    required String message,
    required int statusCode,
    Map<String, List<String>>? errors,
  }) {
    return ApiResponse(
      success: false,
      data: data,
      message: message,
      statusCode: statusCode,
      errors: errors,
    );
  }

  Map<String, dynamic>? get nestedData {
    if (data == null) return null;
    final nested = data!['data'];
    if (nested is Map<String, dynamic>) return nested;
    return null;
  }
}
