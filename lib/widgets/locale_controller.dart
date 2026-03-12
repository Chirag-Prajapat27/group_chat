import 'dart:ui';

import 'package:get/get.DART';

class LocaleController extends GetxController {
  Rx<Locale> locale = const Locale('en').obs;

  Locale get currentLocale => locale.value;

  void changeLocale(String langCode) {
    final newLocale = Locale(langCode);
    locale.value = newLocale;
    Get.updateLocale(newLocale);
  }

  void toggleLocale() {
    if (locale.value.languageCode == 'en') {
      changeLocale('es');
    } else {
      changeLocale('en');
    }
  }
}
