import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';
import 'package:sos_guide/utils/constants.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Test default state (no custom contact)
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(),
        ),
      ),
    );

    // Verify semantics presence
    expect(find.bySemanticsLabel(AppStrings.callEmergency), findsOneWidget);

    // Verify it behaves like a button
    final handle = tester.ensureSemantics();
    expect(tester.getSemantics(find.byType(EmergencyCallButton)), matchesSemantics(
      button: true,
      label: AppStrings.callEmergency,
      hasTapAction: true,
      // Default has no long press action exposed if no custom contact?
      // The code says: onLongPress: customContact != null ? ... : null
      // So hasLongPressAction should be false or true depending on implementation
    ));
    handle.dispose();
  });

  testWidgets('EmergencyCallButton has hint with custom contact', (WidgetTester tester) async {
    const customNumber = '010-1234-5678';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: customNumber),
        ),
      ),
    );

    final handle = tester.ensureSemantics();
    expect(tester.getSemantics(find.byType(EmergencyCallButton)), matchesSemantics(
      button: true,
      label: AppStrings.callEmergency,
      hint: '길게 눌러서 바로 전화 걸기',
      hasTapAction: true,
      hasLongPressAction: true,
    ));
    handle.dispose();
  });
}
