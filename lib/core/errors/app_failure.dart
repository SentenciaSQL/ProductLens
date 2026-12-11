sealed class AppFailure implements Exception {
  const AppFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message, {super.cause});
}

class NotFoundFailure extends AppFailure {
  const NotFoundFailure(super.message, {super.cause});
}

class CacheFailure extends AppFailure {
  const CacheFailure(super.message, {super.cause});
}

class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure(super.message, {super.cause});
}
