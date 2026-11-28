import 'package:calmly/UI/widgets/quick_task_details.dart';
import 'package:calmly/data/database/db.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:calmly/data/repositories/project_repository.dart';
import 'package:calmly/data/repositories/task_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  final Db db = Db.dbInstance;

  Future<void> pumpQuickTaskDetails(WidgetTester tester, Task task) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => ProjectProvider(repo: ProjectRepository(db: db)),
          ),
          ChangeNotifierProvider(
            create: (_) => TaskProvider(repo: TaskRepository(db: db)),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(body: QuickTaskDetails(task: task)),
        ),
      ),
    );
  }

  Task buildTask() => Task(
    id: 1,
    title: 'Test task',
    projectId: 1,
    priority: 1,
    dueDate: DateTime(2026, 11, 25, 9).millisecondsSinceEpoch,
    time: 9 * 60,
    duration: 15,
    isCompleted: false,
  );

  testWidgets('changing the date updates the quick task details label', (
    tester,
  ) async {
    await pumpQuickTaskDetails(tester, buildTask());

    expect(find.text('Nov 25, 9:00 AM'), findsOneWidget);

    await tester.tap(find.text('Nov 25, 9:00 AM'));
    await tester.pumpAndSettle();

    tester
        .widget<CalendarDatePicker>(find.byType(CalendarDatePicker))
        .onDateChanged(DateTime(2026, 12, 1));

    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Set Date and Time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set Date and Time'));
    await tester.pumpAndSettle();

    expect(find.text('Dec 1, 9:00 AM'), findsOneWidget);
  });

  testWidgets('changing the time updates the quick task details label', (
    tester,
  ) async {
    await pumpQuickTaskDetails(tester, buildTask());

    await tester.tap(find.text('Nov 25, 9:00 AM'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('09:00 AM'));
    await tester.pumpAndSettle();

    tester
        .widget<CupertinoDatePicker>(find.byType(CupertinoDatePicker))
        .onDateTimeChanged(DateTime(2026, 11, 25, 14, 45));

    await tester.pumpAndSettle();
    expect(find.text('02:45 PM'), findsOneWidget);

    await tester.ensureVisible(find.text('Set Date and Time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set Date and Time'));
    await tester.pumpAndSettle();

    expect(find.text('Nov 25, 2:45 PM'), findsOneWidget);
  });
}
