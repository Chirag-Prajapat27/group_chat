import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/user_model.dart';
import '../../data/service/chat_service.dart';
import '../../routes/app_routes.dart';

class CreateGroupController extends GetxController {
  final ChatService _chatService = ChatService.instance;

  final groupNameController = TextEditingController();

  RxList<UserModel> users = <UserModel>[].obs;
  RxList<UserModel> selectedUsers = <UserModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  void fetchUsers() {
    _chatService.getAllUsers().listen((data) {
      users.assignAll(data);
    });
  }

  void toggleUser(UserModel user) {
    if (selectedUsers.any((e) => e.uid == user.uid)) {
      selectedUsers.removeWhere((e) => e.uid == user.uid);
    } else {
      selectedUsers.add(user);
    }
  }

  bool isSelected(UserModel user) {
    return selectedUsers.any((e) => e.uid == user.uid);
  }

  Future<void> createGroup() async {
    final groupName = groupNameController.text.trim();

    if (groupName.isEmpty) {
      Get.snackbar("Validation", "Please enter group name");
      return;
    }

    if (selectedUsers.isEmpty) {
      Get.snackbar("Validation", "Please select at least 1 member");
      return;
    }

    try {
      isLoading.value = true;

      final chatId = await _chatService.createGroupChat(
        groupName: groupName,
        selectedUsers: selectedUsers,
      );

      Get.offNamed(
        AppRoutes.chatScreen,
        arguments: {
          "chatId": chatId,
          "isGroup": true,
          "title": groupName,
          "profile": "",
        },
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    groupNameController.dispose();
    super.onClose();
  }
}
