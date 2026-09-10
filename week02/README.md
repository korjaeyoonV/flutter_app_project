\# 2주차 과제 - 첫 Flutter 실행 증거 묶음



\## 1. 개발환경 체크리스트

\- \[x] `git --version`이 실행된다.

\- \[x] `flutter --version`이 실행된다.

\- \[x] `flutter doctor -v`에서 Android 개발에 필요한 상태를 확인했다.

\- \[x] `flutter devices`에서 사용한 실행 대상을 확인했다.



\### `flutter doctor -v` 실행 결과

!\[flutter doctor 결과](./doctor.png)



\- \*\*경고 판단 및 다음 행동:\*\* \[예: Android toolchain 및 연결된 기기가 정상(✓)이므로 바로 앱 실행을 진행함 / 만약 경고가 떴다면 그 내용을 한 줄로 작성]



\---



\## 2. 첫 앱 실행 결과

\- \*\*프로젝트 경로:\*\* `flutter\_app\_project` (`lib/main.dart`)

\- \*\*실행 명령:\*\* `flutter run`

\- \*\*실행 기기(Device 이름/ID):\*\* \[예: SM S938N (기기 ID) 또는 sdk gphone64 x86 64]

\- \*\*실행 시각:\*\* \[예: 2026-09-10 15:10]



!\[첫 앱 실행 화면](./first\_app.png)



\---



\## 3. GitHub 저장소와 첫 commit

\- \*\*저장소 링크:\*\* https://github.com/korjaeyoonV/flutter\_app\_project

\- \*\*커밋 메시지:\*\* `chore: verify first Flutter run`



\---



\## 4. 학습기록



| 항목 | 작성 내용 |

|---|---|

| 목표 | Android 실행 환경에서 Flutter 기본 앱의 화면 문구를 수정하여 정상 실행되는지 확인하려 했다. |

| 관찰 | `flutter doctor -v`와 `flutter devices`를 통해 Flutter SDK와 Android 실행 대상이 정상 연결된 것을 확인했다. |

| 원인 | Flutter SDK 경로와 Android 개발 도구 설정이 올바르게 연결되어 기기 인식과 빌드가 가능했다. |

| 행동 | `lib/main.dart`의 중앙 텍스트를 학번과 이름이 포함된 문구로 수정한 뒤 `flutter run` 명령으로 재실행했다. |

| 결과 | 기본 카운터 화면 대신 수정한 안내 문구가 Android 화면 중앙에 정상적으로 출력되었다. |

| 다음 | 3주차 과제 진행 전 사용자 입력에 반응하는 상태 변경(`setState`) 구조를 학습하고 확인할 것이다. |

