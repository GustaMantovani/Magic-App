sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);
}

class Failure<T> extends Result<T> {
  final String message;
  final Exception? exception;

  const Failure(this.message, [this.exception]);
}

extension ResultExtensions<T> on Result<T> {
  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => isSuccess ? (this as Success<T>).data : null;

  String? get errorOrNull => isFailure ? (this as Failure<T>).message : null;

  Result<R> map<R>(R Function(T data) mapper) {
    return switch (this) {
      Success<T> success => Success(mapper(success.data)),
      Failure<T> failure => Failure(failure.message, failure.exception),
    };
  }

  Result<R> flatMap<R>(Result<R> Function(T data) mapper) {
    return switch (this) {
      Success<T> success => mapper(success.data),
      Failure<T> failure => Failure(failure.message, failure.exception),
    };
  }
}
