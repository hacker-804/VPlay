import 'package:flutter_test/flutter_test.dart';
import 'package:vplay/main.dart';

void main() {
  testWidgets('VPlayApp builds without crashing', (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const VPlayApp());

    // Wait for animations and frames to settle.
    await tester.pumpAndSettle();

    // Verify that the root widget appears.
    expect(find.byType(VPlayApp), findsOneWidget);
  });
}
