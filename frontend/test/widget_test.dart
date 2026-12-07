
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/main.dart';

void main() {
  testWidgets('Smart Job Matcher app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartJobMatcherApp());

    expect(find.byType(SmartJobMatcherApp), findsOneWidget);
  });
}
