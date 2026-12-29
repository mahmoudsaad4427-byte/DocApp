import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepoWithGoogle {
  final SupabaseClient _client = Supabase.instance.client;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;
  Future<void> _ensureInitialized() async {
    if (_isInitialized) {
      return;
    }
    await _googleSignIn.initialize(
      serverClientId:
          '726583266463-mhmv37k7gaibl4hte90jr9g3cbfrv06a.apps.googleusercontent.com',
    );
    _isInitialized = true;
  }

  Future<AuthResponse> googleSignIn() async {
    await _ensureInitialized();
    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
    final String? idToken = googleUser.authentication.idToken;
    if (idToken == null) {
       throw const AuthApiException('Unable to obtain verification token from Google.');
    }
    return _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  }
}
