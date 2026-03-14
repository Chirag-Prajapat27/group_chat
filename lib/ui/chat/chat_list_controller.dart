import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../data/model/app_user_model.dart';
import '../../data/model/chat_model.dart';
import '../../data/service/chat_service.dart';
import '../../data/service/user_service.dart';
import '../../routes/app_routes.dart';

class ChatListItemModel {
  final ChatModel chat;
  final AppUserModel otherUser;

  ChatListItemModel({
    required this.chat,
    required this.otherUser,
  });
}

class ChatListController extends GetxController {
  final RxList<ChatListItemModel> chatItems = <ChatListItemModel>[].obs;
  final RxBool isLoading = true.obs;

  StreamSubscription<List<ChatModel>>? _subscription;

  String get myUid => FirebaseAuth.instance.currentUser!.uid;

  @override
  void onInit() {
    super.onInit();
    _listenChats();
  }

  void _listenChats() {
    _subscription = ChatService.instance.getMyChats().listen((chats) async {
      try {
        final List<ChatListItemModel> items = [];

        for (final chat in chats) {
          if (chat.isGroup) {
            continue; // later we can handle group chat
          }

          final otherUserId = chat.users.firstWhere(
                (id) => id != myUid,
            orElse: () => '',
          );

          if (otherUserId.isEmpty) continue;

          final otherUser = await UserService.instance.getUserById(otherUserId);
          if (otherUser == null) continue;

          items.add(
            ChatListItemModel(
              chat: chat,
              otherUser: otherUser,
            ),
          );
        }

        chatItems.assignAll(items);
      } catch (_) {
        Get.snackbar(
          'Error',
          'Unable to fetch chats',
          snackPosition: SnackPosition.BOTTOM,
        );
      } finally {
        isLoading.value = false;
      }
    });
  }

  void goToUsersList() {
    Get.toNamed(AppRoutes.usersListScreen);
  }

  void openChat(ChatListItemModel item) {
    Get.toNamed(
      AppRoutes.chatScreen,
      arguments: {
        'chatId': item.chat.chatId,
        'receiverId': item.otherUser.uid,
        'receiverName': item.otherUser.name,
        'receiverProfile': item.otherUser.profile,
      },
    );
  }

  String formatLastTime(DateTime? dateTime) {
    if (dateTime == null) return '';

    final now = DateTime.now();

    final isToday = now.year == dateTime.year &&
        now.month == dateTime.month &&
        now.day == dateTime.day;

    if (isToday) {
      final hour = dateTime.hour > 12
          ? dateTime.hour - 12
          : dateTime.hour == 0
          ? 12
          : dateTime.hour;

      final minute = dateTime.minute.toString().padLeft(2, '0');
      final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';

      return '$hour:$minute $amPm';
    }

    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
