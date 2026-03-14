import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/auth_controller.dart';
import 'chat_list_controller.dart';

class ChatListScreen extends GetView<ChatListController> {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        centerTitle: true,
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
        onPressed: controller.goToUsersList,
        child: const Icon(Icons.chat),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.chatItems.isEmpty) {
          return const Center(child: Text('No chats yet'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(14),
          itemCount: controller.chatItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = controller.chatItems[index];
            final unreadCount = item.chat.unreadCounts[controller.myUid] ?? 0;

            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => controller.openChat(item),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: item.otherUser.profile.isNotEmpty
                          ? NetworkImage(item.otherUser.profile)
                          : null,
                      child: item.otherUser.profile.isEmpty
                          ? Text(item.otherUser.name[0].toUpperCase())
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.otherUser.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.chat.lastMessage.isEmpty
                                ? 'Start chatting...'
                                : item.chat.lastMessage,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          controller.formatLastTime(item.chat.lastMessageTime),
                          style: TextStyle(
                            fontSize: 11,
                            color: unreadCount > 0 ? Colors.green : Colors.grey,
                            fontWeight:
                            unreadCount > 0 ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        unreadCount > 0
                            ? Container(
                          width: 22,
                          height: 22,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                            : const SizedBox(height: 22),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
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
