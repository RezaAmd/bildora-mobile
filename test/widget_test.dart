import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bildora/app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: BildoraApp(),
      ),
    );

    // Verify that sign-in page loads
    expect(find.text('بیلدورا'), findsOneWidget);
    expect(find.text('ورود'), findsOneWidget);
  });
}
