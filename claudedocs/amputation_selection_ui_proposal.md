# 절단 여부 확인 UI 개선 제안서

## 현재 상태 분석

### 기존 선택 화면 UI 패턴 (통일된 스타일)

**ChokingSelectionScreen** - 기도폐쇄 연령 선택
```
┌─────────────────────────────────────┐
│  AppBar: "기도폐쇄 응급처치"          │
├─────────────────────────────────────┤
│  "누가 목이 막혔나요?"                │
│  "환자의 연령에 따라 처치법이 다릅니다" │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 👤 성인 또는 1세 이상 소아    │   │
│  │    하임리히법 적용           → │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 👶 1세 미만 영아             │   │
│  │    등 압박 및 가슴 압박       → │   │
│  └─────────────────────────────┘   │
│                                     │
│           [119 FAB]                 │
└─────────────────────────────────────┘
```

**BleedingSelectionScreen** - 출혈 유형 선택
```
┌─────────────────────────────────────┐
│  AppBar: "지혈 응급처치" [119 호출]  │
├─────────────────────────────────────┤
│  "어떤 출혈인가요?"                  │
│  "출혈 유형에 따라 처치법이 다릅니다"  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🩹 일반 외상 출혈            │   │
│  │    팔, 다리 등 일반적인 상처  → │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ ⚠️ 대량 / 동맥 출혈          │   │
│  │    심각한 출혈, 지혈대 사용   → │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 😶 코피 (비출혈)             │   │
│  │    코에서 피가 나는 경우      → │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
```

### 현재 절단 확인 UI (AlertDialog - 불일치)
```
┌──────────────────────────┐
│  절단 부위가 있나요?       │
│                          │
│  신체 일부가 절단된 경우   │
│  추가 보관 및 이송 가이드  │
│  가 제공됩니다.           │
│                          │
│    [아니오]  [예, 절단 있음] │
└──────────────────────────┘
```

**문제점:**
- AlertDialog는 앱의 전체 스타일과 어울리지 않음
- 응급 상황에서 작은 버튼은 터치하기 어려움
- 카드 기반 선택 UI의 일관성 깨짐

---

## 개선 방안: 전용 선택 화면

### Option A: 별도 화면으로 분리 (권장)

**새로운 AmputationCheckScreen 생성**

```
대량/동맥 출혈 선택 시:
BleedingSelectionScreen → AmputationCheckScreen → BleedingGuideScreen
```

**UI 설계:**
```
┌─────────────────────────────────────┐
│  AppBar: "대량 출혈 응급처치" [119]  │
├─────────────────────────────────────┤
│  "절단 부위가 있나요?"               │
│  "절단 시 추가 보관 가이드가 필요합니다" │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🩸 절단 없음                 │   │
│  │    출혈만 있는 경우 (5단계)   → │   │
│  │    • 지혈 및 쇼크 예방        │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ ✂️ 절단 동반                 │   │
│  │    신체 일부 절단 (7단계)     → │   │
│  │    • 지혈 + 절단 부위 보관    │   │
│  └─────────────────────────────┘   │
│                                     │
│  💡 Tip: 절단 부위는 냉각 보관이     │
│     중요합니다 (0~4℃)              │
│                                     │
└─────────────────────────────────────┘
```

**장점:**
- 앱 전체 UI 패턴과 완전 일치
- 응급 상황에서 큰 터치 영역
- 추가 정보 제공 가능 (Tip 박스)
- 뒤로가기로 출혈 유형 재선택 가능

**단점:**
- 네비게이션 depth +1

---

### Option B: BottomSheet 활용

**ModalBottomSheet로 구현**

```
BleedingSelectionScreen에서 대량출혈 탭 시:
┌─────────────────────────────────────┐
│  ... 기존 화면 ...                   │
│                                     │
├─────────────────────────────────────┤
│  ┌─────────────────────────────┐   │
│  │  절단 부위가 있나요?          │   │
│  │                             │   │
│  │  ┌───────────────────────┐  │   │
│  │  │ 🩸 아니오, 출혈만        │  │   │
│  │  │    5단계 가이드         │  │   │
│  │  └───────────────────────┘  │   │
│  │                             │   │
│  │  ┌───────────────────────┐  │   │
│  │  │ ✂️ 예, 절단 있음        │  │   │
│  │  │    7단계 가이드         │  │   │
│  │  └───────────────────────┘  │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
```

**장점:**
- 같은 화면에서 처리 (depth 유지)
- 앱 스타일과 일관성 유지
- 스와이프로 닫기 가능

**단점:**
- 화면 하단 50% 정도만 사용
- 복잡한 정보 표시에 제약

---

## 권장안: Option A (별도 화면)

### 구현 세부사항

#### 1. 파일 구조
```
lib/screens/
├── bleeding_selection_screen.dart      # 출혈 유형 선택
├── amputation_check_screen.dart        # 절단 여부 확인 (신규)
└── bleeding_guide_screen.dart          # 가이드 화면
```

#### 2. 네비게이션 플로우
```dart
// bleeding_selection_screen.dart
_buildSelectionCard(
  ...
  mode: BleedingMode.severe,
  onTap: () {
    // 대량출혈 선택 시 절단 확인 화면으로 이동
    Navigator.pushNamed(context, '/amputation_check');
  },
)
```

```dart
// main.dart - 라우터 추가
case '/amputation_check':
  return MaterialPageRoute(
    builder: (_) => const AmputationCheckScreen(),
  );
```

#### 3. UI 컴포넌트 설계

**AmputationCheckScreen 구조:**
```dart
class AmputationCheckScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.calmGrey,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),           // 질문 텍스트
              const SizedBox(height: 24),
              _buildNoAmputationCard(), // 절단 없음 카드
              const SizedBox(height: 16),
              _buildWithAmputationCard(), // 절단 있음 카드
              const Spacer(),
              _buildTipBox(),           // 정보 박스
            ],
          ),
        ),
      ),
    );
  }
}
```

#### 4. 카드 스타일 가이드

**색상 스키마:**
```dart
// 절단 없음 (대량출혈 기본)
color: AppColors.alertCrimson  // #DC143C

// 절단 동반 (더 심각)
color: const Color(0xFF8B0000)  // Dark Red
```

**카드 구조:**
```dart
Container(
  padding: const EdgeInsets.all(24),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: color.withValues(alpha: 0.3)),
    color: color.withValues(alpha: 0.05),
  ),
  child: Row(
    children: [
      // 아이콘 (64x64 원형)
      Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 32, color: color),
      ),
      // 텍스트
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: titleStyle),
            Text(subtitle, style: subtitleStyle),
            if (details != null) Text(details, style: detailStyle),
          ],
        ),
      ),
      // 화살표
      Icon(Icons.arrow_forward_ios, color: Colors.grey[400]),
    ],
  ),
)
```

#### 5. 정보 박스 (Tip)
```dart
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.amber.withValues(alpha: 0.1),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
  ),
  child: Row(
    children: [
      Icon(Icons.lightbulb_outline, color: Colors.amber[700]),
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          '절단 부위는 냉각 보관이 중요합니다.\n얼음에 직접 닿지 않게 0~4℃ 유지',
          style: TextStyle(color: Colors.amber[900]),
        ),
      ),
    ],
  ),
)
```

---

## 구현 계획

### Phase 1: 새 화면 생성
1. `amputation_check_screen.dart` 파일 생성
2. 기존 선택 화면 스타일 복사 및 수정
3. 라우터에 경로 추가

### Phase 2: 기존 코드 정리
1. `bleeding_selection_screen.dart`에서 다이얼로그 제거
2. 대량출혈 카드 탭 시 새 화면으로 이동하도록 변경

### Phase 3: 테스트
1. 네비게이션 플로우 테스트
2. 뒤로가기 동작 확인
3. 모드 전달 확인

---

## 결론

**권장안**: Option A (별도 화면 AmputationCheckScreen)

**이유**:
1. 앱 전체 UI 패턴과 완벽히 일치
2. 응급 상황에 적합한 큰 터치 영역
3. 추가 정보 제공 공간 확보
4. 명확한 네비게이션 구조

**예상 결과**:
```
지혈 선택 화면
    │
    ├─ 일반 출혈 → 가이드 (4단계)
    │
    ├─ 대량/동맥 출혈 → 절단 확인 화면
    │       │
    │       ├─ [절단 없음] → 가이드 (5단계)
    │       └─ [절단 동반] → 가이드 (7단계)
    │
    └─ 코피 → 가이드 (3단계)
```
