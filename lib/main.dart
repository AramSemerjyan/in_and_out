import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/repo/storage_service.dart';
import 'app/locale_notifier.dart';
import 'app/theme_notifier.dart';
import 'DI/di.dart';
import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await getIt<StorageServiceBase>().init();
  final themeNotifier = getIt<ThemeNotifier>();
  final localeNotifier = getIt<LocaleNotifier>();
  await themeNotifier.init();
  await localeNotifier.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => themeNotifier),
        ChangeNotifierProvider(create: (_) => localeNotifier),
      ],
      child: const App(),
    ),
  );
}
