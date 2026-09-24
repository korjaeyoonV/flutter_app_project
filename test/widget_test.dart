import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('WidgetLabApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const WidgetLabApp());
    expect(find.text('냉장고 재료 요약 보드'), findsOneWidget);
  });
}