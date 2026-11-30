import 'package:flutter_test/flutter_test.dart';
import 'package:isp_ms/main.dart';

void main() {
  testWidgets('HomePage renders brand name', (WidgetTester tester) async {
    await tester.pumpWidget(const IspMsApp());
    expect(find.text('MS SJ ENTERPRISE'), findsOneWidget);
  });
}
