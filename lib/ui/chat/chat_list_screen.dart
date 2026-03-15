import 'package:chat_demo/app_utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../auth/auth_controller.dart';
import 'chat_list_controller.dart';

class ChatListScreen extends GetView<ChatListController> {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: const Text('Chats'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.createGroupScreen);
            },
            icon: const Icon(Icons.group_add),
          ),

          /// Logout Button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog(context, authController);
            },
          ),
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
                      backgroundImage: item.profile.isNotEmpty
                          ? NetworkImage(item.profile)
                          : null,
                      child: item.profile.isEmpty
                          ? Text(
                        item.title.isNotEmpty
                            ? item.title[0].toUpperCase()
                            : "G",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title.isNotEmpty
                                      ? item.title
                                      : (item.isGroup ? "Group Chat" : "User"),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (item.isGroup)
                                Container(
                                  margin: const EdgeInsets.only(left: 8),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    "Group",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.chat.lastMessage.isNotEmpty
                                ? item.chat.lastMessage
                                : (item.isGroup
                                ? 'Group created'
                                : 'Start chatting...'),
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
                          Utils.formatLastTimeStamp(item.chat.lastMessageTime),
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
                            unreadCount > 99
                                ? "99+"
                                : unreadCount.toString(),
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
