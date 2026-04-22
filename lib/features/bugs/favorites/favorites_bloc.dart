import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Book extends Equatable {
  const Book({required this.id, required this.title, required this.author});

  final int id;
  final String title;
  final String author;

  @override
  List<Object?> get props => [id, title, author];
}

const library = <Book>[
  Book(id: 1, title: 'Мастер и Маргарита', author: 'М. Булгаков'),
  Book(id: 2, title: 'Преступление и наказание', author: 'Ф. Достоевский'),
  Book(id: 3, title: 'Война и мир', author: 'Л. Толстой'),
  Book(id: 4, title: 'Отцы и дети', author: 'И. Тургенев'),
  Book(id: 5, title: 'Евгений Онегин', author: 'А. Пушкин'),
];

sealed class FavoritesEvent {
  const FavoritesEvent();
}

class FavoriteAdded extends FavoritesEvent {
  const FavoriteAdded(this.book);
  final Book book;
}

class FavoriteRemoved extends FavoritesEvent {
  const FavoriteRemoved(this.book);
  final Book book;
}

class FavoritesState extends Equatable {
  const FavoritesState({required this.favorites});

  final List<Book> favorites;

  @override
  List<Object?> get props => [favorites];
}

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc() : super(const FavoritesState(favorites: [])) {
    on<FavoriteAdded>((event, emit) {
      final alreadyAdded = state.favorites.any((b) => b.id == event.book.id);
      if (alreadyAdded) return;
      final next = List<Book>.from(state.favorites)..add(event.book);
      emit(FavoritesState(favorites: next));
    });
    on<FavoriteRemoved>((event, emit) {
      final next = List<Book>.from(state.favorites)
        ..removeWhere((book) => book.id == event.book.id);
      emit(FavoritesState(favorites: next));
    });
  }
}
