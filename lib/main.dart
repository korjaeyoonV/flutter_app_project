import 'package:flutter/material.dart';

void main() {
  runApp(const FridgeEmptyApp());
}

class Ingredient {
  final String id;
  final String name;
  final int daysLeft;
  bool isUsed;

  Ingredient({
    required this.id,
    required this.name,
    required this.daysLeft,
    this.isUsed = false,
  });
}

class FridgeEmptyApp extends StatelessWidget {
  const FridgeEmptyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '비워야 할 재료',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const FridgeHomeScreen(),
    );
  }
}

class FridgeHomeScreen extends StatefulWidget {
  const FridgeHomeScreen({super.key});

  @override
  State<FridgeHomeScreen> createState() => _FridgeHomeScreenState();
}

class _FridgeHomeScreenState extends State<FridgeHomeScreen> {
  final _ingredients = [
    Ingredient(id: '1', name: '우유 1L', daysLeft: 1),
    Ingredient(id: '2', name: '계란 10구', daysLeft: 2),
    Ingredient(id: '3', name: '두부 1모', daysLeft: 0),
    Ingredient(id: '4', name: '양파 2개', daysLeft: 6),
  ];

  void _openAddDialog() {
    final nameController = TextEditingController();
    int selectedDays = 2;
    String? errorText;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('새 재료 등록'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: '재료 이름',
                      hintText: '예: 대파 1단',
                      errorText: errorText,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('남은 유통기한: $selectedDays일 후 만료'),
                  Slider(
                    value: selectedDays.toDouble(),
                    min: 0,
                    max: 14,
                    divisions: 14,
                    label: '$selectedDays일',
                    onChanged: (val) {
                      setDialogState(() {
                        selectedDays = val.round();
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('취소'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final trimmed = nameController.text.trim();
                    if (trimmed.isEmpty) {
                      setDialogState(() {
                        errorText = '재료 이름을 입력해 주세요.';
                      });
                      return;
                    }
                    setState(() {
                      _ingredients.add(
                        Ingredient(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          name: trimmed,
                          daysLeft: selectedDays,
                        ),
                      );
                    });
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('등록'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _toggleUsed(Ingredient target) {
    setState(() {
      target.isUsed = !target.isUsed;
    });
  }

  String _formatDDay(int days) {
    if (days < 0) return '기한 경과';
    if (days == 0) return '오늘 만료';
    return 'D-$days';
  }

  @override
  Widget build(BuildContext context) {
    final activeItems = _ingredients.where((e) => !e.isUsed).toList()
      ..sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
    final urgentCount = activeItems.where((e) => e.daysLeft <= 2).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('비워야 할 재료'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: FilledButton.icon(
              onPressed: _openAddDialog,
              icon: const Icon(Icons.add),
              label: const Text('재료 추가'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '오늘 비워야 할 임박 재료: $urgentCount개',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('전체 보유 재료 ${activeItems.length}개 · 유통기한 임박순 자동 정렬'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: activeItems.length,
                itemBuilder: (context, index) {
                  final item = activeItems[index];
                  final isUrgent = item.daysLeft <= 2;
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isUrgent
                            ? Colors.orange.shade100
                            : Colors.green.shade100,
                        child: Text(
                          _formatDDay(item.daysLeft),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isUrgent
                                ? Colors.deepOrange
                                : Colors.green.shade900,
                          ),
                        ),
                      ),
                      title: Text(
                        item.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        isUrgent ? '우선 소진 권장 재료' : '보관 여유 있음',
                      ),
                      trailing: OutlinedButton(
                        onPressed: () => _toggleUsed(item),
                        child: const Text('사용 완료'),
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