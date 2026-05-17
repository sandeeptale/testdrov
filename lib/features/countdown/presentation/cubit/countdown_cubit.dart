import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The state represents the remaining duration.
class CountdownState {
  final Duration remaining;
  const CountdownState(this.remaining);
}

class CountdownCubit extends Cubit<CountdownState> {
  Timer? _timer;
  final DateTime _targetTime;

  CountdownCubit() : 
    _targetTime = DateTime.now().add(const Duration(hours: 24)),
    super(const CountdownState(Duration(hours: 24))) {
    _startTimer();
  }

  void _startTimer() {
    // Update every 100 milliseconds
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      final now = DateTime.now();
      if (_targetTime.isAfter(now)) {
        emit(CountdownState(_targetTime.difference(now)));
      } else {
        emit(const CountdownState(Duration.zero));
        _timer?.cancel();
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
