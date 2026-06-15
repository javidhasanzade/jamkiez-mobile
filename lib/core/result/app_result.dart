import 'package:jamkiez_mobile/core/network/api_exception.dart';

sealed class AppResult<T> {
  const AppResult();
}

final class AppSuccess<T> extends AppResult<T> {
  const AppSuccess(this.data);

  final T data;
}

final class AppFailure<T> extends AppResult<T> {
  const AppFailure(this.exception);

  final ApiException exception;
}
