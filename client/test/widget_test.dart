import 'package:flutter_test/flutter_test.dart';

import 'package:creator_platform/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CreatorPlatformApp());

    // Verify that the app launches without errors
    expect(find.byType(CreatorPlatformApp), findsOneWidget);
  });
}
