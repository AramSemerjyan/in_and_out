import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import 'shared_pref_keys.dart';
import 'shared_prefs_storage_service.dart';
import '../../utils/app_logger.dart';

abstract class AppConfigPrefsService {
  Future<void> setSelectedThemeMode(ThemeMode mode);
  Future<ThemeMode> getSelectedThemeMode();
  Future<void> setSelectedLanguageCode(String languageCode);
  Future<String> getSelectedLanguageCode();
}

@Injectable(as: AppConfigPrefsService)
class AppConfigPrefsServiceImpl implements AppConfigPrefsService {
  final SharedPrefsStorageBase _sharedPrefsStorageBase;

  AppConfigPrefsServiceImpl(this._sharedPrefsStorageBase);

  @override
  Future<ThemeMode> getSelectedThemeMode() async {
    try {
      final themeModeString = await _sharedPrefsStorageBase.getString(
        SharedPrefKeys.themeModePreferenceKey,
      );
      return _parseThemeMode(themeModeString);
    } catch (e) {
      AppLogger.error(e, title: 'AppConfigPrefsService: getSelectedThemeMode');
      return ThemeMode.system;
    }
  }

  @override
  Future<void> setSelectedThemeMode(ThemeMode mode) {
    try {
      return _sharedPrefsStorageBase.setString(
        SharedPrefKeys.themeModePreferenceKey,
        mode.name,
      );
    } catch (e) {
      AppLogger.error(e, title: 'AppConfigPrefsService: setSelectedThemeMode');
      rethrow;
    }
  }

  @override
  Future<void> setSelectedLanguageCode(String languageCode) {
    try {
      return _sharedPrefsStorageBase.setString(
        SharedPrefKeys.languageCodePreferenceKey,
        languageCode,
      );
    } catch (e) {
      AppLogger.error(
        e,
        title: 'AppConfigPrefsService: setSelectedLanguageCode',
      );
      rethrow;
    }
  }

  @override
  Future<String> getSelectedLanguageCode() async {
    try {
      final languageCode = await _sharedPrefsStorageBase.getString(
        SharedPrefKeys.languageCodePreferenceKey,
      );
      if (languageCode == null || languageCode.isEmpty) {
        return 'en';
      }
      return languageCode;
    } catch (e) {
      AppLogger.error(
        e,
        title: 'AppConfigPrefsService: getSelectedLanguageCode',
      );
      return 'en';
    }
  }

  ThemeMode _parseThemeMode(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }
}
