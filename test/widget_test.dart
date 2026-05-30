// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dart5/main.dart';

void main() {
  testWidgets('Home screen shows products and cart badge updates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('ShopHub'), findsOneWidget);
    expect(find.text('Featured products'), findsOneWidget);
    expect(find.text('Search products'), findsOneWidget);
    expect(find.text('Sort by'), findsOneWidget);

    final productCard = find.widgetWithText(Card, 'Aurora Headphones').first;
    await tester.ensureVisible(productCard);
    await tester.pumpAndSettle();

    final addButton = find.descendant(
      of: productCard,
      matching: find.widgetWithText(FilledButton, 'Add to cart'),
    );

    await tester.tap(addButton);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Aurora Headphones'), findsOneWidget);
  });
}
