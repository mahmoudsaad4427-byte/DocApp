import 'package:supabase_flutter/supabase_flutter.dart';

 class AuthRepository {
  final SupabaseClient _client;
  AuthRepository(this._client);

  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _client.auth.signInWithPassword(
      password: password,
      email: email.trim(),
    );
  }
}
