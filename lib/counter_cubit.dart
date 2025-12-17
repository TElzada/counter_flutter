import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(27);
  Timer? _timer;
  void incrementOnce() {
    emit(state + 1);
  }

  void decrementOnce() {
    emit(state - 1);
  }

  void startIncrementing() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(milliseconds: 500),
          (_) => emit(state + 1),
    );
  }
  void stopIncrementing() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
