import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mytodolist/main.dart';

// Walks through the whole app: empty save, add, tick, view details, delete.
void main() {
  testWidgets('add a task, view its details, tick and delete it',
      (tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('No tasks yet. Tap + to add one.'), findsOneWidget);

    // Open screen 2 and try saving without a title.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Please type a title first.'), findsOneWidget);

    // Type a title and description, then save.
    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Buy milk');
    await tester.enterText(
        find.widgetWithText(TextField, 'Description (optional)'), '2 litres');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('2 litres'), findsOneWidget); // the preview in the list

    // Tick it.
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // Tap the row: the details screen shows title, status and description.
    await tester.tap(find.text('Buy milk'));
    await tester.pumpAndSettle();
    expect(find.text('Task Details'), findsOneWidget);
    expect(find.text('Status: done'), findsOneWidget);
    expect(find.text('2 litres'), findsOneWidget);

    // Go back and delete it.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();
    expect(find.text('Buy milk'), findsNothing);
  });
}
