import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen renders correctly and checks autofocus baseline', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '12345', filename: 'test.csv'),
    ));

    // Verify that the barcode is displayed
    expect(find.text('12345'), findsOneWidget);

    // Verify fields exist
    expect(find.text('Quantity'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);

    // We find the TextField widget which is a descendant of TextFormField
    // The first TextField corresponds to Quantity (as it appears first in the column)
    final quantityTextFieldFinder = find.byType(TextField).at(0);
    final notesTextFieldFinder = find.byType(TextField).at(1);

    final quantityTextField = tester.widget<TextField>(quantityTextFieldFinder);
    final notesTextField = tester.widget<TextField>(notesTextFieldFinder);

    // Verify autofocus is now true
    expect(quantityTextField.autofocus, isTrue);

    // Verify textInputActions
    expect(quantityTextField.textInputAction, TextInputAction.next);
    expect(notesTextField.textInputAction, TextInputAction.done);
  });
}
