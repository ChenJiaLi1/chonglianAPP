import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cl/main.dart';

void main() {
  testWidgets('PetLink app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PetLinkApp());

    expect(find.text('PetLink'), findsOneWidget);
  });
}
