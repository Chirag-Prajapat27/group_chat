import 'package:chat_demo/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/chat_card.dart';
import '../auth/auth_controller.dart';
import 'chat_controller.dart';

class ChatListScreen extends GetView<ChatController> {

  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        actions: [
          /// Logout Button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog(context, authController);
            },
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () { Get.toNamed(AppRoutes.usersListScreen); },
        child: const Icon(Icons.chat),
      ),

      body: Obx(() {
        if (controller.chats.isEmpty) {
          return const Center(child: Text("No chats available"));
        }
        return ListView.builder(
          itemCount: controller.chats.length,
          itemBuilder: (context, index) {
            final chat = controller.chats[index];
            return ChatCard(chat: chat);
          },
        );
      }),
    );
  }

  /// Logout Confirmation Dialog
  void _showLogoutDialog(BuildContext context, AuthController authController) {

    Get.defaultDialog(
      title: "Logout",
      middleText: "Are you sure you want to logout?",
      textConfirm: "Logout",
      textCancel: "Cancel",

      confirmTextColor: Colors.white,
      onConfirm: () {
        authController.logout();
      },
    );
  }
}
