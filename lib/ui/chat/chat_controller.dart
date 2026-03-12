import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../data/model/chat_model.dart';
import '../../../data/service/chat_service.dart';

class ChatController extends GetxController {

  final ChatService _chatService = ChatService();

  final chats = <ChatModel>[].obs;

  final userId = "".obs; // replace with auth user

  @override
  void onInit() {
    super.onInit();
    userId.value = FirebaseAuth.instance.currentUser!.uid;
    listenChats();
  }

  void listenChats() {
    _chatService.getChats(userId.value).listen((chatList) {
      chats.value = chatList;
    });
  }
}
