import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen initial state test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '12345', filename: 'test.csv'),
    ));

    // Verify that the barcode is displayed.
    expect(find.text('12345'), findsOneWidget);

    // Verify that the quantity field exists and has initial value '1'.
    expect(find.text('1'), findsOneWidget);

    // Verify that the notes field exists.
    expect(find.widgetWithIcon(TextFormField, Icons.note), findsOneWidget);
  });
}
