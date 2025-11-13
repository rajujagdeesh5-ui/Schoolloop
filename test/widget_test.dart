import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:schoolloop_plus/main.dart';

void main() {
  testWidgets('SchoolLoop+ app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SchoolLoopPlusApp());

    // Verify that the splash screen appears
    expect(find.text('SchoolLoop+'), findsOneWidget);
    expect(find.text('Excellence in Education'), findsOneWidget);
  });
}
