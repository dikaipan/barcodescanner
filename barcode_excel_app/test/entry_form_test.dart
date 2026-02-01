import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen has correct initial state', (WidgetTester tester) async {
    // Build the EntryFormScreen
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(
        barcode: '123456789',
        filename: 'test.csv',
      ),
    ));

    // Verify Barcode is displayed
    expect(find.text('123456789'), findsOneWidget);

    // Verify Quantity field exists and has default value '1'
    final qtyFinder = find.widgetWithText(TextFormField, '1');
    expect(qtyFinder, findsOneWidget);

    // Verify Notes field exists (empty initially)
    final notesFinder = find.byIcon(Icons.note);
    expect(notesFinder, findsOneWidget);
  });
}
