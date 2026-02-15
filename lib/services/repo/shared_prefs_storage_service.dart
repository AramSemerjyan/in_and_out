import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/app_logger.dart';

abstract class SharedPrefsStorageBase {
  Future<String?> getString(String key);
  Future<void> setString(String key, String value);
}

@Singleton(as: SharedPrefsStorageBase)
class SharedPrefsStorage implements SharedPrefsStorageBase {


  @override
  Future<String?> getString(String key) async {
    try {
          final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
    } catch (e) {
      AppLogger.error(e, title: 'SharedPrefsStorage: getString');
      rethrow;
    }
  }

  @override
  Future<void> setString(String key, String value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    } catch (e) {
      AppLogger.error(e, title: 'SharedPrefsStorage: setString');
      rethrow;
    }
  }
}
