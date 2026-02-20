/// Environment Configuration
/// 
/// Manages environment variables and API configuration
class Environment {
  // Private constructor to prevent instantiation
  Environment._();

  // Backend API Base URL
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://taller.ourshop.work',
  );

  // API Version
  static const String apiVersion = 'v1';

  // WebRTC Configuration
  static const int defaultVideoWidth = int.fromEnvironment(
    'VIDEO_WIDTH',
    defaultValue: 1920,
  );

  static const int defaultVideoHeight = int.fromEnvironment(
    'VIDEO_HEIGHT',
    defaultValue: 1080,
  );

  static const int defaultFrameRate = int.fromEnvironment(
    'FRAME_RATE',
    defaultValue: 60,
  );

  static const int defaultBitrate = int.fromEnvironment(
    'BITRATE',
    defaultValue: 6000,
  );

  // Debug mode
  static const bool isDebug = bool.fromEnvironment(
    'DEBUG_MODE',
    defaultValue: true,
  );

  // Logging
  static const bool enableLogging = bool.fromEnvironment(
    'ENABLE_LOGGING',
    defaultValue: true,
  );
}
