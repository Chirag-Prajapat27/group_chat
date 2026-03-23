import 'package:chat_demo/app_utils/typography.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../theme/app_colors.dart';
import '../../core/storage/storage_service.dart';
import '../../routes/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final StorageService storageService = StorageService.of();
  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 9), _handleNavigation);
  }

  Future<void> _handleNavigation() async {

    if(user == null) {
      Get.offAllNamed(AppRoutes.loginScreen);
    } else {
      // Get.offAllNamed(AppRoutes.chatList);
      Get.offAllNamed(AppRoutes.chatList2);
    }

  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    return Scaffold(
      backgroundColor: appColors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // SizedBox.expand(child: Image.asset(AppAssets.splashBackground, fit: BoxFit.fill)),
            Padding(
              padding: EdgeInsets.only(bottom: Get.height * 0.3),
              // child: Center(child: Image.asset(AppAssets.splashGif)),
              child: Center(child: Text("Welcome to Chat App",
                style: AppTextStyles.textStyle(context, 20.sp, color: appColors.white),)
             ),
            )
          ],
        ),
      ),
    );
  }
}
