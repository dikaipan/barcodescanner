import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen initial state check', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '12345', filename: 'test.csv'),
    ));

    // Verify fields exist
    expect(find.text('12345'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Quantity'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Notes'), findsOneWidget);

    // Get the underlying TextField for Quantity
    final textFieldFinder = find.descendant(
      of: find.widgetWithText(TextFormField, 'Quantity'),
      matching: find.byType(TextField),
    );
    final TextField textField = tester.widget(textFieldFinder);

    // Verify autofocus is enabled
    expect(textField.autofocus, isTrue);

    // Verify text input action is Next
    expect(textField.textInputAction, TextInputAction.next);

    // Verify default value and selection
    // Note: The controller attached to the TextField is the one created in State
    expect(textField.controller!.text, '1');
    expect(textField.controller!.selection, const TextSelection(baseOffset: 0, extentOffset: 1));

    // Check Notes field actions
    final notesFieldFinder = find.descendant(
      of: find.widgetWithText(TextFormField, 'Notes'),
      matching: find.byType(TextField),
    );
    final TextField notesField = tester.widget(notesFieldFinder);
    expect(notesField.textInputAction, TextInputAction.done);
  });
}
