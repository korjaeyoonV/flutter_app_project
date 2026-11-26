import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_project/main.dart';

void main() {
  testWidgets('FridgeEmptyApp undo and reset demo data test', (WidgetTester tester) async {
    await tester.pumpWidget(const FridgeEmptyApp());
    expect(find.text('오늘 비워야 할 임박 재료: 3개'), findsOneWidget);

    await tester.tap(find.text('사용 완료').first);
    await tester.pumpAndSettle();
    expect(find.text('오늘 비워야 할 임박 재료: 2개'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.restart_alt));
    await tester.pumpAndSettle();
    expect(find.text('오늘 비워야 할 임박 재료: 3개'), findsOneWidget);
  });
}