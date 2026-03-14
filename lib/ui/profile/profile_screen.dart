import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../data/model/user_model.dart';
import '../auth/auth_controller.dart';

class ProfileScreen extends GetView<AuthController> {

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Create Profile")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                labelText: "Name",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                final uid = FirebaseAuth.instance.currentUser!.uid;
                final phone = FirebaseAuth.instance.currentUser!.phoneNumber ?? "";

                final user = UserModel(
                  uid: uid,
                  name: controller.nameController.text,
                  phone: phone,
                  profile: "",
                  online: false,
                  lastSeen: null,
                );

                controller.saveUser(user);
              },
              child: Text("Save Profile"),
            )
          ],
        ),
      ),
    );
  }
}
