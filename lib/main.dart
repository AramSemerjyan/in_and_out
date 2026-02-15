import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/repo/storage_service.dart';
import 'app/theme_notifier.dart';
import 'DI/di.dart';
import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await getIt<StorageServiceBase>().init();
  final themeNotifier = getIt<ThemeNotifier>();
  await themeNotifier.init();
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => themeNotifier,
      child: const App(),
    ),
  );
}
