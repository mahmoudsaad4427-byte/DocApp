part of 'sign_in_with_password_cubit.dart';

@freezed
class SignInWithPasswordState with _$SignInWithPasswordState {
  const factory SignInWithPasswordState.initial() = _Initial;
  const factory SignInWithPasswordState.loading() = _Loading;
  const factory SignInWithPasswordState.authenticated(User? user) =
      _Authenticated;
  const factory SignInWithPasswordState.error(String message) = _Error;
}