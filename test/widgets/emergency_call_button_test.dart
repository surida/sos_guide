import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';
import 'package:sos_guide/utils/constants.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(),
        ),
      ),
    );

    // Verify the button has the correct semantic label
    expect(find.bySemanticsLabel(AppStrings.callEmergency), findsOneWidget);

    // Verify it is identified as a button
    final handle = tester.ensureSemantics();
    final finder = find.bySemanticsLabel(AppStrings.callEmergency);
    final semantics = tester.getSemantics(finder);

    expect(semantics.isButton, isTrue);
    expect(semantics.hasTapAction, isTrue);

    handle.dispose();
  });

  testWidgets('EmergencyCallButton exposes long press hint when custom contact provided', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(customContact: '123456789'),
        ),
      ),
    );

    final handle = tester.ensureSemantics();
    final finder = find.bySemanticsLabel(AppStrings.callEmergency);
    final semantics = tester.getSemantics(finder);

    expect(semantics.hint, contains(AppStrings.callEmergencyHint));
    expect(semantics.hasLongPressAction, isTrue);

    handle.dispose();
  });
}
