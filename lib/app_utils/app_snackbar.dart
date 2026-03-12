import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class AppSnackBar {
  static showSnackBar({Color bgColor = Colors.black, required String? msg}) {
    if (msg == null || msg.isEmpty) {
      return;
    }
    try {
      final context = Get.key.currentContext;
      if (context != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Flushbar(
            message: msg,
            // messageText: Text(msg, style: AppTextStyles.textStyle1(context, 14.sp, color: Colors.white)),
            backgroundColor: bgColor,
            duration: const Duration(seconds: 3),
            flushbarPosition: FlushbarPosition.TOP,
            margin: const EdgeInsets.all(8),
            borderRadius: BorderRadius.circular(8),
          ).show(context);
        });
      } else {
        Fluttertoast.showToast(msg: msg);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: msg);
    }
  }
}
