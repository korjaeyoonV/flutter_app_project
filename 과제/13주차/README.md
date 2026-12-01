\# 13주차 과제 — 최종 기능 완성 및 시연 대비 검증



\## 1. 구현 완료 기능 (`REQ-03` 보완 및 `REQ-06` 구현)

\- \*\*사용 완료 실수 방지 (`\[실행 취소]` SnackBar):\*\* 재료 목록에서 `\[사용 완료]`를 잘못 눌렀을 때 즉시 되돌릴 수 있도록 하단 스낵바에 `\[실행 취소]` 액션을 연결했다.

\- \*\*시연용 샘플 데이터 원클릭 초기화 (`REQ-06`):\*\* 상단 `AppBar`의 초기화 아이콘(`Icons.restart\_alt`)을 누르면 언제든 초기 샘플 데이터 4종(`두부 오늘 만료`, `우유 D-1`, `계란 D-2`, `양파 D-6`)으로 즉시 복원되도록 구현했다.



\## 2. 검증 기록

\- \*\*정적 분석 (`flutter analyze`):\*\* `No issues found!` (경고·오류 0건)

\- \*\*위젯 테스트 (`flutter test`):\*\* `All tests passed!` (초기 임박 개수 → 사용 완료 후 감소 → 초기화 버튼 복원 검증)

\- \*\*직접 실행 캡처:\*\* `./req06\_undo\_snackbar.png`, `./req06\_reset\_demo.png`



\## 3. GitHub 저장소 기록

\- \*\*개인 GitHub 저장소:\*\* https://github.com/korjaeyoonV/flutter\_app\_project

\- \*\*커밋 메시지:\*\* `feat: add undo snackbar and demo data reset for final presentation`

