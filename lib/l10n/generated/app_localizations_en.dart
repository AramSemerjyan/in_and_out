// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'In And Out: 20 Min Adventure';

  @override
  String get navFavorite => 'Favorite';

  @override
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeTitle => 'Home';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeLabel => 'Theme';

  @override
  String get languageLabel => 'Language';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Russian';

  @override
  String get sortByTooltip => 'Sort by';

  @override
  String get sortByName => 'Sort by name';

  @override
  String get sortByStatus => 'Sort by status';

  @override
  String get sortAscending => 'Ascending';

  @override
  String get sortDescending => 'Descending';

  @override
  String get errorFetchData =>
      'An error occurred while fetching data. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get noDataAvailable => 'No data available';

  @override
  String originLabel(Object origin) {
    return 'Origin: $origin';
  }

  @override
  String locationLabel(Object location) {
    return 'Location: $location';
  }

  @override
  String get statusAlive => 'ALIVE';

  @override
  String get statusDead => 'DEAD';

  @override
  String get statusUnknown => 'UNKNOWN';

  @override
  String get nameUnknown => 'UNKNOWN';
}
