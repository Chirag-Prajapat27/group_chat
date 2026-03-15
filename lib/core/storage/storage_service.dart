import 'dart:io';
// import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

enum StorageKey {
  accessToken,
  refreshToken,
  userId,
  userName,
  localeCode,
  hasLoggedIn,
  passkeyEnabled,
  fcmToken,
  darkTheme,
  userData,
  deviceId,
  firebaseTokenKey,
  chatIdNotification,
  isDarkMode,
  fromNotification,
  notificationPayload
}

extension StorageKeyPath on StorageKey {
  String get key => 'sp_$name';
}

class StorageService {
  StorageService._(this._prefs);

  static SharedPreferences? _instance;
  final SharedPreferences _prefs;

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    _instance = prefs;
    return StorageService._(prefs);
  }

  static StorageService of() {
    final cached = _instance;
    if (cached == null) {
      throw StateError('StorageService not initialized. Call StorageService.init() before use.');
    }
    return StorageService._(cached);
  }

  // String
  Future<bool> setString(StorageKey key, String value) => _prefs.setString(key.key, value);

  String? getString(StorageKey key) => _prefs.getString(key.key);

  // Bool
  Future<bool> setBool(StorageKey key, bool value) => _prefs.setBool(key.key, value);

  bool? getBool(StorageKey key) => _prefs.getBool(key.key);

  // Int
  Future<bool> setInt(StorageKey key, int value) => _prefs.setInt(key.key, value);

  int? getInt(StorageKey key) => _prefs.getInt(key.key);

  // Double
  Future<bool> setDouble(StorageKey key, double value) => _prefs.setDouble(key.key, value);

  double? getDouble(StorageKey key) => _prefs.getDouble(key.key);

  // String List
  Future<bool> setStringList(StorageKey key, List<String> value) => _prefs.setStringList(key.key, value);

  List<String>? getStringList(StorageKey key) => _prefs.getStringList(key.key);

  // Remove a single preference
  Future<bool> remove(StorageKey key) => _prefs.remove(key.key);

  // Clear all preferences
  Future<bool> clear() => _prefs.clear();

  // ---------------------------------------
  // Model Store: serialize to JSON string
  // ---------------------------------------

  Future<bool> setModel<T>(StorageKey key, T model, Map<String, dynamic> Function(T) toJson) {
    final encoded = jsonEncode(toJson(model));
    debugPrint('encoded: $encoded');
    return _prefs.setString(key.key, encoded);
  }

  T? getModel<T>(StorageKey key, T Function(Map<String, dynamic>) fromJson) {
    final raw = _prefs.getString(key.key);
    if (raw == null) return null;

    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      debugPrint('map: $map');
      return fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveFirebaseToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // WEB
    if (kIsWeb) {
      String? token = await messaging.getToken();
      debugPrint("Web Firebase Token: $token");
      if (token != null) {
        setString(StorageKey.firebaseTokenKey, token);
      }
      return;
    }

    if (Platform.isIOS) {
      String? apnsToken = await messaging.getAPNSToken();
      var fcmToken = "";

      if (apnsToken != null) {
        debugPrint("APNS Token: $apnsToken");
        fcmToken = await messaging.getToken() ?? "";
        debugPrint("FCM Token: $fcmToken");
        setString(StorageKey.firebaseTokenKey, fcmToken);
      } else {
        debugPrint("APNS Token not available, waiting ...");
        await Future<void>.delayed(const Duration(seconds: 3));

        apnsToken = await messaging.getAPNSToken();
        if (apnsToken != null) {
          debugPrint("APNS Token: $apnsToken");
          fcmToken = await messaging.getToken() ?? "";
          debugPrint("FCM Token: $fcmToken");
          setString(StorageKey.firebaseTokenKey, fcmToken);
        } else {
          debugPrint(
              "APNS Token not available, trying to get FCM token anyway ...");
          try {
            fcmToken = await messaging.getToken() ?? "";
            debugPrint("FCM Token: $fcmToken");
            setString(StorageKey.firebaseTokenKey, fcmToken);
          } catch (err) {
            debugPrint("FCM Token not available ($err)");
          }
        }
      }
    } else {
      messaging.getToken().then((token) {
        if (kDebugMode) {
          debugPrint("Firebase Token: $token");
        }
        setString(StorageKey.firebaseTokenKey, token!);
      });
    }
  }

  /*Future<void> saveDeviceID() async {
    // Check if the device ID is already stored.
    if (getString(StorageKey.deviceId)?.isNotEmpty == true) {
      debugPrint("Device ID already saved: ${getString(StorageKey.deviceId)}");
      return;
    }

    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String? deviceId;

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceId = androidInfo.id; // androidInfo.androidId is deprecated
        if (kDebugMode) {
          debugPrint("Device Id Android: $deviceId");
        }
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceId = iosInfo.identifierForVendor;
        if (kDebugMode) {
          debugPrint("Device Id iOS: $deviceId");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint("Failed to get device ID: $e");
      }
    }

    // Save the device ID if it was successfully retrieved.
    if (deviceId != null && deviceId.isNotEmpty) {
      await setString(StorageKey.deviceId, deviceId);
    }
  }*/

}
