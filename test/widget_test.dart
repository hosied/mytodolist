import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mytodolist/main.dart';

// Walks through the video's flow: add → mark done → delete with Undo → edit,
// plus the empty-title check and the theme switch.
void main() {
  testWidgets('add, mark done, delete with undo, edit, switch theme',
      (tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('No tasks yet. Tap + to add one.'), findsOneWidget);

    // Add: open screen 2 and try saving without a title first.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Add Task'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Please type a title first.'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Buy milk');
    await tester.enterText(
        find.widgetWithText(TextField, 'Description'), '2 litres');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('2 litres'), findsOneWidget); // the preview in the list

    // Mark done.
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    // Delete, then Undo: the task comes back, still ticked.
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsNothing);
    expect(find.text('Deleted "Buy milk"'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    // Edit: tap the row, change the title, save. It stays ticked.
    await tester.tap(find.text('Buy milk'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Task'), findsOneWidget);
    await tester.enterText(
        find.widgetWithText(TextField, 'Title'), 'Buy oat milk');
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();
    expect(find.text('Buy oat milk'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    // Theme: the moon button switches to dark mode, then shows a sun.
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
  });
}
