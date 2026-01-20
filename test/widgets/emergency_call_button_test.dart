import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/utils/constants.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics with custom contact', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: '010-1234-5678'),
        ),
      ),
    );

    // Enable semantics
    final SemanticsHandle handle = tester.ensureSemantics();

    // Verify that we can find the button by its semantic label
    expect(find.bySemanticsLabel(AppStrings.callEmergency), findsOneWidget);

    // Verify specific semantics
    // We look for the semantics node that has the label.
    // matchesSemantics checks the SemanticsData of the found RenderObject.
    expect(find.bySemanticsLabel(AppStrings.callEmergency), matchesSemantics(
      label: AppStrings.callEmergency,
      hint: AppStrings.emergencyLongPressHint,
      isButton: true,
      hasTapAction: true,
      hasLongPressAction: true,
    ));

    handle.dispose();
  });

  testWidgets('EmergencyCallButton semantics without custom contact', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: null),
        ),
      ),
    );

    final SemanticsHandle handle = tester.ensureSemantics();

    expect(find.bySemanticsLabel(AppStrings.callEmergency), matchesSemantics(
      label: AppStrings.callEmergency,
      isButton: true,
      hasTapAction: true,
      hasLongPressAction: false,
    ));

    handle.dispose();
  });
}
