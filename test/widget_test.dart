import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('FridgeEmptyApp recipe detail and consume test', (WidgetTester tester) async {
    await tester.pumpWidget(const FridgeEmptyApp());

    await tester.tap(find.text('추천 레시피'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('두부 계란 부침 (10분)'));
    await tester.pumpAndSettle();

    expect(find.text('보유 재료(두부, 계란) 한 번에 사용 완료'), findsOneWidget);
  });
}