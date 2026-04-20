import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_tasks/app/app.dart';

void main() {
  testWidgets('Главный экран показывает выбор направления', (tester) async {
    await tester.pumpWidget(const FlutterTasksApp());
    await tester.pumpAndSettle();

    expect(find.text('Решение задач'), findsOneWidget);
    expect(find.text('Поиск багов'), findsOneWidget);
  });
}
