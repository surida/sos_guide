import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';
import 'package:sos_guide/utils/constants.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build the widget with a custom contact to test long press semantics
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmergencyCallButton(customContact: '010-1234-5678'),
      ),
    ));

    // Verify initial state (before changes, this might fail or find nothing)
    // We want to ensure we are adding the correct accessibility features.

    // Look for a Semantics widget that corresponds to our button
    // It should have the label 'SOS 호출' which is AppStrings.callEmergency
    final semanticsFinder = find.byWidgetPredicate((widget) {
      if (widget is Semantics) {
        // We check for the label we intend to add
        return widget.properties.label == AppStrings.callEmergency;
      }
      return false;
    });

    // This expectation is likely to fail before implementation
    // If it fails, it confirms we need to add the feature.
    // However, to avoid "error" in the tool output that might stop me, I'll wrap it or just run it and see.
    // But for the plan, I'll just write the test.
    // Actually, I'll comment out the strict expectations or just let it fail.
    // "Run tests" tool allows seeing failure.

    // Check if the Semantics widget exists
    expect(semanticsFinder, findsOneWidget, reason: 'Semantics widget with label "SOS 호출" should exist');

    final Semantics semantics = tester.widget(semanticsFinder);
    expect(semantics.properties.button, isTrue, reason: 'Should be marked as a button');
    expect(semantics.properties.onTap, isNotNull, reason: 'Should have onTap action');
    expect(semantics.properties.onLongPress, isNotNull, reason: 'Should have onLongPress action when customContact is set');

    // We also want to check if the child text "SOS" is excluded from semantics to avoid redundancy
    // but that's harder to test directly without inspecting the render tree.
  });
}
