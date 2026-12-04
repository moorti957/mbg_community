// Centralized API configuration
class ApiConfig {
  ApiConfig._();

  // Base URL
  static String baseUrl = 'https://mbg.websiteil.com/api/v1';

  // Request timeout
  static Duration requestTimeout = Duration(seconds: 30);

  // Default headers
  static Map<String, String> get defaultHeaders => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
