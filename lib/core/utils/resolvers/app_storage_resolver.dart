import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

// class AppStorageResolver {
//   AppStorageResolver._();
//   static final AppStorageResolver instance = AppStorageResolver._();

//   SharedPreferences? _preferences;

//   Future<void> init() async {
//     _preferences ??= await SharedPreferences.getInstance();
//     debugPrint('🧩 SharedPreferences initialized');
//   }

//   Future<void> setValue(String key, dynamic value) async {
//     final preferences = _preferences ??= await SharedPreferences.getInstance();
//     await preferences.setString(key, value);

//     debugPrint('💾 Saved [$key]: $value');
//   }

//   Future<T?> getValue<T>(String key) async {
//     final preferences = _preferences;
//     if (preferences == null) {
//       debugPrint('⚠️ SharedPreferences not initialized!');
//       return null;
//     }

//     final value = preferences.get(key);
//     if (value is T) {
//       debugPrint('📖 Read [$key]: $value');
//       return value;
//     }
//     return null;
//   }

//   Future<void> clearAll() async {
//     final preferences = _preferences ??= await SharedPreferences.getInstance();
//     await preferences.clear();
//     debugPrint('🔥 Cleared all SharedPreferences data');
//   }
// }

class AppStorageResolver {
  AppStorageResolver._();
  static final AppStorageResolver instance = AppStorageResolver._();

  late SharedPreferences _preferences;
  final FlutterSecureStorage _secure = const FlutterSecureStorage();

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
    debugPrint('🧩 SharedPreferences initialized');
  }

  Future<void> setPreferences(String key, dynamic value) async {
    if (value is String) {
      await _preferences.setString(key, value);
    } else if (value is int) {
      await _preferences.setInt(key, value);
    } else if (value is bool) {
      await _preferences.setBool(key, value);
    } else if (value is double) {
      await _preferences.setDouble(key, value);
    } else if (value is List<String>) {
      await _preferences.setStringList(key, value);
    }
  }

  T? getPref<T>(String key) {
    final value = _preferences.get(key);
    return value is T ? value : null;
  }

  Future<void> clearPreferences() async => _preferences.clear();

  // -------- SecureStorage --------
  Future<void> setSecure(String key, String value) async {
    await _secure.write(key: key, value: value);
  }

  Future<String?> getSecure(String key) async => await _secure.read(key: key);

  Future<void> clearSecure() async => _secure.deleteAll();
}
