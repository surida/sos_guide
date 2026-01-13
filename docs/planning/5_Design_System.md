# 5. Design System - SOS Guide (Situational Context Aware)

**Concept**: **"Context is King"**
사용자가 처한 응급 상황(Situation)에 따라 **색상, 아이콘, 시각적 분위기**를 완전히 차별화하여, 사용자가 현재 어떤 가이드를 보고 있는지 직관적으로 인지하도록 돕습니다.

---

## 1. Global Foundation (공통 요소)

모든 상황에서 변하지 않는 기본 원칙입니다.

### Typography
*   **Font Family**: System Default (San Francisco / Roboto), `Pretendard` (권장).
*   **Readability**: 촌각을 다투는 상황이므로 **크고(Big), 굵고(Bold), 짧게(Short)** 씁니다.
    *   **Title**: 34px Bold
    *   **Step Instruction**: 28px Bold
    *   **Description**: 20px Medium
    *   **Button**: 22px Bold

### Layout Structure
*   **Safe Zone**: 상단(헤더)과 하단(네비게이션)은 고정, 중앙 콘텐츠 영역만 가변.
*   **Touch Target**: 모든 버튼의 높이는 최소 **56px** 이상.

---

## 2. Situation-Specific Themes (상황별 테마)

각 응급 상황을 대표하는 **컬러(Primary Color)**와 **메타포(Visual Metaphor)**를 정의합니다. 화면 진입 시 헤더, 진행 바, 주요 강조색이 이 테마를 따릅니다.

### A. CPR (심폐소생술) - `Vital Red`
*   **Color**: `#FF3B30` (강렬한 레드 - 심장, 혈액, 긴급)
*   **Mood**: 역동적, 강한 경고, 생명 유지.
*   **Icon**: 하트, 심전도 파동.
*   **Guide UI**: 박동에 맞춰 깜빡이는 시각 효과 사용 권장.

### B. Choking (기도폐쇄) - `Airway Blue`
*   **Color**: `#007AFF` (맑은 블루 - 공기, 산소, 호흡)
*   **Mood**: 차분하지만 신속함, 막힌 곳을 뚫는 시원함.
*   **Icon**: 폐, 기도, 바람 아이콘.

### C. Bleeding (출혈/지혈) - `Alert Crimson`
*   **Color**: `#D70015` (짙은 진홍색 - 지혈 필요성 강조)
*   **Mood**: 집중, 압박, 침착함.
*   **Icon**: 핏방울, 붕대, 압박 아이콘.
*   **Distinction**: CPR의 밝은 레드와 달리, 조금 더 무겁고 진한 톤을 사용하여 "피를 멈춰야 한다"는 압박감을 전달.

### D. Burn (화상) - `Caution Orange`
*   **Color**: `#FF9500` (오렌지/앰버 - 열기 주의)
*   **Mood**: 따뜻함보다는 '뜨거움' 경고, 쿨링(Cooling) 유도.
*   **Icon**: 불꽃, 온도계, 흐르는 물.

### E. Fire (화재 대피) - `Smoke Gray & Fire`
*   **Color**: `#FF453A` (불) + `#2C2C2E` (연기/어둠)
*   **Mood**: 대비(Contrast)가 강함, 연기 속에서의 시인성 확보.
*   **Visual**: 다크 모드 베이스에 형광색 유도선 느낌.

### F. Earthquake (지진) - `Shelter Green`
*   **Color**: `#30D158` (안전 그린 - 대피소, 생존, 땅)
*   **Mood**: 안정, 보호, 견고함.
*   **Icon**: 낙석 주의, 책상/식탁, 안전모.

### G. Fracture (골절/탈구) - `Support Indigo`
*   **Color**: `#5856D6` (인디고 - 뼈, 구조, 고정)
*   **Mood**: 단단함, 지지, 고정.
*   **Icon**: 뼈, 부목, 엑스레이.

### H. Highway (고속도로 긴급) - `Traffic Yellow`
*   **Color**: `#FFCC00` (노란색 - 도로 표지판, 경고, 시인성)
*   **Mood**: 주의 환기, 차량, 신호.
*   **Icon**: 자동차, 삼각대, 비상등.

---

## 3. UI Component Variations

상황별 테마 컬러(`ThemeColor`)가 UI 컴포넌트에 어떻게 적용되는지 정의합니다.

### 3.1. Situation Card (메인 화면)
*   **Background**: `White` (#FFFFFF)
*   **Icon Container**: `ThemeColor`의 10% 투명도 배경 (`Color.withValues(alpha: 0.1)`).
*   **Icon Color**: `ThemeColor`.
*   **Title Text**: `Black`.
*   **Border**: 선택 시 `ThemeColor`로 2px 강조.

### 3.2. Guide Detail View (상세 화면)
*   **Header Bar**: `ThemeColor` 배경 (White Text). 상황에 몰입감을 줌.
*   **Progress Indicator**:
    *   **Style**: Dot Indicator (HTML 참조).
    *   **Active Dot**: `ThemeColor` (Full Opacity).
    *   **Completed Dot**: `ThemeColor` (Darker Shade).
    *   **Pending Dot**: `Gray` (#E5E5EA).
*   **Step Visual Area**:
    *   **Background**: `Gray-100` (#F2F2F7).
    *   **Content**: Large Emoji (48px+) or Illustration centered.
    *   **Border Radius**: 12px.
*   **Description Box**:
    *   **Background**: `White`.
    *   **Left Border**: 4px solid `ThemeColor`.
    *   **Padding**: 16px.
*   **Warning Box**:
    *   **Background**: `Red-50` (Light Red).
    *   **Border**: 1px solid `Red-500`.
    *   **Icon**: ⚠️ (Warning).
    *   **Text Color**: `Red-600` (#D70015).
*   **Tip Box**:
    *   **Background**: `ThemeColor` (opacity 0.1).
    *   **Border**: 1px solid `ThemeColor`.
    *   **Icon**: 💡 (Lightbulb).
    *   **Text Color**: `ThemeColor` (Darker Shade).
*   **Checklist Item**:
    *   **Default**: White background, Gray border.
    *   **Checked**: `ThemeColor` (opacity 0.08) background, `ThemeColor` border.
    *   **Checkbox**: Unchecked (Gray border) -> Checked (`ThemeColor` Fill).
*   **Action Button (Next/Timer)**:
    *   **Default**: `ThemeColor` 배경 (White Text).
    *   **Pressed**: `ThemeColor`의 Dark Shade.

### 3.3. Interactive Widgets (특수 기능)
*   **CPR Timer**:
    *   **Display**: Large Font (48px+), Monospace.
    *   **Animation**: `ThemeColor` (Red) pulsing effect at 100 BPM.
    *   **Visual Feedback**: 박자에 맞춰 배경이 깜빡이거나 진동(Haptic) 피드백 제공.

### 3.4. Emergency Call Button (FAB)
*   **Always**: `#FF3B30` (Red).
*   **Exception**: CPR(Red) 테마일 경우, 버튼 테두리에 White Border를 추가하여 배경과 구분.

---

## 4. Dark Mode Strategy
*   **Background**: `#000000` (True Black) for OLED battery saving.
*   **Theme Colors**: 다크 모드에서는 눈부심 방지를 위해 채도를 약간 낮춘 파스텔 톤으로 자동 조정.
    *   Ex) CPR Red: `#FF3B30` -> `#FF6961`
