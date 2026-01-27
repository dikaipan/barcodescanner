import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:barcode_excel_app/main.dart';

void main() {
  testWidgets('App launches and shows main screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is present.
    expect(find.text('Barcode Scanner'), findsOneWidget);

    // Verify that "Please create or select a file" message is shown initially
    expect(find.text('Please create or select a file to start scanning.'), findsOneWidget);
  });
}
