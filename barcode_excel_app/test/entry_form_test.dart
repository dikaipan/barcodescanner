import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen has optimized data entry UX', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '123456', filename: 'test.csv'),
    ));

    // Find all TextField widgets (TextFormField builds a TextField)
    final textFields = find.byType(TextField);
    expect(textFields, findsNWidgets(2));

    // Identify Quantity field
    TextField? quantityTextField;
    TextField? notesTextField;

    // Iterate to find by label
    final iterable = tester.widgetList<TextField>(textFields);
    for (var widget in iterable) {
      if (widget.decoration?.labelText == 'Quantity') {
        quantityTextField = widget;
      } else if (widget.decoration?.labelText == 'Notes') {
        notesTextField = widget;
      }
    }

    expect(quantityTextField, isNotNull, reason: 'Could not find Quantity field');
    expect(notesTextField, isNotNull, reason: 'Could not find Notes field');

    // Check autofocus on Quantity
    expect(quantityTextField!.autofocus, isTrue, reason: 'Quantity field should autofocus');

    // Check textInputAction on Quantity
    expect(quantityTextField.textInputAction, TextInputAction.next, reason: 'Quantity action should be Next');

    // Check textInputAction on Notes
    expect(notesTextField!.textInputAction, TextInputAction.done, reason: 'Notes action should be Done');
  });
}
