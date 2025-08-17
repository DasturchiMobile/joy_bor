part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.success(UserCredential user) = _Success;
  const factory AuthState.failure(Failure failure) = _Failure;
}
