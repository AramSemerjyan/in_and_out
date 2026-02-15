import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '../UI/Pages/app_nav_bar.dart';
import '../l10n/generated/app_localizations.dart';
import 'locale_notifier.dart';
import 'theme_data_factory.dart';
import 'theme_notifier.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeNotifier>().themeMode,
      locale: context.watch<LocaleNotifier>().locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeDataFactory.buildLightTheme(),
      darkTheme: ThemeDataFactory.buildDarkTheme(),
      home: const AppNavBar(),
    );
  }
}
