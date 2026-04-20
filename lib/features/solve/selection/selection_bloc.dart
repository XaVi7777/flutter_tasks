import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class SelectionEvent {
  const SelectionEvent();
}

class SelectionToggled extends SelectionEvent {
  const SelectionToggled(this.id);
  final int id;
}

class SelectionCleared extends SelectionEvent {
  const SelectionCleared();
}

class SelectionState extends Equatable {
  const SelectionState({required this.selectedIds});

  final Set<int> selectedIds;

  int get count => selectedIds.length;

  SelectionState copyWith({Set<int>? selectedIds}) =>
      SelectionState(selectedIds: selectedIds ?? this.selectedIds);

  @override
  List<Object?> get props => [selectedIds];
}

class SelectionBloc extends Bloc<SelectionEvent, SelectionState> {
  SelectionBloc() : super(const SelectionState(selectedIds: {})) {
    // TODO: реализовать обработчики SelectionToggled и SelectionCleared.
    // Подсказка: не меняйте Set на месте — собирайте новый через Set<int>.from(...).
  }
}
