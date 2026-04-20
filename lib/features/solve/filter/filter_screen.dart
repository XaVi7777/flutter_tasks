import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'filter_bloc.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FilterBloc(),
      child: TaskScaffold(
        title: '3. Поиск по списку',
        readmeAsset: 'assets/tasks/solve/filter.md',
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Название города',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => context
                    .read<FilterBloc>()
                    .add(FilterQueryChanged(value)),
              ),
            ),
            Expanded(
              child: BlocBuilder<FilterBloc, FilterState>(
                builder: (context, state) {
                  if (state.items.isEmpty) {
                    return const Center(
                      child: Text('Ничего не найдено'),
                    );
                  }
                  return ListView.separated(
                    itemCount: state.items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, index) => ListTile(
                      leading: const Icon(Icons.location_city_outlined),
                      title: Text(state.items[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
