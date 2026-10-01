import 'package:flutter/material.dart';

void main() {
  runApp(const IngredientStateApp());
}

class IngredientItem {
  final String name;
  final int daysLeft;
  bool isUsed;

  IngredientItem({
    required this.name,
    required this.daysLeft,
    this.isUsed = false,
  });
}

class IngredientStateApp extends StatelessWidget {
  const IngredientStateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const IngredientStateScreen(),
    );
  }
}

class IngredientStateScreen extends StatefulWidget {
  const IngredientStateScreen({super.key});

  @override
  State<IngredientStateScreen> createState() => _IngredientStateScreenState();
}

class _IngredientStateScreenState extends State<IngredientStateScreen> {
  // 원본 상태(Source of Truth): 재료 목록과 각 항목의 사용 여부만 저장
  final List<IngredientItem> _items = [
    IngredientItem(name: '우유 1L', daysLeft: 1),
    IngredientItem(name: '계란 10구', daysLeft: 2),
    IngredientItem(name: '두부 1모', daysLeft: 3),
  ];

  void _toggleUsed(int index) {
    setState(() {
      _items[index].isUsed = !_items[index].isUsed;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 계산값(Derived State): 별도 변수로 중복 저장하지 않고 매번 계산
    final int usedCount = _items.where((item) => item.isUsed).length;
    final int remainingCount = _items.length - usedCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('5주차 상태 관리: 재료 사용·취소'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.teal.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  '남은 재료: $remainingCount개 / 사용 완료: $usedCount개',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Card(
                    child: ListTile(
                      title: Text(
                        item.name,
                        style: TextStyle(
                          decoration: item.isUsed
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: item.isUsed ? Colors.grey : Colors.black,
                        ),
                      ),
                      subtitle: Text(
                        item.isUsed
                            ? '상태: 사용 완료'
                            : '남은 기간: ${item.daysLeft}일',
                      ),
                      trailing: ElevatedButton(
                        onPressed: () => _toggleUsed(index),
                        child: Text(item.isUsed ? '취소' : '사용 완료'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}