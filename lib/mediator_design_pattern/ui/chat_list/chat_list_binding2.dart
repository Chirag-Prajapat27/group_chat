import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'chat_list_controller2.dart';

class ChatListBinding2 extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatListController2());
  }
}