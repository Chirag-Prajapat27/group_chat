import 'package:chat_demo/routes/app_routes.dart';
import 'package:chat_demo/ui/user/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/user_model.dart';
import '../../data/service/chat_service.dart';
import '../../widgets/user_card.dart';

class UsersListScreen extends GetView<UserController> {
  const UsersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select User"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.users.isEmpty) {
          return const Center(
            child: Text("No users found"),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 12),
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            final UserModel user = controller.users[index];

            return UserCard(
              user: user,
              onTap: () async {
                final chatId = await ChatService.instance.startOrOpenPrivateChat(
                  otherUser: user,
                );

                Get.snackbar("Success", "Chat opened: $chatId");

                /// Navigate to chat screen later
                /// Get.to(() => ChatScreen(chatId: chatId, user: user));
              },
            );
          },
        );
      }),
    );
  }
}
