import 'package:flutter_test/flutter_test.dart';
import 'package:isp_ms/general_widget/animated_router_illustration.dart';
import 'package:isp_ms/main.dart';

void main() {
  testWidgets('HomePage renders brand name and animated router',
      (WidgetTester tester) async {
    await tester.pumpWidget(const IspMsApp());
    expect(find.text('MS SJ ENTERPRISE'), findsOneWidget);
    expect(find.byType(AnimatedRouterIllustration), findsOneWidget);

    // Advance animation frames to verify no exceptions during LED blinking.
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 1200));
  });
}
