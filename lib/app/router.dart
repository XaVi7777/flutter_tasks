import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/bugs/discount/discount_screen.dart';
import '../features/bugs/favorites/favorites_screen.dart';
import '../features/bugs/likes/likes_screen.dart';
import '../features/bugs/login/login_screen.dart';
import '../features/bugs/timer/timer_screen.dart';
import '../features/home/home_screen.dart';
import '../features/menu/menu_screen.dart';
import '../features/solve/cart/cart_screen.dart';
import '../features/solve/filter/filter_screen.dart';
import '../features/solve/selection/selection_screen.dart';
import '../features/solve/theme/theme_screen.dart';
import '../features/solve/todo/todo_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/solve',
      builder: (context, state) => const MenuScreen(direction: 'solve'),
      routes: [
        GoRoute(
          path: 'todo',
          builder: (context, state) => const TodoScreen(),
        ),
        GoRoute(
          path: 'selection',
          builder: (context, state) => const SelectionScreen(),
        ),
        GoRoute(
          path: 'filter',
          builder: (context, state) => const FilterScreen(),
        ),
        GoRoute(
          path: 'cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: 'theme',
          builder: (context, state) => const ThemeScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/bugs',
      builder: (context, state) => const MenuScreen(direction: 'bugs'),
      routes: [
        GoRoute(
          path: 'timer',
          builder: (context, state) => const TimerScreen(),
        ),
        GoRoute(
          path: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: 'favorites',
          builder: (context, state) => const FavoritesScreen(),
        ),
        GoRoute(
          path: 'likes',
          builder: (context, state) => const LikesScreen(),
        ),
        GoRoute(
          path: 'discount',
          builder: (context, state) => const DiscountScreen(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Ошибка')),
    body: Center(child: Text('Маршрут не найден: ${state.uri}')),
  ),
);
