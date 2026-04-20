import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'theme_bloc.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeBloc(),
      child: BlocBuilder<ThemeBloc, ThemeMode>(
        builder: (context, mode) {
          final isDark = mode == ThemeMode.dark;
          final data = isDark
              ? ThemeData.dark(useMaterial3: true)
              : ThemeData.light(useMaterial3: true);
          return Theme(
            data: data,
            child: TaskScaffold(
              title: '5. Переключатель темы',
              readmeAsset: 'assets/tasks/solve/theme.md',
              body: Container(
                color: data.colorScheme.surface,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      color: data.colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              isDark ? Icons.dark_mode : Icons.light_mode,
                              size: 32,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isDark ? 'Тёмная тема' : 'Светлая тема',
                                    style: data.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Состояние хранится в ThemeBloc',
                                    style: data.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: isDark,
                              onChanged: (_) => context
                                  .read<ThemeBloc>()
                                  .add(const ThemeToggled()),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Пример текста',
                      style: data.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                      'Praesent et nibh vitae arcu imperdiet ultricies.',
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => context
                          .read<ThemeBloc>()
                          .add(const ThemeToggled()),
                      child: const Text('Переключить тему'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
