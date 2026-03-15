import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/service/chat_service.dart';

class ChatController extends GetxController {
  final ChatService _chatService = ChatService.instance;

  late String chatId;
  late bool isGroup;
  late String title;
  late String profile;
  late String receiverId;


  final messageController = TextEditingController();
  RxBool isSending = false.obs;

  Stream<QuerySnapshot<Map<String, dynamic>>>? messagesStream;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments ?? {};

    chatId = args['chatId'] ?? '';
    isGroup = args['isGroup'] ?? false;
    title = args['title'] ?? 'Chat';
    profile = args['profile'] ?? '';
    receiverId = args['receiverId'] ?? '';

    messagesStream = _chatService.getMessages(chatId);

    _chatService.resetUnreadCount(chatId);
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    try {
      isSending.value = true;

      await _chatService.sendMessage(
        chatId: chatId,
        text: text,
      );

      messageController.clear();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isSending.value = false;
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
