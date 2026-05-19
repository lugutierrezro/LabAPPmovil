import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab06/main.dart';

void main() {
  testWidgets('Product catalog empty state test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our initial screen shows the empty state message.
    expect(find.text('No hay productos registrados'), findsOneWidget);
    expect(find.text('Presiona el botón flotante (+) para registrar un nuevo producto y verlo aquí.'), findsOneWidget);

    // Verify that the FloatingActionButton is present.
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
