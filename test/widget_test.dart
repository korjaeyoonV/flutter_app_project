import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('NoticeAsyncApp loading state test', (WidgetTester tester) async {
    await tester.pumpWidget(const NoticeAsyncApp());
    expect(find.text('공지사항을 불러오는 중입니다...'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 3));
    expect(find.text('[공지] 12주차 중간발표 자료 제출 안내'), findsOneWidget);
  });
}