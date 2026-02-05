import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('Quantity field should autofocus and select text on entry', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(
      const MaterialApp(
        home: EntryFormScreen(barcode: '123456', filename: 'test.csv'),
      ),
    );

    // Allow time for autofocus to trigger
    await tester.pumpAndSettle();

    // Find the Quantity text field by its initial value '1'
    final quantityFinder = find.widgetWithText(TextFormField, '1');
    expect(quantityFinder, findsOneWidget);

    // Verify Focus
    // We search for the EditableText descendant which holds the focus node
    final editableTextFinder = find.descendant(
      of: quantityFinder,
      matching: find.byType(EditableText),
    );
    expect(editableTextFinder, findsOneWidget);

    final editableText = tester.widget<EditableText>(editableTextFinder);

    // Expect failure initially: it should NOT be focused yet
    expect(editableText.focusNode.hasFocus, isTrue, reason: 'Quantity field should be focused');

    // Verify Selection
    final controller = editableText.controller;

    // Expect "1" to be selected (base 0, extent 1)
    // Initially this will fail.
    expect(controller.selection.baseOffset, 0, reason: 'Selection start should be 0');
    expect(controller.selection.extentOffset, controller.text.length, reason: 'Selection end should be text length');
  });
}
