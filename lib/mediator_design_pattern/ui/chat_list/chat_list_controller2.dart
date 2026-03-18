import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/chat_model.dart';
import '../../repositories/chat_repository.dart';

class ChatListController2 extends GetxController {

  final ChatRepository repository = Get.find<ChatRepository>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUserId => _auth.currentUser?.uid ?? '';

  final chats = <ChatModel>[].obs;
  final isLoading = true.obs;

  StreamSubscription? _chatSub;

  @override
  void onInit() {
    super.onInit();
    listenChats();
  }

  void listenChats() {
    _chatSub = repository.getUserChats(currentUserId).listen((data) {
      chats.assignAll(data);
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    _chatSub?.cancel();
    super.onClose();
  }
}
