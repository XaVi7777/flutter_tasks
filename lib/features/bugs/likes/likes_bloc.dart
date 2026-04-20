import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Post extends Equatable {
  const Post({required this.id, required this.author, required this.text});

  final int id;
  final String author;
  final String text;

  @override
  List<Object?> get props => [id, author, text];
}

const feed = <Post>[
  Post(
    id: 1,
    author: 'Алиса',
    text: 'Наконец-то разобралась с BLoC!',
  ),
  Post(
    id: 2,
    author: 'Борис',
    text: 'Делюсь подборкой материалов по Flutter.',
  ),
  Post(
    id: 3,
    author: 'Вероника',
    text: 'Сегодня релиз приложения — ура!',
  ),
];

sealed class LikesEvent {
  const LikesEvent();
}

class PostLiked extends LikesEvent {
  const PostLiked(this.postId);
  final int postId;
}

class LikesState extends Equatable {
  const LikesState({required this.counts});

  final Map<int, int> counts;

  int likesOf(int postId) => counts[postId] ?? 0;

  @override
  List<Object?> get props => [counts];
}

class LikesBloc extends Bloc<LikesEvent, LikesState> {
  LikesBloc()
      : super(LikesState(counts: {for (final post in feed) post.id: 0})) {
    on<PostLiked>((event, emit) {
      state.counts[event.postId] = (state.counts[event.postId] ?? 0) + 1;
      emit(state);
    });
  }
}
