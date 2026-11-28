class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class NetworkException extends ApiException {
  NetworkException(super.message);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException([super.message = 'Unauthorized']);
}

class NotFoundException extends ApiException {
  NotFoundException([super.message = 'Not found']);
}

class ServerErrorException extends ApiException {
  ServerErrorException([super.message = 'Internal server error']);
}
