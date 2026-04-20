import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const allCities = [
  'Алматы',
  'Астана',
  'Шымкент',
  'Караганда',
  'Актобе',
  'Тараз',
  'Павлодар',
  'Усть-Каменогорск',
  'Семей',
  'Атырау',
  'Костанай',
  'Кызылорда',
  'Уральск',
  'Петропавловск',
  'Актау',
  'Туркестан',
];

sealed class FilterEvent {
  const FilterEvent();
}

class FilterQueryChanged extends FilterEvent {
  const FilterQueryChanged(this.query);
  final String query;
}

class FilterState extends Equatable {
  const FilterState({required this.query, required this.items});

  final String query;
  final List<String> items;

  @override
  List<Object?> get props => [query, items];
}

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  FilterBloc()
      : super(const FilterState(query: '', items: allCities)) {
    // TODO: реализовать обработчик FilterQueryChanged.
    // Подсказка: приведите запрос и каждую строку к одному регистру,
    // отфильтруйте список по contains и передайте новое состояние в emit.
  }
}
