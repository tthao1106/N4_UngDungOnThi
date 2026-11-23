
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class GoogleAuthService {
  static final GoogleSignIn _googleSignIn =
      GoogleSignIn.instance;

  static bool _initialized = false;

  // Khởi tạo Google Sign-In cho Android
  static Future<void> initialize() async {
    if (kIsWeb || _initialized) return;

    await _googleSignIn.initialize();

    _initialized = true;
  }

  // Đăng nhập Google và lấy Firebase ID Token
  static Future<String> signInAndGetIdToken() async {
    try {
      UserCredential userCredential;

      if (kIsWeb) {
        // WEB: Đăng nhập bằng Firebase Popup
        final provider = GoogleAuthProvider();

        userCredential = await FirebaseAuth.instance
            .signInWithPopup(provider);
      } else {
        // ANDROID: Đăng nhập bằng Google Sign-In
        await initialize();

        final googleUser =
            await _googleSignIn.authenticate();

        final googleAuth = googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        userCredential = await FirebaseAuth.instance
            .signInWithCredential(credential);
      }

      // Lấy Firebase ID Token
      final firebaseIdToken =
          await userCredential.user?.getIdToken();

      if (firebaseIdToken == null) {
        throw Exception('Không lấy được Firebase ID Token');
      }

      return firebaseIdToken;

    } on FirebaseAuthException catch (e) {
      throw Exception(
        e.message ?? 'Đăng nhập Google thất bại',
      );
    } catch (e) {
      throw Exception(
        'Đăng nhập Google thất bại: $e',
      );
    }
  }

  // Đăng xuất Google
  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();

    if (!kIsWeb && _initialized) {
      await _googleSignIn.signOut();
    }
  }
}
