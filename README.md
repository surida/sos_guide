# 🚨 SOS Guide

**패닉을 멈추고 생명을 살리는, 오프라인 응급 행동 가이드**

[![Flutter](https://img.shields.io/badge/Flutter-3.10.4+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

SOS Guide는 심정지, 화재, 지진 등 응급 상황에서 당황한 사용자가 **3번의 터치 안에 올바른 응급 처치를 시작할 수 있도록** 돕는 Flutter 기반 모바일 애플리케이션입니다.

---

## 📱 주요 특징

### 🎯 핵심 가치
- **오프라인 우선 (Offline-First)**: 네트워크 없이도 모든 기능 사용 가능
- **3초 안에 행동 시작**: 복잡한 검색 없이 직관적인 카드 선택 → 즉시 가이드 진입
- **시각 중심 설계**: 텍스트를 최소화하고 명확한 이미지와 단계별 지시로 구성
- **상황별 맞춤 테마**: CPR은 빨간색, 기도 폐쇄는 파란색 등 색상으로 상황 직관 인식

### 🛠️ 구현된 기능
- ✅ **응급 처치 가이드** (심폐소생술, 지혈, 기도 폐쇄, 화상)
- ✅ **재난 대응 가이드** (지진, 화재)
- ✅ **CPR 메트로놈**: 분당 100~120회 압박 리듬 가이드 (진동 + 시각 피드백)
- ✅ **단계별 타이머**: 화상 냉각 10분, 압박 2분 등 시간 측정
- ✅ **긴급 신고 버튼 (FAB)**: 화면 어디서든 즉시 119 또는 커스텀 연락처 호출
- ✅ **다크 모드 지원**: 시스템 테마 자동 대응
- ✅ **접근성 고려**: 큰 글씨, 명확한 아이콘, 터치 영역 최소 56px

---

## 🏗️ 프로젝트 구조

```
sos_guide/
├── lib/
│   ├── models/           # 데이터 모델 (GuideStep, Situation, Category)
│   ├── providers/        # 상태 관리 (Provider 패턴)
│   ├── screens/          # 화면 (Home, Guide, Settings)
│   ├── widgets/          # 재사용 위젯 (TimerWidget, MetronomeWidget)
│   ├── utils/            # 상수 및 테마 정의
│   └── main.dart
├── assets/
│   ├── data/             # content.json (오프라인 가이드 데이터)
│   └── images/           # CPR 단계별 일러스트 (KACPR 제공)
├── docs/
│   └── planning/         # PRD, TRD, 디자인 시스템 문서
└── design/               # 디자인 참고 자료
```

### 📐 아키텍처
- **패턴**: MVVM-like (Provider를 통한 상태 관리)
- **데이터 소스**: JSON 기반 로컬 데이터 (`assets/data/content.json`)
- **라우팅**: Named routes (`/`, `/guide`, `/settings`)
- **의존성 주입**: Provider를 통한 `DataProvider`, `SettingsProvider` 제공

---

## 🚀 시작하기

### 필수 조건
- **Flutter SDK**: 3.10.4 이상
- **Dart SDK**: 3.0 이상
- **개발 환경**: Android Studio / VS Code / Xcode

### 설치 및 실행

```bash
# 1. 저장소 클론
git clone https://github.com/your-username/sos_guide.git
cd sos_guide

# 2. 의존성 설치
flutter pub get

# 3. 앱 아이콘 및 스플래시 스크린 생성
flutter pub run flutter_launcher_icons
flutter pub run flutter_native_splash:create

# 4. 실행 (iOS Simulator)
flutter run

# 5. 빌드 (릴리스)
flutter build ios --release --no-codesign
flutter build apk --release
```

---

## 🎨 디자인 시스템

### 색상 팔레트 (Situational Context Aware)
응급 상황별로 테마 컬러를 달리하여 **사용자가 현재 어떤 가이드를 보고 있는지 직관적으로 인식**하도록 설계:

| 상황 | 컬러 | 의미 |
|------|------|------|
| 심폐소생술 (CPR) | `#FF3B30` Vital Red | 심장, 혈액, 긴급 |
| 기도 폐쇄 | `#007AFF` Airway Blue | 공기, 호흡 |
| 지혈 | `#D70015` Alert Crimson | 지혈 압박 |
| 화상 | `#FF9500` Caution Orange | 열기 주의 |
| 화재 | `#FF453A` Fire Orange | 불, 대피 |
| 지진 | `#30D158` Shelter Green | 안전, 대피소 |

### 타이포그래피
- **큰 글씨 우선**: 촌각을 다투는 상황이므로 Title 34px, Instruction 28px
- **폰트**: System Default (SF Pro / Roboto)

자세한 내용은 [`docs/planning/5_Design_System.md`](docs/planning/5_Design_System.md)를 참고하세요.

---

## 📊 개발 현황

### 완료된 마일스톤
- [x] **M1**: 프로젝트 구조 및 데이터 모델 설계
- [x] **M2**: 홈 화면 및 상황 선택 UI
- [x] **M3**: 단계별 가이드 화면 및 타이머 위젯
- [x] **M4**: 앱 아이콘, 스플래시, CPR 이미지 에셋
- [x] **M5**: 오프라인 테스트 및 빌드 검증
- [x] **M6**: 메트로놈 기능 추가 (CPR 압박 리듬)
- [x] **M7**: 디자인 시스템 개선 (상황별 테마, 단계 타이틀)

### 다음 단계
- [ ] **음성 안내 (TTS)**: 시각적 확인이 어려운 상황 대비
- [ ] **다국어 지원**: 영어, 일본어, 중국어
- [ ] **접근성 강화**: VoiceOver/TalkBack 최적화
- [ ] **추가 시나리오**: 골절, 저체온증, 뱀 물림 등

---

## 🤝 기여 가이드

SOS Guide는 **생명을 살리는 오픈소스 프로젝트**입니다. 기여를 환영합니다.

### 기여 방법
1. 이슈를 확인하거나 새로 생성합니다.
2. Fork → 브랜치 생성 → 커밋 → PR 생성
3. PR 템플릿에 따라 변경 사항을 설명합니다.

### 코딩 컨벤션
- [`docs/planning/7_Coding_Convention.md`](docs/planning/7_Coding_Convention.md) 준수
- Dart 3.0+ 기능 활용 (Records, Patterns, sealed class 등)
- 린트 규칙: `flutter_lints ^6.0.0` 기준

---

## 📄 라이선스

이 프로젝트는 [MIT License](LICENSE) 하에 배포됩니다.

**일러스트 출처**: [대한심폐소생협회(KACPR)](https://www.kacpr.org) 제공 이미지 사용 (교육 목적).

---

## 📞 문의 및 지원

- **이슈 트래커**: [GitHub Issues](https://github.com/your-username/sos_guide/issues)
- **이메일**: gsahn@dreamsecurity.com
- **제작자**: Kwansoo Ahn

---

## 🙏 감사의 말

이 프로젝트는 **"누군가의 소중한 사람을 살리기 위해"** 시작되었습니다.
응급 처치 가이드라인은 [대한심폐소생협회](https://www.kacpr.org)의 표준 프로토콜을 기반으로 작성되었으며, 모든 사용자가 언제 어디서든 안전할 수 있도록 돕는 것이 목표입니다.

**생명을 살리는 앱, SOS Guide를 여러분의 스마트폰에 설치하세요.**

---

<p align="center">
  <strong>Made with ❤️ and Flutter</strong><br>
  <sub>© 2026 SOS Guide Contributors</sub>
</p>
