# 최종 구현 현황 문서 — 비워야 할 재료 (13주차 완성 기준)

| 요구사항 ID | 기능 설명 | 현재 상태 | 확인 근거 | 남은 일 | 비고 |
|---|---|---|---|---|---|
| **REQ-01** | 유통기한 임박순(`daysLeft` 오름차순) 자동 정렬 및 D-Day 배지 표시 | 완료 | `flutter test` 통과 및 `week10/ac1_sorted_list.png` 직접 실행 확인 | 없음 | 핵심 홈 화면 |
| **REQ-02** | 새 재료 등록 다이얼로그 및 빈 입력 오류 검증 | 완료 | `week10/ac2_empty_error.png`, `week10/ac3_add_and_use.png` 확인 | 없음 | 예외 처리 검증 |
| **REQ-03** | 개별 재료 `[사용 완료]` 처리 및 하단 `[실행 취소]` 복구 | 완료 | `week13/req06_undo_snackbar.png` 직접 실행 확인 | 없음 | 13주차 편의 보완 |
| **REQ-04** | 보유 재료 기반 추천 레시피 일치율 계산 및 부족 재료 표시 | 완료 | `week11/req04_recipe_match.png`, `week11/req04_after_use.png` 확인 | 없음 | 탭 연동 |
| **REQ-05** | 추천 레시피 상세 조리법 보기 및 보유 재료 일괄 사용 완료 | 완료 | `week12/req05_recipe_sheet.png`, `week12/req05_batch_consumed.png` 확인 | 없음 | 중간발표 반영 |
| **REQ-06** | 상단 초기화 아이콘을 통한 초기 샘플 데이터 원클릭 복원 | 완료 | `flutter test` 통과 및 `week13/req06_reset_demo.png` 직접 실행 확인 | 없음 | 15주차 시연 대비 |