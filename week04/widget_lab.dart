import 'package:flutter/material.dart';

void main() {
  runApp(const WidgetLabApp());
}

class WidgetLabApp extends StatelessWidget {
  const WidgetLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const WidgetLabScreen(),
    );
  }
}

class WidgetLabScreen extends StatefulWidget {
  const WidgetLabScreen({super.key});

  @override
  State<WidgetLabScreen> createState() => _WidgetLabScreenState();
}

class _WidgetLabScreenState extends State<WidgetLabScreen> {
  bool _showUrgentOnly = false;
  String _statusMessage = '전체 항목을 보고 있습니다.';

  final _items = [
    {'name': '우유 1L', 'daysLeft': 1, 'urgent': true},
    {'name': '계란 10구', 'daysLeft': 2, 'urgent': true},
    {'name': '양파 2개', 'daysLeft': 7, 'urgent': false},
    {'name': '사과 3개', 'daysLeft': 10, 'urgent': false},
  ];

  void _toggleFilter() {
    setState(() {
      _showUrgentOnly = !_showUrgentOnly;
      _statusMessage = _showUrgentOnly
          ? '임박 항목만 필터링해서 보고 있습니다.'
          : '전체 항목을 보고 있습니다.';
    });
  }

  void _selectItem(String name, int daysLeft) {
    setState(() {
      _statusMessage = '$name 선택됨 (남은 기간: $daysLeft일)';
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = _showUrgentOnly
        ? _items.where((item) => item['urgent'] == true).toList()
        : _items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('4주차 위젯 조합 화면'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.kitchen, size: 36, color: Colors.teal),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '냉장고 재료 요약 보드',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(_statusMessage),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '표시 개수: ${visibleItems.length}개',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: _toggleFilter,
                  icon: Icon(
                    _showUrgentOnly ? Icons.list : Icons.filter_alt,
                  ),
                  label: Text(_showUrgentOnly ? '전체 보기' : '임박만 보기'),
                ),
              ],
            ),
            const Divider(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: visibleItems.length,
                itemBuilder: (context, index) {
                  final item = visibleItems[index];
                  final bool isUrgent = item['urgent'] as bool;
                  final String name = item['name'] as String;
                  final int daysLeft = item['daysLeft'] as int;

                  return Card(
                    child: ListTile(
                      leading: Icon(
                        isUrgent
                            ? Icons.warning_amber_rounded
                            : Icons.check_circle_outline,
                        color: isUrgent ? Colors.orange : Colors.green,
                      ),
                      title: Text(name),
                      subtitle: Text('남은 기간: $daysLeft일'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _selectItem(name, daysLeft),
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