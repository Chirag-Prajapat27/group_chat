import 'package:chat_demo/app/initial_binding.dart';
import 'package:chat_demo/routes/app_routes.dart';
import 'package:chat_demo/theme/ThemeController.dart';
import 'package:chat_demo/theme/app_theme.dart';
import 'package:chat_demo/widgets/locale_controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.DART';

import 'core/storage/storage_service.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await initFirebase();
  final storageService = await StorageService.init();
  // await storageService.saveDeviceID();
  Get.put(LocaleController());
  await storageService.saveFirebaseToken();
  Get.put(ThemeController(), permanent: true);
  // NotificationService.initialize(storageService);
  // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // base on common device (e.g., iPhone 12)
      minTextAdapt: true,
      splitScreenMode: true,
        builder: (_, __) => SafeArea(
          top: false,
            child: GetMaterialApp(
                title: 'Chat',
                locale: Get.find<LocaleController>().currentLocale,
                localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
                supportedLocales: const [Locale('en'), Locale('es')],
                debugShowCheckedModeBanner: false,
              // initialBinding: AppInitializationBinding(),
                initialBinding: InitialBinding(),
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: ThemeMode.system,
                initialRoute: AppRoutes.splash,
                getPages: AppRoutes.routes,
            )
        ),
    );
  }
}

Future<void> initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyAX5ou-lbo_DIp4IIuCkddfdU1tFPnM1S4",
          authDomain: "chats-cecf0.firebaseapp.com",
          projectId: "chats-cecf0",
          storageBucket: "chats-cecf0.firebasestorage.app",
          messagingSenderId: "519869936032",
          appId: "1:519869936032:web:da7240ffa4e691446874c5",
          measurementId: "G-H8EX52BGLC"
      )
    );
  } else {
    await Firebase.initializeApp();
  }
}
