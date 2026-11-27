/// ============================================================================
/// API CONFIGURATION
/// ============================================================================
///
/// Central configuration for Django backend API
/// Update baseUrl based on your development environment
/// ============================================================================

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;

class ApiConfig {
  /// Value passed at build time: `--dart-define=API_BASE_URL=https://api.example.com/api/v1`.
  static const String _configuredBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Base URL for the Django REST API.
  ///
  /// Set `API_BASE_URL` with `--dart-define`. Without it the app targets a backend
  /// on the development machine: `localhost` for web, desktop and iOS simulators,
  /// and `10.0.2.2` (the host alias) for the Android emulator.
  static String get baseUrl {
    final configured = _configuredBaseUrl.trim();
    if (configured.isNotEmpty) {
      // Endpoints already start with '/', so drop any trailing slash.
      return configured.replaceAll(RegExp(r'/*$'), '');
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api/v1';
    }
    return 'http://localhost:8000/api/v1';
  }

  /// API endpoints
  static const String authToken = '/auth/token/';
  static const String authRefresh = '/auth/token/refresh/';
  static const String authRegister = '/auth/register/';
  static const String authProfile = '/auth/profile/';
  static const String authLogout = '/auth/logout/';
  static const String diabeticProfile = '/auth/diabetic-profile/';
  static const String diabeticProfileUpdate = '/auth/diabetic-profile/update/';
  static const String authSettings = '/auth/settings/';
  static const String authSettingsUpdate = '/auth/settings/update/';

  static const String dashboard = '/health/dashboard/';
  static const String glucose = '/health/glucose/';
  static const String glucoseStats = '/health/glucose/statistics/';
  static const String glucoseRangeAnalysis = '/health/glucose/range_analysis/';
  static const String glucoseLatest = '/health/glucose/latest/';
  static const String glucoseChart = '/health/glucose/chart/';
  static const String healthCards = '/health/cards/';
  static const String healthCardsIncrement = '/health/cards/increment/';
  static const String insights = '/health/insights/';

  static const String reminders = '/reminders/';
  static const String remindersUpcoming = '/reminders/upcoming/';

  static const String chat = '/chat/';  // POST to send message
  static const String chatHistory = '/chat/history/';
  static const String chatSessions = '/chat/sessions/';
  static const String chatDeleteSession = '/chat/sessions/';  // DELETE with session_id in path

  /// JWT token expiry times
  static const Duration accessTokenExpiry = Duration(minutes: 15);
  static const Duration refreshTokenExpiry = Duration(days: 7);

  /// Request timeout
  // Keep this near the UX threshold so timeouts surface quickly with a
  // user-friendly message.
  static const Duration timeout = Duration(seconds: 6);
}
