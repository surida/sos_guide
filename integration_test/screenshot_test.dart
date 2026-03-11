import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sos_guide/main.dart' as app;
import 'package:sos_guide/widgets/emergency_call_button.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Capture App Store Screenshots', (WidgetTester tester) async {
    // Run the app
    app.main();
    await tester.pumpAndSettle();

    // Wait for data to load
    await Future.delayed(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // 1. Main Screen
    await binding.takeScreenshot('1_main');
    await Future.delayed(const Duration(milliseconds: 500));

    // 2. Settings / Offline
    // Open Settings via app bar action
    final settingsIcon = find.byIcon(Icons.settings_outlined);
    if (settingsIcon.evaluate().isNotEmpty) {
      await tester.tap(settingsIcon);
      await tester.pumpAndSettle();
      
      // Wait for settings to open
      await Future.delayed(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      final scrollableFinder = find.byType(Scrollable);
      if (scrollableFinder.evaluate().isNotEmpty) {
        // Ensure offline section is visible
        await tester.scrollUntilVisible(
          find.text('오프라인 지원'),
          50.0,
          scrollable: scrollableFinder.first,
        );

        await binding.takeScreenshot('3_offline');

        // Go back to main
        await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
        await tester.pumpAndSettle();
      }
    }
    
    // Open settings again for Trust
    if (settingsIcon.evaluate().isNotEmpty) {
      await tester.tap(settingsIcon);
      await tester.pumpAndSettle();

      final scrollableFinder = find.byType(Scrollable);
      if (scrollableFinder.evaluate().isNotEmpty) {
        // Guide sources
        await tester.scrollUntilVisible(
          find.text('가이드라인 출처'),
          50.0,
          scrollable: scrollableFinder.first,
        );
        await binding.takeScreenshot('4_trust');

        // Go back to main
        await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
        await tester.pumpAndSettle();
      }
    }

    // 3. SOS Button
    // EmergencyCallButton is floating, so we don't need to scroll.
    final sosButton = find.byType(EmergencyCallButton);
    if (sosButton.evaluate().isNotEmpty) {
        await tester.tap(sosButton);
        await tester.pumpAndSettle();
        // The dialog pops up
        await Future.delayed(const Duration(milliseconds: 1500));
        await tester.pumpAndSettle();
        
        await binding.takeScreenshot('5_sos');
        
        // Close dialog
        final cancelBtn = find.text('취소');
        if (cancelBtn.evaluate().isNotEmpty) {
            await tester.tap(cancelBtn);
            await tester.pumpAndSettle();
        } else {
            // fallback: tap outside
            await tester.tapAt(const Offset(10, 10));
            await tester.pumpAndSettle();
        }
    }

    // 4. Guide Screen
    final cprCard = find.text('CPR (심폐소생술)');
    if (cprCard.evaluate().isNotEmpty) {
      await tester.tap(cprCard);
      await tester.pumpAndSettle();

      // Move to a visually interesting step
      final nextButton = find.text('다음 단계');
      if (nextButton.evaluate().isNotEmpty) {
        await tester.tap(nextButton);
        await tester.pumpAndSettle();
        await binding.takeScreenshot('2_guide');
      }
    }
  });
}
