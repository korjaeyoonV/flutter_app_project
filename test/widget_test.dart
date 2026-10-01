import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('IngredientStateApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const IngredientStateApp());
    expect(find.text('남은 재료: 3개 / 사용 완료: 0개'), findsOneWidget);
  });
}