import 'package:chat_demo/mediator_design_pattern/ui/all_users/all_user_binding.dart';
import 'package:chat_demo/mediator_design_pattern/ui/all_users/all_users_screen.dart';
import 'package:chat_demo/mediator_design_pattern/ui/chat_list/chat_list_binding2.dart';
import 'package:chat_demo/mediator_design_pattern/ui/chat_list/chat_list_screen2.dart';
import 'package:chat_demo/mediator_design_pattern/ui/chat_room/chat_room_binding.dart';
import 'package:chat_demo/mediator_design_pattern/ui/chat_room/chat_room_screen.dart';
import 'package:chat_demo/mediator_design_pattern/ui/create_group/create_group_page.dart';
import 'package:chat_demo/mediator_design_pattern/ui/create_group/create_group_page_binding.dart';
import 'package:chat_demo/ui/auth/auth_binding.dart';
import 'package:chat_demo/ui/auth/login_screen.dart';
import 'package:chat_demo/ui/auth/otp_screen.dart';
import 'package:chat_demo/ui/chat/chat_list_binding.dart';
import 'package:chat_demo/ui/chat/chat_list_screen.dart';
import 'package:chat_demo/ui/message/chat_screen.dart';
import 'package:chat_demo/ui/splash/splash_page.dart';
import 'package:chat_demo/ui/user/user_list_binding.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

import '../ui/group/create_group_controller.dart';
import '../ui/group/create_group_screen.dart';
import '../ui/message/chat_binding.dart';
import '../ui/profile/profile_screen.dart';
import '../ui/user/users_list_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String chatList = '/chat-list';
  static const String profileScreen = '/profileScreen';
  static const String loginScreen = '/loginScreen';
  static const String otpScreen = '/otpScreen';
  static const String usersListScreen = '/usersListScreen';
  static const String chatScreen = '/chatScreen';
  static const String createGroupScreen = '/createGroupScreen';

  static const chatList2 = '/chatList';
  static const allUsers = '/all-users';
  static const chatRoom = '/chat-room';
  static const createGroup = '/create-group';

  static List<GetPage> routes = [
    // GetPage(name: intro, page: () => IntroPage(), transition: Transition.rightToLeft),
    GetPage(name: splash, page: () => const SplashPage(), transition: Transition.rightToLeft),
    GetPage(name: chatList, page: () => const ChatListScreen(), binding: ChatListBinding(), transition: Transition.rightToLeft),
    GetPage(name: profileScreen, page: () => const ProfileScreen(), binding: AuthBinding(), transition: Transition.rightToLeft),
    GetPage(name: loginScreen, page: () => LoginScreen(), binding: AuthBinding(), transition: Transition.rightToLeft),
    GetPage(name: otpScreen, page: () => OtpScreen(), binding: AuthBinding(), transition: Transition.rightToLeft),
    GetPage(name: usersListScreen, page: () => const UsersListScreen(), binding: UserListBinding(), transition: Transition.rightToLeft),
    GetPage(name: AppRoutes.chatScreen, page: () => const ChatScreen(), binding: ChatBinding(), transition: Transition.rightToLeft,),
    GetPage(name: createGroupScreen, page: () => const CreateGroupScreen(),
        binding: BindingsBuilder(() {Get.lazyPut<CreateGroupController>(() => CreateGroupController());}), transition: Transition.rightToLeft),

    GetPage(name: chatRoom, page: () => const ChatRoomScreen(), binding: ChatRoomBinding(), transition: Transition.rightToLeft),
    GetPage(name: allUsers, page: () => const AllUsersScreen(), binding: AllUserBinding(), transition: Transition.rightToLeft),
    GetPage(name: chatList2, page: () => const ChatListScreen2(), binding: ChatListBinding2(), transition: Transition.rightToLeft),
    GetPage(name: createGroup, page: () => const CreateGroupPage(), binding: CreateGroupPageBinding(), transition: Transition.rightToLeft),
  ];

}
