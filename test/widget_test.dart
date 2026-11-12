import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('FridgeEmptyApp recipe tab navigation test', (WidgetTester tester) async {
    await tester.pumpWidget(const FridgeEmptyApp());
    expect(find.text('오늘 비워야 할 임박 재료: 3개'), findsOneWidget);

    await tester.tap(find.text('추천 레시피'));
    await tester.pumpAndSettle();

    expect(find.text('두부 계란 부침'), findsOneWidget);
    expect(find.text('부족 재료 없음 · 지금 바로 조리 가능!'), findsOneWidget);
  });
}