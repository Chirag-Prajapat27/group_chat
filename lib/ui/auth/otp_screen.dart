import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import 'auth_controller.dart';

class OtpScreen extends GetView<AuthController> {

  OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("OTP Verification")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller.otpController,
              decoration: InputDecoration(
                labelText: "Enter OTP",
              ),
            ),

            SizedBox(height: 20),

            Obx(() {
              return controller.isLoading.value
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: () {
                  controller.verifyOtp(controller.otpController.text);
                },
                child: Text("Verify"),
              );
            })
          ],
        ),
      ),
    );
  }
}
