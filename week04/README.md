\# 4주차 과제 - 위젯을 조합한 모바일 화면



\## 1. 구현 화면 및 수용조건(AC1\~AC3) 실행 결과



\- \*\*구현 코드:\*\* `week04/widget\_lab.dart` (실행 파일: `lib/main.dart`)

\- \*\*AC1 (초기 화면 구성):\*\* 상단 앱바, 요약 배너, 필터 버튼, 전체 4개 항목 리스트가 정상 배치된다. → 증거: `./ac1\_initial.png`

\- \*\*AC2 (버튼 동작 반응):\*\* `\[임박만 보기]` 버튼을 누르면 유통기한 임박 항목(2개)만 필터링되어 표시되고 안내 문구가 변경된다. → 증거: `./ac2\_filter.png`

\- \*\*AC3 (리스트 항목 선택 반응):\*\* 리스트의 특정 항목을 터치하면 상단 배너의 상태 문구에 선택한 항목명과 남은 기간이 표시된다. → 증거: `./ac3\_select.png`



\---



\## 2. 위젯 선택표



| 만들 기능 | 위젯 범주 | 선택한 위젯 | 선택 이유 |

|---|---|---|---|

| 화면 기본 골격과 상단 제목 표시 | 구조·레이아웃 | `Scaffold`, `AppBar` | 모바일 화면의 상단 제목 영역과 본문 영역을 표준 구조로 분리하기 위해 선택했다. |

| 상단 요약 배너 및 필터 줄 가로 배치 | 배치 위젯 | `Row` | 아이콘과 안내 텍스트, 표시 개수와 필터 버튼을 한 줄에 나란히 정렬하기 위해 사용했다. |

| 전체 화면 영역의 세로 흐름 구성 | 배치 위젯 | `Column` | 상단 요약 배너, 필터 컨트롤 영역, 하단 목록을 위에서 아래로 순서대로 배치하기 위해 선택했다. |

| 여러 개의 재료 항목 목록 표시 | 배치·스크롤 | `ListView.builder` | 항목 개수가 늘어나거나 줄어들어도 화면 넘침 없이 스크롤 가능한 목록을 만들기 위해 사용했다. |

| 항목 이름, 남은 기간, 상태 아이콘 표시 | 보여 주기 위젯 | `Text`, `Icon` | 텍스트 정보와 상태별 아이콘(경고·정상)을 함께 보여 주어 직관적으로 상태를 구분하기 위해 선택했다. |

| 전체 보기 / 임박만 보기 전환 | 동작 위젯 | `ElevatedButton.icon` | 사용자가 한 번의 터치로 필터 상태를 전환하고 즉시 화면 변화를 확인하도록 하기 위해 사용했다. |



\---



\## 3. 결정 근거표



| 공식 문서 위치 | 확인 내용 | 현재 화면에 적용한 이유 |

|---|---|---|

| Flutter Docs - `Column` \& `Expanded` (`api.flutter.dev/flutter/widgets/Expanded-class.html`) | `Column` 내부에 높이 제한이 없는 `ListView`를 직접 넣으면 레이아웃 크기 계산 오류가 발생하며, `Expanded`로 감싸 남은 세로 공간을 할당해야 함을 확인했다. | 화면 하단의 `ListView.builder`를 `Expanded` 위젯으로 감싸 상단 배너와 버튼 영역을 제외한 나머지 화면 높이를 안전하게 차지하도록 적용했다. |

| Flutter Docs - `ListView.builder` (`api.flutter.dev/flutter/widgets/ListView/ListView.builder.html`) | 정적 `ListView`와 달리 `ListView.builder`는 현재 화면에 보이는 항목만 동적으로 생성하여 리스트 길이가 변할 때 효율적으로 렌더링됨을 확인했다. | 필터 버튼 클릭 시 리스트 개수가 4개에서 2개로 동적으로 바뀌므로 `itemCount: visibleItems.length`와 함께 적용했다. |

| Flutter Docs - `ElevatedButton.icon` (`api.flutter.dev/flutter/material/ElevatedButton/ElevatedButton.icon.html`) | 버튼의 시각적 강조와 함께 아이콘(`icon`)과 텍스트(`label`)를 동시에 지정할 수 있는 생성자를 제공함을 확인했다. | 필터 활성화 여부에 따라 아이콘(`Icons.filter\_alt` / `Icons.list`)과 라벨이 함께 바뀌어 현재 상태를 쉽게 인지하도록 적용했다. |



\---



\## 4. `flutter analyze` 결과 및 Git 기록



\- \*\*`flutter analyze` 실행 결과:\*\*

&#x20; ```text

&#x20; Analyzing flutter\_app\_project...

&#x20; No issues found!

