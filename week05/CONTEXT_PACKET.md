\# CONTEXT\_PACKET — 냉장고 재료 사용 완료·취소 상태 기능



\## 1. 작업 목표

냉장고 재료 목록에서 사용자가 특정 재료를 '사용 완료' 처리하고, 실수로 눌렀을 때 '취소' 버튼으로 즉시 원래 상태로 되돌릴 수 있는 상태 전환 기능을 구현한다.



\## 2. 현재 코드 및 소유 구조

\- \*\*대상 파일:\*\* `lib/main.dart` (보관본: `week05/ingredient\_state.dart`)

\- \*\*상태 소유자:\*\* `\_IngredientStateScreenState` 위젯 클래스가 원본 리스트 `\_items`를 직접 소유하고 `setState()`로 갱신한다.

\- \*\*원본 상태 vs 계산값:\*\*

&#x20; - 원본 상태: `List<IngredientItem> \_items` (`name`, `daysLeft`, `isUsed`)

&#x20; - 계산값: `usedCount`(사용 완료 개수), `remainingCount`(남은 재료 개수)는 별도 상태 변수로 저장하지 않고 `build()` 시점에 `\_items`로부터 계산한다.



\## 3. 근거 및 제약 조건

\- 외부 상태관리 패키지(Provider, Riverpod 등)나 서버 연동 없이 Flutter 기본 `StatefulWidget`과 `setState`만 사용한다.

\- 계산 가능한 표시값을 별도 변수로 중복 저장하여 데이터 불일치가 발생하지 않도록 한다.

\- `flutter analyze` 실행 시 경고(info/warning) 및 오류(error)가 0개여야 한다.



\## 4. 인수 조건 (Acceptance Criteria)

\- \*\*AC1 (초기 일치):\*\* 앱 시작 시 초기 데이터(미사용 3개)와 첫 화면(`남은 재료: 3개 / 사용 완료: 0개`)이 일치한다.

\- \*\*AC2 (단일 입력 반영):\*\* `\[사용 완료]` 버튼을 한 번 누르면 해당 항목의 `isUsed`가 `true`로 바뀌고 취소선·버튼 텍스트(`\[취소]`)·상단 요약 개수가 함께 바뀐다.

\- \*\*AC3 (역동작 원복):\*\* `\[취소]` 버튼을 누르면 `isUsed`가 `false`로 되돌아가고 화면 표시와 상단 요약 개수가 초기 상태로 원복된다.

\- \*\*AC4 (중복 저장 금지):\*\* `usedCount`와 `remainingCount`를 별도 필드로 저장하지 않는다.



\## 5. 검증 방법

\- `flutter analyze` 정적 분석 통과 확인

\- Chrome 실행 후 초기(`ac1\_initial.png`), 변경(`ac2\_complete.png`), 원복(`ac3\_revert.png`) 화면 캡처 대조

