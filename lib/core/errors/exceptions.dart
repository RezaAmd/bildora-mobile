/// Base class for all exceptions
class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, [this.statusCode]);

  @override
  String toString() => 'AppException: $message (Status: $statusCode)';
}

class ServerException extends AppException {
  ServerException([super.message = 'Server error', super.statusCode]);
}

class UnauthorizedException extends AppException {
  UnauthorizedException([super.message = 'Unauthorized', super.statusCode = 401]);
}

class NotFoundException extends AppException {
  NotFoundException([super.message = 'Not found', super.statusCode = 404]);
}

class ValidationException extends AppException {
  final Map<String, dynamic>? errors;

  ValidationException(super.message, [this.errors, super.statusCode = 400]);
}

class NetworkException extends AppException {
  NetworkException([super.message = 'Network error']);
}

class CacheException extends AppException {
  CacheException([super.message = 'Cache error']);
}
