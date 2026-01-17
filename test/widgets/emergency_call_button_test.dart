import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';
import 'package:sos_guide/utils/constants.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(),
      ),
    ));

    // Find the semantics
    final handle = tester.ensureSemantics();

    // Check for the button label
    expect(find.bySemanticsLabel(AppStrings.callEmergency), findsOneWidget);

    // Verify it is a button and has no hint by default
    final semanticsNode = tester.getSemantics(find.bySemanticsLabel(AppStrings.callEmergency));
    expect(semanticsNode.isButton, isTrue);
    expect(semanticsNode.hint, isNull);

    handle.dispose();
  });

  testWidgets('EmergencyCallButton has hint when custom contact is provided', (WidgetTester tester) async {
    const customContact = '010-1234-5678';

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(customContact: customContact),
      ),
    ));

    final handle = tester.ensureSemantics();

    // Check for hint
    final semanticsNode = tester.getSemantics(find.bySemanticsLabel(AppStrings.callEmergency));
    expect(semanticsNode.hint, contains(AppStrings.callEmergencyHint));

    handle.dispose();
  });
}
