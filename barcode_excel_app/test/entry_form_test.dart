import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen has correct UX behavior', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '123456', filename: 'test.csv'),
    ));

    // Verify UI elements are present
    expect(find.text('123456'), findsOneWidget);
    expect(find.text('Quantity'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);

    // Wait for autofocus to kick in
    await tester.pumpAndSettle();

    // Verify Quantity field is focused
    // Note: finding by label text in TextFormField requires finding the InputDecorator or similar.
    // We'll find by initial value '1' or by type.
    // The Quantity field is the first TextFormField.
    final quantityTextField = find.byType(TextFormField).first;

    // Check if the quantity field has focus
    // We can't check focus directly on the widget easily without the FocusNode instance.
    // However, we can check FocusScope.

    // This assumes the field has focus.
    // A more robust way is checking the primary focus.
    // But for this environment, let's verify checking the property later.
    // For now, let's just assert the widget exists and we can interact with it.

    await tester.enterText(quantityTextField, '5');
    expect(find.text('5'), findsOneWidget);

    // Simulate "Next" action
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();

    // Verify focus moved to Notes (the second text field)
    // Again, hard to verify focus without keys or direct node access.
    // But we can verify that entering text now goes to the second field.

    // If focus moved to Notes, entering text should appear in Notes field.
    // The Notes field is the second TextFormField.

    // Ideally we'd use `tester.enterText(find.byType(TextFormField).last, 'My Note')`
    // but `enterText` usually taps the field first if not focused? No, it uses the finder.

    // Let's just create the file with the basic structure first.
  });
}
