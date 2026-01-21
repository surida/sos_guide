import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  testWidgets('EmergencyCallButton has correct semantics', (WidgetTester tester) async {
    // Build the widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(
            customContact: '010-1234-5678',
          ),
        ),
      ),
    );

    // Find the Semantics widget
    final semanticsFinder = find.byType(Semantics);
    expect(semanticsFinder, findsOneWidget);

    // Verify properties
    final semantics = tester.widget<Semantics>(semanticsFinder);
    expect(semantics.button, isTrue);
    expect(semantics.label, '긴급 전화');
    expect(semantics.hint, '길게 누르면 설정된 번호로 바로 연결합니다');
    expect(semantics.excludeSemantics, isTrue);
    expect(semantics.onTap, isNotNull);
    expect(semantics.onLongPress, isNotNull);

    // Verify GestureDetector is still there
    expect(find.byType(GestureDetector), findsOneWidget);
  });

  testWidgets('EmergencyCallButton semantics without custom contact', (WidgetTester tester) async {
    // Build the widget without custom contact
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmergencyCallButton(
            customContact: null,
          ),
        ),
      ),
    );

    // Find the Semantics widget
    final semanticsFinder = find.byType(Semantics);
    expect(semanticsFinder, findsOneWidget);

    // Verify properties
    final semantics = tester.widget<Semantics>(semanticsFinder);
    expect(semantics.button, isTrue);
    expect(semantics.label, '긴급 전화');
    expect(semantics.hint, isNull); // Should be null when no custom contact
    expect(semantics.excludeSemantics, isTrue);
    expect(semantics.onTap, isNotNull);
    expect(semantics.onLongPress, isNull); // Should be null
  });
}
