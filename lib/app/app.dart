import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../UI/Pages/app_nav_bar.dart';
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
      title: 'In And Out: 20 Min Adventure',
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeNotifier>().themeMode,
      theme: ThemeDataFactory.buildLightTheme(),
      darkTheme: ThemeDataFactory.buildDarkTheme(),
      home: const AppNavBar(),
    );
  }
}
