import 'dart:async';
import 'package:chat_demo/app_utils/app_snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/chat_model.dart';
import '../../../mediator_design_pattern/models/message_model.dart';
import '../../mediators/chat_mediator.dart';
import '../../repositories/chat_repository.dart';

class ChatRoomController extends GetxController {

  final ChatRepository repository = Get.find<ChatRepository>();
  final ChatMediator mediator = Get.find<ChatMediator>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUserId => _auth.currentUser?.uid ?? '';
  String get currentUserName => _auth.currentUser?.displayName ?? '';

  late ChatModel chat;

  final messageController = TextEditingController();
  final messages = <MessageModel>[].obs;
  final isSending = false.obs;

  StreamSubscription? _messageSub;

  @override
  void onInit() {
    super.onInit();
    chat = Get.arguments as ChatModel;
    listenMessages();
    AppSnackBar.showSnackBar(msg: "NAME :: $currentUserName");
  }

  void listenMessages() {
    _messageSub = repository.getMessages(chat.id).listen((data) {
      messages.assignAll(data);
    });
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    isSending.value = true;

    await mediator.sendTextMessage(
      chat: chat,
      senderId: currentUserId,
      senderName: currentUserName,
      text: text,
    );

    messageController.clear();
    isSending.value = false;
  }

  Future<void> removeUser(String userId) async {
    await mediator.removeUserFromGroup(
      chatId: chat.id,
      userId: userId,
    );
  }

  @override
  void onClose() {
    _messageSub?.cancel();
    messageController.dispose();
    super.onClose();
  }
}
