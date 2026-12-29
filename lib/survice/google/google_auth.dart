import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GoogleAuthService {
  static const String _webClientId =
      '726583266463-jvi1ck5p81uc675cpac03s7b8309pp3v.apps.googleusercontent.com';
  static const String _iosClientId =
      '726583266463-r13h1irtl0515o73rq8hpf1441icmp70.apps.googleusercontent.com';

  static Future<AuthResponse?> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn.instance;

    await googleSignIn.initialize(
      clientId: _iosClientId,
      serverClientId: _webClientId,
    );

    final googleUser = await googleSignIn.authenticate();
    final idToken = googleUser.authentication.idToken;

    if (idToken == null) {
      throw Exception('تعذر الحصول على idToken من Google');
    }

    return await Supabase.instance.client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  }    
}