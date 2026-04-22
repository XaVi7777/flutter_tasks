import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class LoginEvent {
  const LoginEvent();
}

class LoginEmailChanged extends LoginEvent {
  const LoginEmailChanged(this.value);
  final String value;
}

class LoginPasswordChanged extends LoginEvent {
  const LoginPasswordChanged(this.value);
  final String value;
}

class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}

class LoginState extends Equatable {
  const LoginState({
    required this.email,
    required this.password,
    required this.submitted,
  });

  final String email;
  final String password;
  final bool submitted;

  bool get isValid => email.isNotEmpty && password.isNotEmpty;

  LoginState copyWith({
    String? email,
    String? password,
    bool? submitted,
  }) =>
      LoginState(
        email: email ?? this.email,
        password: password ?? this.password,
        submitted: submitted ?? this.submitted,
      );

  @override
  List<Object?> get props => [email, password, submitted];
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc()
      : super(const LoginState(email: '', password: '', submitted: false)) {
    on<LoginEmailChanged>((event, emit) {
      emit(state.copyWith(email: event.value, submitted: false));
    });
    on<LoginPasswordChanged>((event, emit) {
      emit(state.copyWith(password: event.value, submitted: false));
    });
    on<LoginSubmitted>((event, emit) {
      emit(state.copyWith(submitted: true));
    });
  }
}
// можно добавить валидацию email'а (и пароля) + отрисовка ошибок 