\# 5주차 과제 — 상태 기능과 작업 컨텍스트



\## 1. 상태 계약 및 이벤트→상태→UI 흐름도



\### 상태 계약 (State Contract)

\- \*\*원본 상태 (Source of Truth):\*\* `\_IngredientStateScreenState` 내부의 `final List<IngredientItem> \_items`

&#x20; - 각 `IngredientItem`은 `name`(재료명), `daysLeft`(남은 일수), `isUsed`(사용 완료 여부, 초기값 `false`)만 보유한다.

\- \*\*계산값 (Derived Values):\*\* `usedCount`, `remainingCount`

&#x20; - 별도 상태 변수로 중복 저장하지 않고 `build()` 실행 시 `\_items`에서 매번 계산한다.



\### 이벤트 → 상태 → UI 흐름도

```text

\[사용자 터치: '사용 완료' 또는 '취소' 버튼 클릭]

&#x20;      │

&#x20;      ▼

\[이벤트 핸들러 호출: \_toggleUsed(index)]

&#x20;      │

&#x20;      ▼

\[원본 상태 갱신: setState(() => \_items\[index].isUsed = !\_items\[index].isUsed)]

&#x20;      │

&#x20;      ▼

\[계산값 재산출: usedCount, remainingCount 다시 계산]

&#x20;      │

&#x20;      ▼

\[UI 재렌더링: 상단 요약 개수 갱신 + 항목 취소선 표시 + 버튼 라벨('사용 완료' ↔ '취소') 전환]

