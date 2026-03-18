import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../mediator_design_pattern/mediators/chat_mediator.dart';
import '../mediator_design_pattern/mediators/firebase_chat_mediator.dart';
import '../mediator_design_pattern/repositories/chat_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<FirebaseFirestore>(FirebaseFirestore.instance);

    Get.put<ChatRepository>(
      ChatRepository(Get.find<FirebaseFirestore>()),
      permanent: true,
    );

    Get.put<ChatMediator>(
      FirebaseChatMediator(Get.find<ChatRepository>()),
      permanent: true,
    );
  }
}
