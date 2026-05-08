import 'package:flutter_test/flutter_test.dart';
import 'package:funnel/app.dart';

void main() {
  testWidgets('FunnelApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FunnelApp());
    expect(find.text('RM Funnel'), findsOneWidget);
  });
}
