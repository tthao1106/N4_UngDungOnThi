import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService
{
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static bool _isInitialized = false;
  static const String _serverClientId = '362729659774-n6cb32190bb11vbqj4s6nn5ete3tv8fh.apps.googleusercontent.com';
  static Future<void> initialize() async
  {
    if(_isInitialized) return;
    await _googleSignIn.initialize(serverClientId: _serverClientId);
    _isInitialized = true;
  }

  static Future<String> signInAndGetIdToken() async 
  {
    await initialize();
    final GoogleSignInAccount account = await _googleSignIn.authenticate();
    final GoogleSignInAuthentication authentication = account.authentication;
    final String? idToken = authentication.idToken;
    if(idToken == null)
    {
      throw Exception("Không lấy được Google ID Token");
    }
    return idToken;
  }
}