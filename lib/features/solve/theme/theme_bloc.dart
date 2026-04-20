import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class ThemeEvent {
  const ThemeEvent();
}

class ThemeToggled extends ThemeEvent {
  const ThemeToggled();
}

class ThemeBloc extends Bloc<ThemeEvent, ThemeMode> {
  ThemeBloc() : super(ThemeMode.light) {
    // TODO: реализовать обработчик ThemeToggled.
    // Подсказка: по текущему состоянию state (ThemeMode.light или ThemeMode.dark)
    // вычислите противоположный и передайте его в emit.
  }
}
