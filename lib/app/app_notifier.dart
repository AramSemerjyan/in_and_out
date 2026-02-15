import 'package:flutter/material.dart';

import 'app_state.dart';
import 'loading_state.dart';

class AppNotifier<T> extends ChangeNotifier {
  AppState<T> state = AppState.idle();

  void loadingState() {
    state = state.copy(loadingState: LoadingState.loading);
    notifyListeners();
  }

  void successState(T? data) {
    state = state.copy(loadingState: LoadingState.succeed, data: data);
    notifyListeners();
  }

  void errorState(String? error) {
    state = state.copy(loadingState: LoadingState.error);
    notifyListeners();
  }

  void resetState() {
    state = AppState.idle();
    notifyListeners();
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
  }
}
