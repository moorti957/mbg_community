/// Centralized API endpoints
/// Add new endpoints here as the application grows
class ApiEndpoints {
  ApiEndpoints._(); // Private constructor

  // ========================================
  // AUTHENTICATION
  // ========================================

  /// Login endpoint
  static String login = '/auth/login';

  /// Register endpoint
  static String register = '/auth/register';

  /// Logout endpoint
  static String logout = '/auth/logout';

  /// Forgot password endpoint (future)
  static String forgotPassword = '/auth/forgot-password';

  /// Reset password endpoint (future)
  static String resetPassword = '/auth/reset-password';

  // ========================================
  // PROFILE
  // ========================================

  /// GET current user profile
  /// PUT update user profile (multipart/form-data)
  static String profile = '/profile';

  // ========================================
  // GROUPS (future)
  // ========================================

  static String groups = '/groups';
  static String groupDetail = '/groups/{id}';

  // ========================================
  // EVENTS (future)
  // ========================================

  static String events = '/events';
  static String eventDetail = '/events/{id}';

  // COMMUNITY

  static String communities = '/communities';
  static String posts = '/posts';

  // ========================================
  // NOTIFICATIONS (future)
  // ========================================

  static String notifications = '/notifications';
  static String markNotificationRead = '/notifications/{id}/read';
}
