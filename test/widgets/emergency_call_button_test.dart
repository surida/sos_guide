import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(),
        ),
      ),
    );

    // Find the button by semantics
    final buttonFinder = find.bySemanticsLabel('긴급 전화');

    // Verify it exists
    expect(buttonFinder, findsOneWidget);

    // Verify it is a button
    final semantics = tester.getSemantics(buttonFinder);
    expect(semantics.isButton, isTrue);
    expect(semantics.hasTapAction, isTrue);
    // Default has no custom contact, so long press might be null or not exposed as action if null
    // The implementation passes null to onLongPress, so Semantics might not register it.
  });

  testWidgets('EmergencyCallButton has long press hint when custom contact is provided', (WidgetTester tester) async {
    // Build the widget with custom contact
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: '010-1234-5678'),
        ),
      ),
    );

    // Find the button by semantics
    final buttonFinder = find.bySemanticsLabel('긴급 전화');

    // Verify it exists
    expect(buttonFinder, findsOneWidget);

    // Verify hint and actions
    final semantics = tester.getSemantics(buttonFinder);
    expect(semantics.isButton, isTrue);
    expect(semantics.hasTapAction, isTrue);
    expect(semantics.hasLongPressAction, isTrue);
    expect(semantics.hint, '길게 누르면 바로 전화 걸기');
  });
}
