// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Туда-обратно: Приключение на 20 минут';

  @override
  String get navFavorite => 'Избранное';

  @override
  String get navHome => 'Главная';

  @override
  String get navSettings => 'Настройки';

  @override
  String get homeTitle => 'Главная';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get themeLabel => 'Тема';

  @override
  String get languageLabel => 'Язык';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeSystem => 'Системная';

  @override
  String get languageEnglish => 'Английский';

  @override
  String get languageRussian => 'Русский';

  @override
  String get sortByTooltip => 'Сортировка';

  @override
  String get sortByName => 'Сортировать по имени';

  @override
  String get sortByStatus => 'Сортировать по статусу';

  @override
  String get sortAscending => 'По возрастанию';

  @override
  String get sortDescending => 'По убыванию';

  @override
  String get errorFetchData =>
      'Произошла ошибка при загрузке данных. Попробуйте снова.';

  @override
  String get retry => 'Повторить';

  @override
  String get noDataAvailable => 'Нет данных';

  @override
  String originLabel(Object origin) {
    return 'Происхождение: $origin';
  }

  @override
  String locationLabel(Object location) {
    return 'Локация: $location';
  }

  @override
  String get statusAlive => 'ЖИВ';

  @override
  String get statusDead => 'МЁРТВ';

  @override
  String get statusUnknown => 'НЕИЗВЕСТНО';

  @override
  String get nameUnknown => 'НЕИЗВЕСТНО';
}
