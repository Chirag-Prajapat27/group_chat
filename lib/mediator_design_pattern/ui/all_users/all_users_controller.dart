import 'dart:async';
import 'package:chat_demo/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../mediator_design_pattern/models/app_user_model.dart';
import '../../mediators/chat_mediator.dart';
import '../../repositories/chat_repository.dart';

class AllUsersController extends GetxController {

  final ChatRepository repository = Get.find<ChatRepository>();
  final ChatMediator mediator = Get.find<ChatMediator>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUserId => _auth.currentUser?.uid ?? '';

  final users = <AppUserModel>[].obs;
  final isLoading = true.obs;

  StreamSubscription? _userSub;

  @override
  void onInit() {
    super.onInit();
    listenUsers();
  }

  void listenUsers() {
    _userSub = repository.getAllUsers().listen((snapshot) {
      final data = snapshot.docs
          .map((e) => AppUserModel.fromMap(e.data()))
          .where((e) => e.uid != currentUserId)
          .toList();

      users.assignAll(data);
      isLoading.value = false;
    });
  }

  Future<void> openChatWithUser(AppUserModel user) async {
    final chat = await mediator.openOrCreateSingleChat(
      currentUserId: currentUserId,
      otherUserId: user.uid,
    );

    Get.toNamed(AppRoutes.chatRoom, arguments: chat);
  }

  @override
  void onClose() {
    _userSub?.cancel();
    super.onClose();
  }
}
