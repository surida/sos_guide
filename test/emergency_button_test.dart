import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/utils/constants.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(),
      ),
    ));

    // Verify visual presence
    expect(find.byType(EmergencyCallButton), findsOneWidget);
    expect(find.text('119'), findsOneWidget);
    expect(find.byIcon(Icons.phone_in_talk), findsOneWidget);

    // Verify Semantics
    // The Semantics widget should be present and wrap the interaction
    final semanticsFinder = find.byWidgetPredicate((widget) {
      if (widget is Semantics) {
        return widget.properties.button == true &&
               widget.properties.label == AppStrings.callEmergency &&
               widget.properties.onTap != null;
      }
      return false;
    });

    expect(semanticsFinder, findsOneWidget);

    // Verify that inner content is excluded from semantics to avoid redundancy
    expect(find.byType(ExcludeSemantics), findsOneWidget);
  });

  testWidgets('EmergencyCallButton has semantic hint when custom contact is set', (WidgetTester tester) async {
    // Build the widget with a custom contact
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(customContact: '010-1234-5678'),
      ),
    ));

    // Verify Semantics with hint
    final semanticsFinder = find.byWidgetPredicate((widget) {
      if (widget is Semantics) {
        return widget.properties.button == true &&
               widget.properties.label == AppStrings.callEmergency &&
               widget.properties.hint == AppStrings.callEmergencyHint &&
               widget.properties.onTap != null &&
               widget.properties.onLongPress != null;
      }
      return false;
    });

    expect(semanticsFinder, findsOneWidget);
  });
}
