import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('FridgeEmptyApp first screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const FridgeEmptyApp());
    expect(find.text('비워야 할 재료'), findsOneWidget);
    expect(find.text('오늘 비워야 할 임박 재료: 3개'), findsOneWidget);
  });
}