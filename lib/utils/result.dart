sealed class Result<T> {
  /// Result value. It can be a message, an object, etc.
  final T value;

  Result({required this.value});
}

final class Success<T> extends Result<T> {
  Success({required super.value});
}

final class Failure<T> extends Result<T> {
  final Exception? error;
  Failure({this.error, required super.value});
}
