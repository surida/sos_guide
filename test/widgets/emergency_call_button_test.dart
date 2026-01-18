import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';
import 'package:sos_guide/utils/constants.dart';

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

    // Verify visual presence of child elements
    expect(find.text('SOS'), findsOneWidget);
    expect(find.byIcon(Icons.phone_in_talk), findsOneWidget);

    // Verify Semantics
    // We expect the button to have a specific label and be identified as a button
    // The label comes from AppStrings.callEmergency ('SOS 호출')

    // Note: Initially this test might fail if Semantics are missing.
    // We are looking for a semantic node that has the label and is a button.

    final Finder buttonFinder = find.bySemanticsLabel(AppStrings.callEmergency);
    expect(buttonFinder, findsOneWidget);

    final SemanticsNode node = tester.getSemantics(buttonFinder);

    // Check properties
    expect(node.isButton, isTrue);
    expect(node.hasTapAction, isTrue);
    // Default implementation does not have custom contact, so no long press
    expect(node.hasLongPressAction, isFalse);
  });

  testWidgets('EmergencyCallButton with custom contact has long press semantics', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: '010-1234-5678'),
        ),
      ),
    );

    final Finder buttonFinder = find.bySemanticsLabel(AppStrings.callEmergency);
    expect(buttonFinder, findsOneWidget);

    final SemanticsNode node = tester.getSemantics(buttonFinder);

    expect(node.isButton, isTrue);
    expect(node.hasTapAction, isTrue);
    // Custom contact enables long press
    expect(node.hasLongPressAction, isTrue);
  });
}
