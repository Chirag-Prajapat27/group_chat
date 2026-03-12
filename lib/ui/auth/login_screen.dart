import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import 'auth_controller.dart';

class LoginScreen extends GetView<AuthController> {

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Login")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller.phoneController,
              decoration: InputDecoration(
                labelText: "Phone Number",
              ),
            ),

            SizedBox(height: 20),

            Obx(() {
              return controller.isLoading.value
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                    onPressed: () {
                      controller.sendOtp(controller.phoneController.text);
                    },
                    child: Text("Send OTP"),
                  );
            }),
          ],
        ),
      ),
    );
  }
}
