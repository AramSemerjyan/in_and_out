import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/services/repo/app_config_prefs_service.dart';
import 'package:in_and_out_20_min_adventure/utils/app_logger.dart';
import 'package:injectable/injectable.dart';

@injectable
class LocaleNotifier extends ChangeNotifier {
  final AppConfigPrefsService _appConfigPrefsService;
  late Locale _locale;

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;

  LocaleNotifier(this._appConfigPrefsService);

  Future<void> init() async {
    try {
      final languageCode = await _appConfigPrefsService
          .getSelectedLanguageCode();
      _locale = _toSupportedLocale(languageCode);
      notifyListeners();
    } catch (e) {
      AppLogger.error(e, title: 'LocaleNotifier: Error initializing locale');
      _locale = const Locale('en');
      notifyListeners();
    }
  }

  void setLocale(Locale locale) {
    final nextLocale = _toSupportedLocale(locale.languageCode);
    if (_locale == nextLocale) {
      return;
    }
    _locale = nextLocale;
    notifyListeners();
    _storeSelectedLanguageCode(nextLocale.languageCode);
  }

  Future<void> _storeSelectedLanguageCode(String languageCode) async {
    try {
      await _appConfigPrefsService.setSelectedLanguageCode(languageCode);
    } catch (error, stackTrace) {
      AppLogger.error(
        error,
        title: 'Locale Persistence',
        stackTrace: stackTrace,
      );
    }
  }

  Locale _toSupportedLocale(String languageCode) {
    switch (languageCode) {
      case 'ru':
        return const Locale('ru');
      case 'en':
      default:
        return const Locale('en');
    }
  }
}
