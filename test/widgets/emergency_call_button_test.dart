import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/utils/constants.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(),
      ),
    ));

    // Verify that the widget exists
    expect(find.byType(EmergencyCallButton), findsOneWidget);

    // Find the Semantics widget
    final semanticsHandle = tester.ensureSemantics();

    // Find the widget that corresponds to the semantics we added
    final finder = find.byWidgetPredicate((widget) {
      if (widget is Semantics) {
        return widget.label == AppStrings.callEmergency &&
               widget.button == true &&
               widget.excludeSemantics == true;
      }
      return false;
    });

    expect(finder, findsOneWidget);

    // Verify hint text
    final semanticsWidget = tester.widget<Semantics>(finder);
    expect(semanticsWidget.hint, contains(AppStrings.callEmergencyHintTap));

    semanticsHandle.dispose();
  });

  testWidgets('EmergencyCallButton has correct semantics with custom contact', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(customContact: '01012345678'),
      ),
    ));

    // Find the widget that corresponds to the semantics we added
    final finder = find.byWidgetPredicate((widget) {
      if (widget is Semantics) {
        return widget.label == AppStrings.callEmergency &&
               widget.button == true;
      }
      return false;
    });

    expect(finder, findsOneWidget);

    // Verify hint text for custom contact
    final semanticsWidget = tester.widget<Semantics>(finder);
    expect(semanticsWidget.hint, contains(AppStrings.callEmergencyHintLongPress));
  });
}
