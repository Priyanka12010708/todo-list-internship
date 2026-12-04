import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_internship/main.dart';

void main() {
  testWidgets('To-Do List loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('To-Do List'), findsOneWidget);
    expect(find.text('Manage Your Tasks'), findsOneWidget);
    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Remaining: 0'), findsOneWidget);
  });

  testWidgets('User can add and complete a task', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    await tester.enterText(
      find.byType(TextField),
      'Complete internship project',
    );

    await tester.tap(find.byTooltip('Add task'));
    await tester.pump();

    expect(find.text('Complete internship project'), findsOneWidget);

    expect(find.text('Remaining: 1'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(find.text('Remaining: 0'), findsOneWidget);
  });
}
