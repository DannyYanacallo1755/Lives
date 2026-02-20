/// Custom exceptions for the application
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => 'ServerException: $message (Status: $statusCode)';
}

class NetworkException implements Exception {
  final String message;

  NetworkException({required this.message});

  @override
  String toString() => 'NetworkException: $message';
}

class WebRTCException implements Exception {
  final String message;
  final String? code;

  WebRTCException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'WebRTCException: $message ${code != null ? '(Code: $code)' : ''}';
}

class CameraException implements Exception {
  final String message;

  CameraException({required this.message});

  @override
  String toString() => 'CameraException: $message';
}

class ValidationException implements Exception {
  final String message;
  final Map<String, dynamic>? errors;

  ValidationException({
    required this.message,
    this.errors,
  });

  @override
  String toString() => 'ValidationException: $message';
}

class CacheException implements Exception {
  final String message;

  CacheException({required this.message});

  @override
  String toString() => 'CacheException: $message';
}
