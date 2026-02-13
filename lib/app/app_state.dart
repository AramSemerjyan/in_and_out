import 'package:in_and_out_20_min_adventure/app/loading_state.dart';

class AppState<T> {
  final LoadingState loadingState;
  final T? data;

  AppState({
    required this.loadingState,
    this.data,
  });

  factory AppState.idle() {
    return AppState(
      loadingState: LoadingState.idle,
    );
  }

  AppState<T> copy({
    LoadingState? loadingState,
    T? data,
  }) {
    return AppState(
      loadingState: loadingState ?? this.loadingState,
      data: data ?? this.data,
    );
  }
}