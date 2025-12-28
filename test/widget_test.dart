import 'package:flutter_test/flutter_test.dart';
import 'package:visionary_app/main.dart';

void main() {
  testWidgets('Renders VisionaryApp', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VisionaryApp());

    // Verify that the app title is present.
    expect(find.text('Visionary'), findsOneWidget);
  });
}
