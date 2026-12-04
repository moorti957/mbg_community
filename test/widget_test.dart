import 'package:flutter_test/flutter_test.dart';

import 'package:mbg_community/main.dart';

void main() {
  testWidgets('MBG Community app launches successfully', (
    WidgetTester tester,
  ) async {
    // Build the application.
    await tester.pumpWidget(const MBGCommunityApp());

    // Allow the initial route and first frame to render.
    await tester.pumpAndSettle();

    // Verify that the application has launched.
    expect(find.byType(MBGCommunityApp), findsOneWidget);
  });
}
