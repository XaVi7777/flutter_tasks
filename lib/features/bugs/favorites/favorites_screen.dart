import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'favorites_bloc.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoritesBloc(),
      child: Builder(
        builder: (context) => TaskScaffold(
        title: '3. Избранное',
        readmeAsset: 'assets/tasks/bugs/favorites.md',
        body: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Каталог книг',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Expanded(
                    child: BlocBuilder<FavoritesBloc, FavoritesState>(builder: (context, state) {
                    return ListView.separated(
                      itemCount: library.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (_, index) {
                        final book = library[index];
                        final isFavorite = state.favorites.any((b) => b.id == book.id);
                        return ListTile(
                          title: Text(book.title),
                          subtitle: Text(book.author),
                          trailing: IconButton(
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.redAccent : null,
                            ),
                            onPressed: () => context
                                .read<FavoritesBloc>()
                                .add(FavoriteAdded(book)),
                          ),
                        );
                      },
                    );
                    },
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            BlocBuilder<FavoritesBloc, FavoritesState>(
              builder: (context, state) {
                if (state.favorites.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.center,
                    child: const Text('Избранное пусто'),
                  );
                }
                return ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 240),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'Избранное: ${state.favorites.length}',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: state.favorites.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            final book = state.favorites[index];
                            return ListTile(
                              dense: true,
                              leading: const Icon(Icons.favorite,
                                  color: Colors.redAccent),
                              title: Text(book.title),
                              trailing: IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () => context
                                    .read<FavoritesBloc>()
                                    .add(FavoriteRemoved(book)),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        ),
      ),
    );
  }
}
