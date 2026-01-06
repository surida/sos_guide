# 2. Technical Requirements Document (TRD) - SOS Guide

## 1. 시스템 아키텍처 (System Architecture)
**SOS Guide**는 외부 서버 의존성이 전혀 없는 **Standalone Offline-First Mobile App**입니다.
*   **클라이언트 (App)**: Flutter 기반의 단일 코드베이스 (Android/iOS).
*   **데이터 저장소**: 로컬 DB (Hive 또는 SQLite) 및 에셋(이미지, 음성 파일) 내장.
*   **외부 통신**: 없음 (완벽한 오프라인 지원을 위해 네트워크 요청 차단).

## 2. 권장 기술 스택 (Tech Stack)

### 2.1 프론트엔드 (Mobile App)
*   **Framework**: **Flutter** (Dart)
    *   **이유**: 단일 코드베이스로 iOS/Android 동시 출시 가능, 빠른 렌더링 속도, 풍부한 UI 라이브러리.
    *   **대안**: React Native (하지만 네이티브 성능과 일관된 UI 면에서 Flutter가 유리).
*   **State Management**: **Provider** 또는 **Riverpod**
    *   **이유**: 가볍고 직관적이며, 앱 규모가 작으므로 복잡한 보일러플레이트가 적은 방식 선호.

### 2.2 백엔드 (Backend) & 데이터베이스
*   **Server**: **None (Serverless)**
    *   **이유**: MVP 단계에서는 서버 관리 비용(시간/돈)을 0으로 만드는 것이 목표. '로그인'과 '지도'가 없으므로 서버 불필요.
*   **Local Database**: **Shared Preferences** (설정 저장) + **JSON Asset** (콘텐츠 데이터)
    *   **이유**: 매뉴얼 데이터는 읽기 전용(Read-Only)이므로 복잡한 DB보다 JSON 파일로 관리하고 앱 시작 시 메모리에 로드하는 것이 가장 빠름.

### 2.3 배포 (Deployment)
*   **Platform**: Google Play Store, Apple App Store.
*   **CI/CD**: GitHub Actions (추후 도입 고려, 초기엔 수동 빌드).

## 3. 비기능적 요구사항 (Non-Functional Requirements)
*   **Offline Capability**: 비행기 모드, 통신 두절 지역에서도 핵심 기능(매뉴얼 보기, 신고 버튼)이 100% 동작해야 함.
*   **Startup Time**: 앱 아이콘 터치 후 메인 화면까지 **1초 이내** 진입 (Splash 화면 최소화).
*   **Accessibility**: 시각 장애인을 위한 TalkBack/VoiceOver 지원 고려 (큰 버튼, 명확한 레이블).
*   **One-Handed Operation**: 긴급 상황에서 한 손으로 조작 가능하도록 주요 버튼을 하단 50% 영역에 배치.

## 4. 데이터 생명주기 (Data Lifecycle)
*   **수집**: 사용자의 개인정보(위치, 이름 등)를 **일체 수집하지 않음**.
*   **저장**: 앱 설치 시 에셋으로 포함된 데이터만 사용. 사용자의 설정(예: 비상연락처)만 로컬 기기에 저장.
*   **삭제**: 앱 삭제 시 사용자의 설정 데이터도 함께 기기에서 영구 삭제됨.

## 5. 자산(Assets) 관리
*   **이미지/아이콘**: 용량 최적화(WebP/SVG) 필수. (앱 전체 용량을 줄여 빠른 다운로드 유도)
*   **음성 파일**: 긴급 상황 가이드용 음성 파일 경량화 (AAC/MP3).
