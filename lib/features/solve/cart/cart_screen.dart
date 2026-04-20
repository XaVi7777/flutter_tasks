import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/task_scaffold.dart';
import 'cart_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartBloc(),
      child: TaskScaffold(
        title: '4. Корзина товаров',
        readmeAsset: 'assets/tasks/solve/cart.md',
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  final bloc = context.read<CartBloc>();
                  return ListView.separated(
                    itemCount: catalog.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, index) {
                      final product = catalog[index];
                      final quantity = state.quantityOf(product.id);
                      return ListTile(
                        title: Text(product.name),
                        subtitle: Text('${product.price.toStringAsFixed(0)} ₽'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: quantity == 0
                                  ? null
                                  : () => bloc.add(
                                        CartItemRemoved(product),
                                      ),
                            ),
                            SizedBox(
                              width: 24,
                              child: Text(
                                '$quantity',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => bloc.add(
                                CartItemAdded(product),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                return Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Товаров: ${state.itemsCount}'),
                            const SizedBox(height: 4),
                            Text(
                              'Итого: ${state.total.toStringAsFixed(0)} ₽',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: state.itemsCount == 0
                            ? null
                            : () => context
                                .read<CartBloc>()
                                .add(const CartCleared()),
                        child: const Text('Очистить'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
