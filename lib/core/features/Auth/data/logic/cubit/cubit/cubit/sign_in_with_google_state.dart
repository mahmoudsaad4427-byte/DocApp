import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'sign_in_with_google_state.freezed.dart';

@freezed
sealed class GoogleAuthState with _$GoogleAuthState {
  const factory GoogleAuthState.initial() = _Initial;
  const factory GoogleAuthState.loading() = _Loading;
  const factory GoogleAuthState.success(AuthResponse response) = _Success;
  const factory GoogleAuthState.failure(String message) = _Failure;
}