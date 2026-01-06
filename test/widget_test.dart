import 'package:flutter_test/flutter_test.dart';
import 'package:sos_guide/main.dart';

void main() {
  testWidgets('App should display home screen with title', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SOSGuideApp());
    await tester.pumpAndSettle();

    expect(find.text('SOS Guide'), findsOneWidget);
  });
}
