import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'app_logger_terminal_width_stub.dart'
    if (dart.library.io) 'app_logger_terminal_width_io.dart';

enum _LogType { debug, success, warning, error }

extension _LogTypeExt on _LogType {
  String get title {
    switch (this) {
      case _LogType.debug:
        return 'debug';
      case _LogType.success:
        return 'success';
      case _LogType.warning:
        return 'warning';
      case _LogType.error:
        return 'error';
    }
  }

  String get symbol {
    switch (this) {
      case _LogType.debug:
        return '👨‍💻';
      case _LogType.success:
        return '✅';
      case _LogType.warning:
        return '⚠️';
      case _LogType.error:
        return '❌';
    }
  }
}

class AppLogger {
  static void debug(Object? object, {String? title}) =>
      _print(object, _LogType.debug, title);

  static void success(Object? object, {String? title}) =>
      _print(object, _LogType.success, title);

  static void warning(Object? object, {String? title}) =>
      _print(object, _LogType.warning, title);

  static void error(
    Object? object, {
    String? title,
    StackTrace? stackTrace,
    Map<String, Object?>? parameters,
  }) {
    _print(object, _LogType.error, title ?? 'ERROR');
  }

  static void _print(
    Object? object,
    _LogType type,
    String? title,
  ) {
    if (kDebugMode) {
      String separator = '=================';

      if (title != null) {
        separator = '$separator $title $separator';
      }

      log('''
    \n
      $separator
      ${type.symbol}:${type.title.toUpperCase()}: $object
      $separator
      ''');
    }
  }
}
