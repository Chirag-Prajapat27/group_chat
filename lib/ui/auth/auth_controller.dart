import 'package:chat_demo/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../app_utils/app_snackbar.dart';
import '../../core/storage/storage_service.dart';
import '../../data/model/user_model.dart';
import '../../data/service/auth_service.dart';

class AuthController extends GetxController {

  final AuthService _authService = AuthService();
  final StorageService storageService = StorageService.of();
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final nameController = TextEditingController();

  final phoneNumber = "".obs;

  String verificationId = "";
  final isLoading = false.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void sendOtp(String phone) {

    isLoading.value = true;
    phoneNumber.value = phone;
    _authService.sendOtp(
      phone: phone,

      codeSent: (id) {
        verificationId = id;
        isLoading.value = false;
        Get.toNamed(AppRoutes.otpScreen);
      },

      verificationFailed: (e) {
        isLoading.value = false;
        if (e.code == 'invalid-phone-number') {
          debugPrint('The provided phone number is not valid.');
          AppSnackBar.showSnackBar(msg: "The provided phone number is not valid");
        } else {
          debugPrint(e.message);
          AppSnackBar.showSnackBar(msg: e.message!);
        }
      },
    );
  }

  Future<void> verifyOtp(String otp) async {

    try {

      isLoading.value = true;

      final result = await _authService.verifyOtp(
        verificationId: verificationId,
        otp: otp,
      );

      final uid = result.user!.uid;

      storageService.setBool(StorageKey.hasLoggedIn, true);

      final doc = await _firestore
          .collection("users")
          .doc(uid)
          .get();

      isLoading.value = false;

      if (doc.exists) {
        // Get.offAllNamed(AppRoutes.chatList);
        Get.offAllNamed(AppRoutes.chatList2);
      } else {
        Get.offAllNamed(AppRoutes.profileScreen);
      }

    } catch (e) {

      isLoading.value = false;
      AppSnackBar.showSnackBar(msg: e.toString());

    }
  }

  Future<void> saveUser(UserModel user) async {

    await _firestore
        .collection("users")
        .doc(user.uid)
        .set(user.toMap());

    // Get.offAllNamed(AppRoutes.chatList);
    Get.offAllNamed(AppRoutes.chatList2);
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    storageService.remove(StorageKey.hasLoggedIn);

    Get.offAllNamed(AppRoutes.loginScreen);
  }

  @override
  void dispose() {
    super.dispose();
    phoneController.dispose();
    otpController.dispose();
    nameController.dispose();
  }

}
