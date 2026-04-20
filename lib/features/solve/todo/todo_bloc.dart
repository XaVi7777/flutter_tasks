import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Todo extends Equatable {
  const Todo({required this.id, required this.text, required this.done});

  final int id;
  final String text;
  final bool done;

  Todo copyWith({int? id, String? text, bool? done}) => Todo(
        id: id ?? this.id,
        text: text ?? this.text,
        done: done ?? this.done,
      );

  @override
  List<Object?> get props => [id, text, done];
}

sealed class TodoEvent {
  const TodoEvent();
}

class TodoAdded extends TodoEvent {
  const TodoAdded(this.text);
  final String text;
}

class TodoToggled extends TodoEvent {
  const TodoToggled(this.id);
  final int id;
}

class TodoRemoved extends TodoEvent {
  const TodoRemoved(this.id);
  final int id;
}

class TodoState extends Equatable {
  const TodoState({required this.items});

  final List<Todo> items;

  int get activeCount => items.where((t) => !t.done).length;

  @override
  List<Object?> get props => [items];
}

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoState(items: [])) {
    // TODO: реализовать обработчики событий TodoAdded, TodoToggled, TodoRemoved.
    // Подсказка: для новых id можно использовать DateTime.now().millisecondsSinceEpoch
    // или счётчик, увеличивающийся при каждом добавлении.
  }
}
