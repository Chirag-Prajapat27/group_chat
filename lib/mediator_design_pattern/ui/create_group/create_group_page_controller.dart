import 'package:chat_demo/mediator_design_pattern/models/app_user_model.dart';
import 'package:chat_demo/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../mediators/chat_mediator.dart';

class CreateGroupPageController extends GetxController {

  final ChatMediator mediator = Get.find<ChatMediator>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUserId => _auth.currentUser?.uid ?? '';

  final groupNameController = TextEditingController();
  final selectedUsers = <AppUserModel>[].obs;
  final isCreating = false.obs;

  void toggleUser(AppUserModel user) {
    if (selectedUsers.any((e) => e.uid == user.uid)) {
      selectedUsers.removeWhere((e) => e.uid == user.uid);
    } else {
      selectedUsers.add(user);
    }
  }

  Future<void> createGroup() async {
    final groupName = groupNameController.text.trim();

    if (groupName.isEmpty || selectedUsers.isEmpty) {
      Get.snackbar('Error', 'Enter group name and select users');
      return;
    }

    isCreating.value = true;

    final chat = await mediator.createGroup(
      currentUserId: currentUserId,
      groupName: groupName,
      memberIds: selectedUsers.map((e) => e.uid).toList(),
    );

    isCreating.value = false;

    Get.offNamed(AppRoutes.chatRoom, arguments: chat);
  }

  @override
  void onClose() {
    groupNameController.dispose();
    super.onClose();
  }
}
