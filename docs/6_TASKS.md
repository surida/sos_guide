# 6. TASKS - SOS Guide Development Roadmap

이 문서는 AI 코딩 파트너가 **SOS Guide** 앱을 단계별로 구현하기 위한 마일스톤과 구체적인 태스크입니다.

## M0: 프로젝트 초기화 (Project Setup)
*   **목표**: Flutter 프로젝트 생성 및 기본 구조 잡기.
*   **[Task-0.1] Flutter 프로젝트 생성**: 
    - `flutter create sos_guide` 명령어 실행.
    - Bundle ID: `com.sos.guide` (임시).
    - 플랫폼: Android, iOS 설정 확인.
*   **[Task-0.2] 폴더 구조 및 패키지 설치**: 
    - `docs/2_TRD.md` 및 `docs/7_Coding_Convention.md` 참조.
    - 폴더 생성: `assets/images`, `assets/audio`, `assets/data`, `lib/models`, `lib/screens`, `lib/widgets`, `lib/providers`.
    - `pubspec.yaml`에 `provider` (또는 `riverpod`), `shared_preferences` 패키지 추가.
    - Assets 폴더 경로 `pubspec.yaml`에 등록.

## M1: 데이터 모델 및 로더 구현 (Data Layer)
*   **목표**: 로컬 JSON 매뉴얼 데이터를 앱에서 불러오기.
*   **[Task-1.1] JSON 파일 생성**: 
    - `docs/4_Database_Design.md`의 JSON 구조를 참조하여 `assets/data/content.json` 더미 파일 생성 (심폐소생술 데이터 1개 포함).
*   **[Task-1.2] 데이터 모델 클래스 작성**: 
    - `Content`, `Category`, `Situation`, `Step` Dart 클래스 정의 (`json_serializable` 고려).
*   **[Task-1.3] Data Provider 구현**: 
    - 앱 시작 시 JSON 파일을 비동기로 읽어와 메모리에 캐싱하는 `DataProvider` 작성.

## M2: 핵심 UI 및 내비게이션 (UI - Structure)
*   **목표**: 스플래시 -> 메인 -> 상세 화면으로 이어지는 기본 흐름 완성.
*   **[Task-2.1] 디자인 시스템 테마 적용**: 
    - `docs/5_Design_System.md`의 컬러/폰트 정의를 `ThemeData`에 적용.
*   **[Task-2.2] 메인 화면 (상황 선택) 구현**: 
    - `docs/3_User_Flow.md` 참조.
    - GridView를 사용하여 `Category` 및 `Situation` 카드 리스트 표시.
    - 카드 터치 시 상세 화면 이동 로직.
*   **[Task-2.3] 가이드 상세 화면 (Step View) 구현**: 
    - `PageView` 또는 단순 상태 관리로 단계(Step) 전환 UI 구현.
    - 큰 이미지, 텍스트, '이전/다음' 버튼 배치.

## M3: 핵심 기능 및 디테일 (Core Features)
*   **목표**: 따라 하기 기능(타이머, 음성)과 긴급 신고 버튼 완성.
*   **[Task-3.1] 긴급 신고 버튼 및 기능**: 
    - 모든 화면(메인 제외 상세화면) 우측 하단에 `FloatingActionButton` 고정.
    - 터치 시 `url_launcher` 패키지를 사용하여 다이얼러(tel:119) 실행.
*   **[Task-3.2] 타이머 기능 구현**: 
    - 특정 Step(예: 흉부압박) 진입 시 자동으로 원형 프로그레스 바 타이머 작동.
*   **[Task-3.3] (설정) 비상 연락처 저장**: 
    - 간단한 설정 페이지 생성.
    - `Shared Preferences`를 사용하여 사용자 지정 비상번호 저장/로드.

## M4: 리소스 및 배포 준비 (Polish)
*   **목표**: 실제 콘텐츠 채우기 및 앱 다듬기.
*   **[Task-4.1] 실제 콘텐츠 에셋 추가**: 
    - 무료/오픈소스 아이콘 및 일러스트 확보하여 `assets`에 배치.
*   **[Task-4.2] 스플래시 및 아이콘**: 
    - `flutter_native_splash` 설정.
    - 앱 아이콘 적용.

## M5: 테스트 (Verify)
*   **[Task-5.1] 오프라인 테스트**: 
    - 비행기 모드에서 앱 실행 및 전체 시나리오(메인->심폐소생술->신고) 정상 작동 확인.
