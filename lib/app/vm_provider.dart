import 'package:flutter/material.dart';

import '../DI/di.dart';

typedef Provider<T extends ChangeNotifier> = VMProvider<T>;

class VMProvider<T extends ChangeNotifier> extends StatefulWidget {
  const VMProvider({super.key, required this.child, this.param1, this.param2});

  final Widget child;
  final dynamic param1;
  final dynamic param2;

  @override
  State<VMProvider<T>> createState() => _VMProviderState<T>();
}

class _VMProviderState<T extends ChangeNotifier> extends State<VMProvider<T>> {
  late final T _vm;

  @override
  void initState() {
    super.initState();
    _vm = getIt.get<T>(param1: widget.param1, param2: widget.param2);
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _VMInherited<T>(notifier: _vm, child: widget.child);
  }
}

extension BuildContextVmExt on BuildContext {
  T vm<T extends ChangeNotifier>({bool listen = true}) {
    final inherited = listen
        ? dependOnInheritedWidgetOfExactType<_VMInherited<T>>()
        : getElementForInheritedWidgetOfExactType<_VMInherited<T>>()?.widget
              as _VMInherited<T>?;

    final notifier = inherited?.notifier;
    if (notifier != null) {
      return notifier;
    }

    throw FlutterError('VMProvider<$T> was not found in widget tree.');
  }

  T readVm<T extends ChangeNotifier>() => vm<T>(listen: false);
}

class _VMInherited<T extends ChangeNotifier> extends InheritedNotifier<T> {
  const _VMInherited({required super.notifier, required super.child});
}
