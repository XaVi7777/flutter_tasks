class TaskDescriptor {
  const TaskDescriptor({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.readmeAsset,
  });

  final String id;
  final String title;
  final String subtitle;
  final String readmeAsset;
}

const List<TaskDescriptor> solveTasks = [
  TaskDescriptor(
    id: 'todo',
    title: '1. Список дел',
    subtitle: 'Добавление, отметка и удаление задач',
    readmeAsset: 'assets/tasks/solve/todo.md',
  ),
  TaskDescriptor(
    id: 'selection',
    title: '2. Выбор элементов',
    subtitle: 'Список с отметкой выбранных пунктов',
    readmeAsset: 'assets/tasks/solve/selection.md',
  ),
  TaskDescriptor(
    id: 'filter',
    title: '3. Поиск по списку',
    subtitle: 'Фильтрация элементов по введённой строке',
    readmeAsset: 'assets/tasks/solve/filter.md',
  ),
  TaskDescriptor(
    id: 'cart',
    title: '4. Корзина товаров',
    subtitle: 'Добавление, удаление и подсчёт суммы',
    readmeAsset: 'assets/tasks/solve/cart.md',
  ),
  TaskDescriptor(
    id: 'theme',
    title: '5. Переключатель темы',
    subtitle: 'Светлая и тёмная тема на BLoC',
    readmeAsset: 'assets/tasks/solve/theme.md',
  ),
];

const List<TaskDescriptor> bugTasks = [
  TaskDescriptor(
    id: 'timer',
    title: '1. Таймер обратного отсчёта',
    subtitle: 'Запуск и остановка таймера на 10 секунд',
    readmeAsset: 'assets/tasks/bugs/timer.md',
  ),
  TaskDescriptor(
    id: 'login',
    title: '2. Форма логина',
    subtitle: 'Ввод логина и пароля с валидацией',
    readmeAsset: 'assets/tasks/bugs/login.md',
  ),
  TaskDescriptor(
    id: 'favorites',
    title: '3. Избранное',
    subtitle: 'Добавление товаров в избранное',
    readmeAsset: 'assets/tasks/bugs/favorites.md',
  ),
  TaskDescriptor(
    id: 'likes',
    title: '4. Счётчик лайков',
    subtitle: 'Лайк и дизлайк постов',
    readmeAsset: 'assets/tasks/bugs/likes.md',
  ),
  TaskDescriptor(
    id: 'discount',
    title: '5. Калькулятор скидки',
    subtitle: 'Вычисление итоговой цены со скидкой',
    readmeAsset: 'assets/tasks/bugs/discount.md',
  ),
];
