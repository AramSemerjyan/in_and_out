import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/UI/Pages/app_nav_bar.dart';

import 'package:provider/provider.dart';
import 'theme_notifier.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return MaterialApp(
      title: 'In And Out: 20 Min Adventure',
      debugShowCheckedModeBanner: false,
      themeMode: themeNotifier.themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      home: AppNavBar(),
    );
  }
}
