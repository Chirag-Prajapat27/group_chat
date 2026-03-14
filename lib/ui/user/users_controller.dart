import 'dart:async';
import 'package:chat_demo/app_utils/app_snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../data/model/app_user_model.dart';
import '../../data/service/chat_service.dart';
import '../../data/service/user_service.dart';
import '../../routes/app_routes.dart';

class UsersController extends GetxController {
  final RxList<AppUserModel> users = <AppUserModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool isStartingChat = false.obs;

  StreamSubscription<List<AppUserModel>>? _subscription;

  String get myUid => FirebaseAuth.instance.currentUser!.uid;

  @override
  void onInit() {
    super.onInit();
    _listenUsers();
  }

  void _listenUsers() {
    _subscription = UserService.instance.getAllUsers(myUid).listen((data) {
      users.assignAll(data);
      isLoading.value = false;
    });
  }

  Future<void> onUserTap(AppUserModel user) async {
    if (isStartingChat.value) return;

    try {
      isStartingChat.value = true;

      final chatId = await ChatService.instance.startOrOpenPrivateChat(
        otherUser: user,
      );

      Get.toNamed(
        AppRoutes.chatScreen,
        arguments: {
          'chatId': chatId,
          'receiverId': user.uid,
          'receiverName': user.name,
          'receiverProfile': user.profile,
        },
      );
    } catch (e) {
      AppSnackBar.showSnackBar(msg: 'Unable to start chat');
    } finally {
      isStartingChat.value = false;
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
