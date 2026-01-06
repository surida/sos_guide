import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/main.dart';

void main() {
  testWidgets('App should display home screen with title', (tester) async {
    await tester.pumpWidget(const SOSGuideApp());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1)); // Wait for data load
    await tester.pump(); // Rebuild
    expect(find.text('SOS Guide'), findsOneWidget);
  });
}
