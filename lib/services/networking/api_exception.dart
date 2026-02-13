enum ApiErrorType {
  timeout,
  network,
  unauthorized,
  forbidden,
  notFound,
  server,
  cancelled,
  invalidResponse,
  unknown,
}

class ApiException implements Exception {
  const ApiException({
    required this.type,
    required this.message,
    this.statusCode,
    this.cause,
  });

  final ApiErrorType type;
  final String message;
  final int? statusCode;
  final Object? cause;

  factory ApiException.timeout([String message = 'Request timed out.']) {
    return ApiException(type: ApiErrorType.timeout, message: message);
  }

  factory ApiException.network([String message = 'No internet connection.']) {
    return ApiException(type: ApiErrorType.network, message: message);
  }

  factory ApiException.cancelled([String message = 'Request was cancelled.']) {
    return ApiException(type: ApiErrorType.cancelled, message: message);
  }

  factory ApiException.invalidResponse(String message, {Object? cause}) {
    return ApiException(
      type: ApiErrorType.invalidResponse,
      message: message,
      cause: cause,
    );
  }

  factory ApiException.unknown(String message, {Object? cause}) {
    return ApiException(
      type: ApiErrorType.unknown,
      message: message,
      cause: cause,
    );
  }

  factory ApiException.fromStatusCode(
    int statusCode, {
    String? message,
    Object? cause,
  }) {
    final fallbackMessage = switch (statusCode) {
      401 => 'Unauthorized request.',
      403 => 'Access denied.',
      404 => 'Requested resource was not found.',
      _ => 'Server responded with an error.',
    };

    final type = switch (statusCode) {
      401 => ApiErrorType.unauthorized,
      403 => ApiErrorType.forbidden,
      404 => ApiErrorType.notFound,
      _ => ApiErrorType.server,
    };

    return ApiException(
      type: type,
      message: message ?? fallbackMessage,
      statusCode: statusCode,
      cause: cause,
    );
  }

  @override
  String toString() {
    return 'ApiException(type: $type, message: $message, statusCode: $statusCode)';
  }
}
