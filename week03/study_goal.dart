import 'package:flutter/material.dart';

void main() {
  runApp(const StudyGoalApp());
}

class StudyGoal {
  final String title;
  bool isDone;

  StudyGoal({required this.title, this.isDone = false});
}

class StudyGoalApp extends StatelessWidget {
  const StudyGoalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudyGoalScreen(),
    );
  }
}

class StudyGoalScreen extends StatefulWidget {
  const StudyGoalScreen({super.key});

  @override
  State<StudyGoalScreen> createState() => _StudyGoalScreenState();
}

class _StudyGoalScreenState extends State<StudyGoalScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<StudyGoal> _goals = [];
  String? _errorMessage;

  void _addGoal() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        _errorMessage = '목표를 입력해 주세요';
      });
      return;
    }
    setState(() {
      _goals.add(StudyGoal(title: text));
      _controller.clear();
      _errorMessage = null;
    });
  }

  void _toggleGoal(int index) {
    setState(() {
      _goals[index].isDone = !_goals[index].isDone;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doneCount = _goals.where((g) => g.isDone).length;

    return Scaffold(
      appBar: AppBar(title: const Text('3주차 StudyGoal 관리')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: '오늘의 학습 목표',
                      hintText: '예: 자료구조 1장 복습',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addGoal,
                  child: const Text('추가'),
                ),
              ],
            ),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 16),
            Text(
              '진행 현황: 완료 $doneCount개 / 전체 ${_goals.length}개',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _goals.length,
                itemBuilder: (context, index) {
                  final goal = _goals[index];
                  return CheckboxListTile(
                    title: Text(
                      goal.title,
                      style: TextStyle(
                        decoration: goal.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    value: goal.isDone,
                    onChanged: (_) => _toggleGoal(index),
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