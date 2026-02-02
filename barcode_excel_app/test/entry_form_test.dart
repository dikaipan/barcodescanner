import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('EntryFormScreen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: EntryFormScreen(barcode: '123456', filename: 'test.csv'),
    ));

    // Verify barcode is displayed
    expect(find.text('123456'), findsOneWidget);

    // Verify inputs exist
    expect(find.text('Quantity'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);

    // Verify save button exists
    expect(find.byType(FilledButton), findsOneWidget);
    expect(find.text('SAVE TO EXCEL'), findsOneWidget);
  });
}
