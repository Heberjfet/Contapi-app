import 'package:flutter_test/flutter_test.dart';

import 'package:contapi/main.dart';

void main() {
  testWidgets('App should build without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const ContapiApp());
    await tester.pumpAndSettle();

    // Verify that the app builds successfully
    expect(find.text('Tu dinero, simple y claro'), findsOneWidget);
  });
}
