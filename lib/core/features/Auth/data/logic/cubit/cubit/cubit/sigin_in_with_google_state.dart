part of 'sigin_in_with_google_cubit.dart';

@freezed
class SiginInWithGoogleState with _$SiginInWithGoogleState {
  const factory SiginInWithGoogleState.initial() = _Initial;
  const factory SiginInWithGoogleState.loading() = _Loading;
  const factory SiginInWithGoogleState.success(AuthResponse response) = _Success;
  const factory SiginInWithGoogleState.failure(String message) = _Failure;
}