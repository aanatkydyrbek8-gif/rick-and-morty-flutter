import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/app/app.dart';
import 'package:my_app/state/app_controller.dart';
import 'package:my_app/widgets/tasks/empty_state.dart';

void main() {
  test('AppController starts empty', () {
    final app = AppController();
    expect(app.tasks.totalForSelectedDay, 0);
    expect(app.tasks.filteredTasks, isEmpty);
    expect(app.pinkCoins, 0);
  });

  testWidgets('Planner launches with 5-tab shell', (tester) async {
    final controller = AppController();
    await tester.pumpWidget(PlannerApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Today\'s Little Plans'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Focus'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.byType(TaskEmptyState), findsOneWidget);
  });
}
