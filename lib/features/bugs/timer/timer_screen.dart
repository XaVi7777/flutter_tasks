import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'timer_bloc.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(),
      child: TaskScaffold(
        title: '1. Таймер обратного отсчёта',
        readmeAsset: 'assets/tasks/bugs/timer.md',
        body: BlocBuilder<TimerBloc, TimerState>(
          builder: (context, state) {
            final bloc = context.read<TimerBloc>();
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Осталось секунд',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${state.seconds}',
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: () => bloc.add(const TimerStarted()),
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Старт'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () => bloc.add(const TimerStopped()),
                        icon: const Icon(Icons.pause),
                        label: const Text('Стоп'),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: () => bloc.add(const TimerReset()),
                        child: const Text('Сброс'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    state.isRunning ? 'Таймер запущен' : 'Таймер остановлен',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
