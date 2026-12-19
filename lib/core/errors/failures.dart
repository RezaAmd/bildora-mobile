/// Base class for all failures in the application
sealed class Failure {
  final String message;
  
  const Failure(this.message);
}

/// Server error (5xx)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'خطای سرور رخ داده است']);
}

/// Unauthorized (401)
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'لطفا دوباره وارد شوید']);
}

/// Not found (404)
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'اطلاعات یافت نشد']);
}

/// Validation error (400)
class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;
  
  const ValidationFailure(
    super.message, {
    this.errors,
  });
}

/// Network connectivity error
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'لطفا اتصال اینترنت خود را بررسی کنید']);
}

/// Unexpected error
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'خطای غیرمنتظره‌ای رخ داد']);
}
