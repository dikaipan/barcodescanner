import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen has correct initial focus behavior and keyboard actions', (WidgetTester tester) async {
    // Build the EntryFormScreen wrapped in a MaterialApp
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '12345', filename: 'test.csv'),
    ));

    // Find the Quantity TextFormField by its label
    final quantityFormFieldFinder = find.widgetWithText(TextFormField, 'Quantity');
    expect(quantityFormFieldFinder, findsOneWidget);

    // Find the TextField inside the Quantity TextFormField
    final quantityTextFieldFinder = find.descendant(
      of: quantityFormFieldFinder,
      matching: find.byType(TextField),
    );
    expect(quantityTextFieldFinder, findsOneWidget);

    // Get the Quantity TextField widget
    final TextField quantityTextField = tester.widget(quantityTextFieldFinder);

    // Assert autofocus is TRUE
    expect(quantityTextField.autofocus, isTrue);

    // Assert textInputAction is Next
    expect(quantityTextField.textInputAction, TextInputAction.next);


    // Find the Notes TextFormField by its label
    final notesFormFieldFinder = find.widgetWithText(TextFormField, 'Notes');
    expect(notesFormFieldFinder, findsOneWidget);

    // Find the TextField inside the Notes TextFormField
    final notesTextFieldFinder = find.descendant(
      of: notesFormFieldFinder,
      matching: find.byType(TextField),
    );
    expect(notesTextFieldFinder, findsOneWidget);

    // Get the Notes TextField widget
    final TextField notesTextField = tester.widget(notesTextFieldFinder);

    // Assert textInputAction is Done
    expect(notesTextField.textInputAction, TextInputAction.done);
  });
}
