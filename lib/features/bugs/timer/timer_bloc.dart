import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TimerEvent {
  const TimerEvent();
}

class TimerStarted extends TimerEvent {
  const TimerStarted();
}

class TimerStopped extends TimerEvent {
  const TimerStopped();
}

class TimerReset extends TimerEvent {
  const TimerReset();
}

class _TimerTicked extends TimerEvent {
  const _TimerTicked();
}

class TimerState extends Equatable {
  const TimerState({required this.seconds, required this.isRunning});

  final int seconds;
  final bool isRunning;

  TimerState copyWith({int? seconds, bool? isRunning}) => TimerState(
        seconds: seconds ?? this.seconds,
        isRunning: isRunning ?? this.isRunning,
      );

  @override
  List<Object?> get props => [seconds, isRunning];
}

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc()
      : super(const TimerState(seconds: 10, isRunning: false)) {
    on<TimerStarted>((event, emit) {
      emit(state.copyWith(isRunning: true));
      _ticker = Timer.periodic(
        const Duration(seconds: 1),
        (_) => add(const _TimerTicked()),
      );
    });
    on<TimerStopped>((event, emit) {
      emit(state.copyWith(isRunning: false));
    });
    on<TimerReset>((event, emit) {
      _ticker?.cancel();
      emit(const TimerState(seconds: 10, isRunning: false));
    });
    on<_TimerTicked>((event, emit) {
      if (state.seconds > 0) {
        emit(state.copyWith(seconds: state.seconds - 1));
      } else {
        emit(state.copyWith(isRunning: false));
      }
    });
  }

  Timer? _ticker;

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}
