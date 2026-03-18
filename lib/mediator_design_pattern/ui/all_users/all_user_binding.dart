import 'package:chat_demo/mediator_design_pattern/ui/all_users/all_users_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class AllUserBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AllUsersController());
  }
}