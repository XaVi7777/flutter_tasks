import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Product extends Equatable {
  const Product({required this.id, required this.name, required this.price});

  final int id;
  final String name;
  final double price;

  @override
  List<Object?> get props => [id, name, price];
}

const catalog = <Product>[
  Product(id: 1, name: 'Кофе', price: 150),
  Product(id: 2, name: 'Чай', price: 90),
  Product(id: 3, name: 'Круассан', price: 180),
  Product(id: 4, name: 'Сэндвич', price: 240),
  Product(id: 5, name: 'Сок', price: 120),
];

class CartItem extends Equatable {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get total => product.price * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
      );

  @override
  List<Object?> get props => [product, quantity];
}

sealed class CartEvent {
  const CartEvent();
}

class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product);
  final Product product;
}

class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.product);
  final Product product;
}

class CartCleared extends CartEvent {
  const CartCleared();
}

class CartState extends Equatable {
  const CartState({required this.items});

  final List<CartItem> items;

  int quantityOf(int productId) {
    for (final item in items) {
      if (item.product.id == productId) return item.quantity;
    }
    return 0;
  }

  double get total => items.fold(0, (sum, item) => sum + item.total);

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  CartState copyWith({List<CartItem>? items}) =>
      CartState(items: items ?? this.items);

  @override
  List<Object?> get props => [items];
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState(items: [])) {

  }
}
