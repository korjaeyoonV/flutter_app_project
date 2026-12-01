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

class Recipe {
  final String title;
  final List<String> requiredIngredients;
  final String cookingTime;
  final List<String> steps;

  const Recipe({
    required this.title,
    required this.requiredIngredients,
    required this.cookingTime,
    required this.steps,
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
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  late List<Ingredient> _ingredients;

  final _recipes = const [
    Recipe(
      title: '두부 계란 부침',
      requiredIngredients: ['두부', '계란'],
      cookingTime: '10분',
      steps: [
        '1. 두부를 한입 크기로 썰어 키친타월로 물기를 제거합니다.',
        '2. 계란을 풀어 소금 한 꼬집을 넣고 두부에 계란물을 입힙니다.',
        '3. 중약불 팬에 기름을 두르고 앞뒤로 노릇하게 부쳐 완성합니다.',
      ],
    ),
    Recipe(
      title: '양파 계란 덮밥',
      requiredIngredients: ['양파', '계란', '간장'],
      cookingTime: '15분',
      steps: [
        '1. 양파를 얇게 채 썰어 팬에서 투명해질 때까지 볶습니다.',
        '2. 간장 1큰술과 물 3큰술을 넣고 끓이다가 풀어둔 계란을 붓습니다.',
        '3. 계란이 반숙으로 익으면 따뜻한 밥 위에 올려 마무리합니다.',
      ],
    ),
    Recipe(
      title: '우유 달걀 푸딩',
      requiredIngredients: ['우유', '계란', '설탕'],
      cookingTime: '20분',
      steps: [
        '1. 계란과 설탕을 잘 섞은 뒤 따뜻한 우유를 조금씩 부어 젓습니다.',
        '2. 체에 한 번 걸러 컵에 담고 랩을 씌워 전자레인지에 2분 조리합니다.',
      ],
    ),
    Recipe(
      title: '두부 양파 된장찌개',
      requiredIngredients: ['두부', '양파', '된장', '대파'],
      cookingTime: '20분',
      steps: [
        '1. 물에 된장을 풀고 깍둑썰기한 양파를 먼저 넣어 끓입니다.',
        '2. 양파가 익으면 두부와 대파를 넣고 5분간 더 끓여 완성합니다.',
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _ingredients = _createInitialIngredients();
  }

  List<Ingredient> _createInitialIngredients() {
    return [
      Ingredient(id: '1', name: '우유', daysLeft: 1),
      Ingredient(id: '2', name: '계란', daysLeft: 2),
      Ingredient(id: '3', name: '두부', daysLeft: 0),
      Ingredient(id: '4', name: '양파', daysLeft: 6),
    ];
  }

  void _resetDemoData() {
    setState(() {
      _ingredients = _createInitialIngredients();
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('초기 냉장고 샘플 데이터로 복원했습니다.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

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
                      hintText: '예: 대파',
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

  void _markAsUsedWithUndo(Ingredient target) {
    setState(() {
      target.isUsed = true;
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("'${target.name}' 재료를 사용 완료 처리했습니다."),
        action: SnackBarAction(
          label: '실행 취소',
          onPressed: () {
            setState(() {
              target.isUsed = false;
            });
          },
        ),
      ),
    );
  }

  void _consumeRecipeIngredients(Recipe recipe) {
    setState(() {
      for (final item in _ingredients) {
        if (!item.isUsed && recipe.requiredIngredients.contains(item.name)) {
          item.isUsed = true;
        }
      }
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("'${recipe.title}' 요리에 사용된 보유 재료를 모두 비웠습니다."),
      ),
    );
  }

  void _openRecipeDetail(Recipe recipe, List<String> matched) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${recipe.title} (${recipe.cookingTime})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...recipe.steps.map(
                (step) => Padding(
                  padding: const EdgeInsets.only(bottom: 6.0),
                  child: Text(step),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: matched.isEmpty
                    ? null
                    : () {
                        _consumeRecipeIngredients(recipe);
                        Navigator.pop(sheetContext);
                      },
                icon: const Icon(Icons.check_circle),
                label: Text(
                  matched.isEmpty
                      ? '소진할 보유 재료 없음'
                      : '보유 재료(${matched.join(', ')}) 한 번에 사용 완료',
                ),
              ),
            ],
          ),
        );
      },
    );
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
    final activeNames = activeItems.map((e) => e.name).toSet();

    return Scaffold(
      appBar: AppBar(
        title: const Text('비워야 할 재료'),
        actions: [
          IconButton(
            tooltip: '샘플 데이터 초기화',
            onPressed: _resetDemoData,
            icon: const Icon(Icons.restart_alt),
          ),
          if (_selectedIndex == 0)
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
      body: _selectedIndex == 0
          ? _buildIngredientTab(activeItems)
          : _buildRecipeTab(activeNames),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.kitchen_outlined),
            selectedIcon: Icon(Icons.kitchen),
            label: '냉장고 재료',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: '추천 레시피',
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientTab(List<Ingredient> activeItems) {
    final urgentCount = activeItems.where((e) => e.daysLeft <= 2).length;

    return Padding(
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
            child: activeItems.isEmpty
                ? const Center(
                    child: Text('냉장고의 모든 재료를 비웠습니다! 상단 초기화 아이콘으로 복원할 수 있습니다.'),
                  )
                : ListView.builder(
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
                            onPressed: () => _markAsUsedWithUndo(item),
                            child: const Text('사용 완료'),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeTab(Set<String> activeNames) {
    final scoredRecipes = _recipes.map((recipe) {
      final matched = recipe.requiredIngredients
          .where((req) => activeNames.contains(req))
          .toList();
      final missing = recipe.requiredIngredients
          .where((req) => !activeNames.contains(req))
          .toList();
      return {
        'recipe': recipe,
        'matched': matched,
        'missing': missing,
      };
    }).toList()
      ..sort((a, b) => (b['matched'] as List).length
          .compareTo((a['matched'] as List).length));

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Colors.amber.shade50,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Text(
                activeNames.isEmpty
                    ? '보유 중인 재료가 없습니다. 냉장고에 재료를 추가해 주세요.'
                    : '현재 보유 재료(${activeNames.join(', ')}) 기준 맞춤 추천 · 카드를 눌러 조리법 확인',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: scoredRecipes.length,
              itemBuilder: (context, index) {
                final entry = scoredRecipes[index];
                final recipe = entry['recipe'] as Recipe;
                final matched = entry['matched'] as List<String>;
                final missing = entry['missing'] as List<String>;

                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _openRecipeDetail(recipe, matched),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${recipe.title} (${recipe.cookingTime})',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Chip(
                                label: Text(
                                  '재료 일치 ${matched.length}/${recipe.requiredIngredients.length}',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('보유 재료: ${matched.isEmpty ? '없음' : matched.join(', ')}'),
                          Text(
                            missing.isEmpty
                                ? '부족 재료 없음 · 지금 바로 조리 가능!'
                                : '부족 재료: ${missing.join(', ')}',
                            style: TextStyle(
                              color: missing.isEmpty ? Colors.green : Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}