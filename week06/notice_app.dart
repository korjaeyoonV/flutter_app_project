import 'package:flutter/material.dart';

void main() {
  runApp(const NoticeAsyncApp());
}

class NoticeAsyncApp extends StatelessWidget {
  const NoticeAsyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const NoticeScreen(),
    );
  }
}

class NoticeScreen extends StatefulWidget {
  const NoticeScreen({super.key});

  @override
  State<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends State<NoticeScreen> {
  bool _isLoading = false;
  bool _simulateError = false;
  String? _errorMessage;
  List<String> _notices = [];
  int _requestCount = 0;

  @override
  void initState() {
    super.initState();
    _loadNotices();
  }

  Future<List<String>> _fetchMockNotices({required bool shouldFail}) async {
    await Future.delayed(const Duration(seconds: 2));
    if (shouldFail) {
      throw Exception('서버 응답 시간 초과: 공지사항을 불러오지 못했습니다.');
    }
    return [
      '[공지] 12주차 중간발표 자료 제출 안내',
      '[공지] 기말고사 시연 영상 1분 규격 안내',
      '[안내] 개인 GitHub 저장소 README 학번 표기 확인',
    ];
  }

  Future<void> _loadNotices() async {
    // 중복 클릭 방지: 이미 로딩 중이면 새 요청을 차단
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _requestCount += 1;
    });

    try {
      final result = await _fetchMockNotices(shouldFail: _simulateError);
      if (!mounted) return;
      setState(() {
        _notices = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _notices = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6주차 비동기 공지 앱'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '누적 요청 횟수: $_requestCount회',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('실패 시뮬레이션 모드'),
                        Switch(
                          value: _simulateError,
                          onChanged: _isLoading
                              ? null
                              : (val) {
                                  setState(() {
                                    _simulateError = val;
                                  });
                                },
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      // 로딩 중에는 버튼을 비활성화(null)하여 중복 요청 차단
                      onPressed: _isLoading ? null : _loadNotices,
                      icon: const Icon(Icons.refresh),
                      label: Text(_isLoading ? '불러오는 중...' : '공지 새로고침'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildBodyState(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyState() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('공지사항을 불러오는 중입니다...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 48),
            const SizedBox(height: 8),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _simulateError = false;
                });
                _loadNotices();
              },
              child: const Text('다시 시도'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _notices.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const Icon(Icons.campaign, color: Colors.indigo),
            title: Text(_notices[index]),
          ),
        );
      },
    );
  }
}