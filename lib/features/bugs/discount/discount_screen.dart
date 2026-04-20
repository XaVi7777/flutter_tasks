import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'discount_bloc.dart';

class DiscountScreen extends StatelessWidget {
  const DiscountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DiscountBloc(),
      child: TaskScaffold(
        title: '5. Калькулятор скидки',
        readmeAsset: 'assets/tasks/bugs/discount.md',
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Цена, ₽',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => context
                    .read<DiscountBloc>()
                    .add(DiscountPriceChanged(value)),
              ),
              const SizedBox(height: 16),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Скидка, %',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => context
                    .read<DiscountBloc>()
                    .add(DiscountPercentChanged(value)),
              ),
              const SizedBox(height: 32),
              BlocBuilder<DiscountBloc, DiscountState>(
                builder: (context, state) {
                  return Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Цена без скидки: ${state.price.toStringAsFixed(2)} ₽',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Скидка: ${state.percent.toStringAsFixed(0)} %',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Итого: ${state.finalPrice.toStringAsFixed(2)} ₽',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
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
