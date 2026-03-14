import 'dart:async';
import 'package:get/get.dart';
import '../../data/model/user_model.dart';
import '../../data/service/user_service.dart';

class UserController extends GetxController {
  final UserService _userService = UserService();

  final RxList<UserModel> users = <UserModel>[].obs;
  final RxBool isLoading = true.obs;

  StreamSubscription<List<UserModel>>? _usersSubscription;

  @override
  void onInit() {
    super.onInit();
    listenUsers();
  }

  void listenUsers() {
    isLoading.value = true;

    _usersSubscription = _userService.getUsers().listen(
          (userList) {
        users.assignAll(userList);
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        Get.snackbar("Error", "Failed to load users");
      },
    );
  }

  @override
  void onClose() {
    _usersSubscription?.cancel();
    super.onClose();
  }
}
