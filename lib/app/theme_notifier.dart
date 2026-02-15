import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/services/repo/app_config_prefs_service.dart';
import 'package:in_and_out_20_min_adventure/utils/app_logger.dart';
import 'package:injectable/injectable.dart';

@injectable
class ThemeNotifier extends ChangeNotifier {
  final AppConfigPrefsService _appConfigPrefsService;
  late ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  ThemeNotifier(this._appConfigPrefsService);

  Future<void> init() async {
    try {
      _themeMode = await _appConfigPrefsService.getSelectedThemeMode();
      notifyListeners();
    } catch (e) {
      AppLogger.error(e, title: 'ThemeNotifier: Error initializing theme mode');
      _themeMode = ThemeMode.system;
      notifyListeners();
    }
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    _storeSelectedThemeMode(mode);
  }

  Future<void> _storeSelectedThemeMode(ThemeMode mode) async {
    try {
      await _appConfigPrefsService.setSelectedThemeMode(mode);
    } catch (error, stackTrace) {
      AppLogger.error(
        error,
        title: 'Theme Persistence',
        stackTrace: stackTrace,
      );
    }
  }
}
