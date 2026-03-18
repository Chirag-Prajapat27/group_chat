import 'package:chat_demo/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/message_model.dart';
import 'chat_room_controller.dart';

class ChatRoomScreen extends GetView<ChatRoomController> {
  const ChatRoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isGroup = controller.chat.type == 'group';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isGroup
              ? (controller.chat.name ?? 'Group Chat')
              : 'Chat Room',
        ),
        centerTitle: true,
        actions: [
          if (isGroup)
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') {
                  Get.toNamed(AppRoutes.createGroup, arguments: controller.chat);
                } else if (value == 'add') {
                  Get.snackbar('Info', 'Add member screen can be added next');
                } else if (value == 'members') {
                  _showMembersBottomSheet(context);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'edit',
                  child: Text('Edit Group'),
                ),
                PopupMenuItem(
                  value: 'add',
                  child: Text('Add Members'),
                ),
                PopupMenuItem(
                  value: 'members',
                  child: Text('View Members'),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.messages.isEmpty) {
                return const Center(
                  child: Text(
                    'No messages yet.\nStart chatting!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final MessageModel message = controller.messages[index];
                  final isMe = message.senderId == controller.currentUserId;
                  final isSystem = message.messageType == 'system';

                  if (isSystem) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            message.message,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  }

                  return Align(
                    alignment:
                    isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blue : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: isMe
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          if (isGroup && !isMe)
                            Text(
                              message.senderName,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isMe ? Colors.white70 : Colors.blueGrey,
                              ),
                            ),
                          if (isGroup && !isMe) const SizedBox(height: 4),
                          Text(
                            message.message,
                            style: TextStyle(
                              color: isMe ? Colors.white : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatTime(message.createdAt),
                            style: TextStyle(
                              fontSize: 10,
                              color: isMe ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 6,
              color: Colors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.messageController,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => controller.sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Obx(() {
              return InkWell(
                onTap: controller.isSending.value ? null : controller.sendMessage,
                borderRadius: BorderRadius.circular(30),
                child: CircleAvatar(
                  radius: 24,
                  child: controller.isSending.value
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.send),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showMembersBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Group Members',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...controller.chat.members.map(
                  (memberId) => ListTile(
                title: Text(memberId),
                trailing: IconButton(
                  onPressed: () async {
                    await controller.removeUser(memberId);
                    Get.back();
                    Get.snackbar('Success', 'User removed from group');
                  },
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatTime(int millis) {
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '${hour == 0 ? 12 : hour}:$minute $period';
  }
}
