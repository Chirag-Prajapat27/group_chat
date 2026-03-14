import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/message_model.dart';
import '../../data/service/chat_service.dart';

class ChatController extends GetxController {
  late final String chatId;
  late final String receiverId;
  late final String receiverName;
  late final String receiverProfile;

  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxBool isLoading = true.obs;

  final TextEditingController messageController = TextEditingController();

  StreamSubscription<List<MessageModel>>? _subscription;

  String get myUid => FirebaseAuth.instance.currentUser!.uid;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments as Map<String, dynamic>? ?? {};

    chatId = args['chatId'] ?? '';
    receiverId = args['receiverId'] ?? '';
    receiverName = args['receiverName'] ?? 'User';
    receiverProfile = args['receiverProfile'] ?? '';

    if (chatId.isEmpty || receiverId.isEmpty) {
      Get.snackbar(
        'Error',
        'Invalid chat arguments',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    _listenMessages();
    _markChatAsRead();
  }

  void _listenMessages() {
    _subscription = ChatService.instance.getMessages(chatId).listen((data) {
      messages.assignAll(data);
      isLoading.value = false;
    });
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    try {
      await ChatService.instance.sendMessage(
        chatId: chatId,
        receiverId: receiverId,
        text: text,
      );

      messageController.clear();
    } catch (_) {
      Get.snackbar(
        'Error',
        'Unable to send message',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _markChatAsRead() async {
    try {
      await ChatService.instance.markMessagesAsRead(
        chatId: chatId,
        myUid: myUid,
      );
    } catch (_) {}
  }

  String formatMessageTime(DateTime? dateTime) {
    if (dateTime == null) return '';

    final hour = dateTime.hour > 12
        ? dateTime.hour - 12
        : dateTime.hour == 0
        ? 12
        : dateTime.hour;

    final minute = dateTime.minute.toString().padLeft(2, '0');
    final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $amPm';
  }

  @override
  void onClose() {
    _subscription?.cancel();
    messageController.dispose();
    super.onClose();
  }
}
