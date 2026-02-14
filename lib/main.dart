import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/services/storage/storage_service.dart';

import 'DI/di.dart';
import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await getIt<StorageServiceBase>().init();
  runApp(const App());
}
