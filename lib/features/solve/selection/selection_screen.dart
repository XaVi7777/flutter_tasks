import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'selection_bloc.dart';

const _fruits = [
  'Яблоко',
  'Банан',
  'Груша',
  'Апельсин',
  'Виноград',
  'Киви',
  'Ананас',
  'Манго',
];

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SelectionBloc(),
      child: TaskScaffold(
        title: '2. Выбор элементов',
        readmeAsset: 'assets/tasks/solve/selection.md',
        body: Column(
          children: [
            BlocBuilder<SelectionBloc, SelectionState>(
              builder: (context, state) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Выбрано: ${state.count}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      if (state.count > 0)
                        TextButton(
                          onPressed: () => context
                              .read<SelectionBloc>()
                              .add(const SelectionCleared()),
                          child: const Text('Сбросить'),
                        ),
                    ],
                  ),
                );
              },
            ),
            Expanded(
              child: BlocBuilder<SelectionBloc, SelectionState>(
                builder: (context, state) {
                  return ListView.builder(
                    itemCount: _fruits.length,
                    itemBuilder: (context, index) {
                      final isSelected = state.selectedIds.contains(index);
                      return CheckboxListTile(
                        value: isSelected,
                        title: Text(_fruits[index]),
                        onChanged: (_) => context
                            .read<SelectionBloc>()
                            .add(SelectionToggled(index)),
                      );
                    },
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
