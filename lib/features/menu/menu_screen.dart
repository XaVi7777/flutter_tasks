import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/task_catalog.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.direction});

  final String direction;

  @override
  Widget build(BuildContext context) {
    final isSolve = direction == 'solve';
    final tasks = isSolve ? solveTasks : bugTasks;
    final title = isSolve ? 'Решение задач' : 'Поиск багов';
    final accent = isSolve ? Colors.indigo : Colors.redAccent;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final task = tasks[index];
          return Card(
            elevation: 1,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: accent.withValues(alpha: 0.15),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              title: Text(task.title),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(task.subtitle),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go('/$direction/${task.id}'),
            ),
          );
        },
      ),
    );
  }
}
