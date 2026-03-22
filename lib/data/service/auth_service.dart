import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> sendOtp({
    required String phone,
    required Function(String verificationId) codeSent,
    required Function(FirebaseAuthException e) verificationFailed,
  }) async {
    if (kIsWeb) {
      // 🌐 WEB (invisible reCAPTCHA)
      try {
        final confirmationResult = await _auth.signInWithPhoneNumber(
          phone,
          RecaptchaVerifier(
            container: 'recaptcha-container',
            size: RecaptchaVerifierSize.compact,
            auth: FirebaseAuthPlatform.instance,
          ),
        );

        // For web, verificationId comes from confirmationResult
        codeSent(confirmationResult.verificationId);
      } catch (e) {
        verificationFailed(e as FirebaseAuthException);
      }
    } else {
      await _auth.verifyPhoneNumber(
        phoneNumber: phone,
        verificationCompleted: (PhoneAuthCredential credential) {},

        // verificationFailed: (FirebaseAuthException e) {
        //   if (e.code == 'invalid-phone-number') {
        //     debugPrint('The provided phone number is not valid.');
        //     AppSnackBar.showSnackBar(msg: "The provided phone number is not valid");
        //   } else {
        //     debugPrint(e.message);
        //     AppSnackBar.showSnackBar(msg: e.message!);
        //   }
        //
        // },
        verificationFailed: verificationFailed,

        codeSent: (String verificationId, int? resendToken) {
          codeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    }
  }

  Future<UserCredential> verifyOtp({
    required String verificationId,
    required String otp,
  }) async {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: otp,
    );

    return await _auth.signInWithCredential(credential);
  }
}
