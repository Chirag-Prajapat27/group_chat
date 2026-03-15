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
  final bool isGroup;
  final String title;
  final String profile;

  ChatListItemModel({
    required this.chat,
    required this.otherUser,
    required this.isGroup,
    required this.title,
    required this.profile,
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
    isLoading.value = true;

    _subscription = ChatService.instance.getMyChats().listen(
          (chats) async {
        try {
          final List<ChatListItemModel> items = [];

          for (final chat in chats) {
            // ==========================
            // GROUP CHAT
            // ==========================
            if (chat.isGroup) {
              items.add(
                ChatListItemModel(
                  chat: chat,
                  otherUser: AppUserModel(uid: '', name: '',
                    profile: '', phone: '', online: false, lastSeen: DateTime(0),
                  ),
                  isGroup: true,
                  title: chat.groupName.isNotEmpty
                      ? chat.groupName
                      : 'Group Chat',
                  profile: chat.groupImage,
                ),
              );
              continue;
            }

            // ==========================
            // PRIVATE CHAT
            // ==========================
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
                isGroup: false,
                title: otherUser.name,
                profile: otherUser.profile,
              ),
            );
          }

          chatItems.assignAll(items);
        } catch (e) {
          Get.snackbar(
            'Error',
            'Unable to fetch chats',
            snackPosition: SnackPosition.BOTTOM,
          );
        } finally {
          isLoading.value = false;
        }
      },
      onError: (error) {
        isLoading.value = false;
        Get.snackbar(
          'Error',
          error.toString(),
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }

  void goToUsersList() {
    Get.toNamed(AppRoutes.usersListScreen);
  }

  void openChat(ChatListItemModel item) {
    Get.toNamed(
      AppRoutes.chatScreen,
      arguments: {
        'chatId': item.chat.chatId,
        'isGroup': item.isGroup,
        'title': item.title,
        'receiverId': item.isGroup ? '' : item.otherUser.uid,
        'profile': item.profile,
      },
    );
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
