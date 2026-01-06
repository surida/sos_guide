# 7. Coding Convention & AI Collaboration Guide - SOS Guide

## 1. 핵심 원칙 (Core Principles)
*   **Keep It Simple**: 코드는 가능한 단순하고 명확하게 작성한다. 과도한 추상화 금지.
*   **Offline First**: 모든 로직은 네트워크 연결이 없다는 가정하에 작성되어야 한다.
*   **Crash Safe**: 예외 처리를 철저히 하여, 앱이 비정상 종료되는 일을 0으로 만든다. (긴급 상황에서 앱이 꺼지면 치명적)

## 2. 코드 스타일 (Dart Style)
*   **Lint Rules**: `flutter_lints` 패키지의 기본 규칙을 준수한다.
*   **Naming**:
    - Class: `UpperCamelCase` (e.g., `EmergencyCard`)
    - Variable/Method: `lowerCamelCase` (e.g., `startTimer`)
    - File: `snake_case` (e.g., `emergency_card.dart`)
*   **Folder Structure**:
    - `lib/models/`: 데이터 클래스 (JSON parsing 포함)
    - `lib/screens/`: 전체 화면 위젯 (Scaffold 포함)
    - `lib/widgets/`: 재사용 가능한 작은 UI 컴포넌트
    - `lib/utils/`: 헬퍼 함수 및 상수 정의

## 3. Flutter Specific Guidelines
*   **Stateless First**: 가능한 `StatelessWidget`을 사용하고, 상태가 필요한 경우에만 `StatefulWidget` 또는 상태 관리 라이브러리를 사용한다.
*   **Build Method**: `build` 메서드 내부는 최대한 가볍게 유지하며, 복잡한 UI는 별도 위젯으로 분리한다.
*   **Hardcoding**: UI 텍스트나 색상 값을 하드코딩하지 않고, `const` 변수나 테마 파일로 분리한다.

## 4. AI 소통 원칙 (Collaboration)
*   **Context First**: 코드를 작성하기 전에 항상 `docs/1_PRD.md`와 `docs/2_TRD.md`의 의도를 먼저 파악한다.
*   **Step-by-Step**: 한 번에 전체 앱을 짜려 하지 말고, `docs/6_TASKS.md`의 마일스톤 단위로 끊어서 구현하고 검증한다.
*   **Self-Correction**: 코드를 생성한 후 스스로 린트 에러나 논리적 허점을 체크하고 수정 제안을 한다.

## 5. 보안 및 안전성 (Security & Safety)
*   **비상 연락처 로직**: 119 연결 실패 시 대체 로직(예: 다이얼 패드 띄우기)을 반드시 포함한다.
*   **권한 요청**: 전화 걸기 권한 등은 사용자가 명확히 인지하는 시점(버튼 클릭 시)에 요청한다.
