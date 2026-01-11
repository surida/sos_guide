# 지혈 가이드 (Bleeding Control Guide) - 스텝 가이드 명세서

## 개요

지혈 가이드는 출혈 유형에 따라 3가지 모드를 제공합니다:
- **일반 외상 출혈** (기본 모드): 팔, 다리 등 일반적인 상처 출혈
- **대량/동맥 출혈**: 심각한 출혈, 지혈대 사용 등 응급 처치
- **코피 (비출혈)**: 코피 지혈 전용

## 테마 컬러

- **Primary Color**: `AppColors.bleedingOrange` (새로 추가 필요) 또는 기존 컬러 활용
- 제안: `Color(0xFFE74C3C)` (빨간색 계열) 또는 `Color(0xFFFF6B6B)`

---

## 모드 1: 일반 외상 출혈 (General Wound Bleeding)

### Step 1/4: 안전 확인 및 보호
**Title**: 안전 확인 및 보호

**Instructions**:
1. 주변 상황의 안전을 먼저 확인합니다.
2. 가능하면 일회용 장갑을 착용하여 감염을 예방합니다.
3. 장갑이 없다면 비닐봉지나 깨끗한 천으로 손을 감쌉니다.

**Image**: `assets/images/bleeding_illustrations/step1_safety.png`

---

### Step 2/4: 상처 확인
**Title**: 상처 부위 확인

**Instructions**:
1. 출혈 부위를 확인하고 상처의 크기와 깊이를 파악합니다.
2. 상처에 이물질(유리, 금속 등)이 박혀 있는지 확인합니다.
3. 이물질이 박혀 있다면 제거하지 말고 그 주변을 압박합니다.

**Image**: `assets/images/bleeding_illustrations/step2_check.png`

---

### Step 3/4: 직접 압박
**Title**: 직접 압박 지혈

**Instructions**:
1. 깨끗한 거즈나 천을 상처 부위에 대고 강하게 누릅니다.
2. 최소 10분 이상 지속적으로 압박을 유지합니다.
3. 피가 스며들어도 거즈를 떼지 말고 위에 덧대어 계속 압박합니다.

**Image**: `assets/images/bleeding_illustrations/step3_pressure.png`

**Note**: 타이머 기능 추가 고려 (10분 카운트다운)

---

### Step 4/4: 상처 고정 및 후속 조치
**Title**: 상처 고정 및 관찰

**Instructions**:
1. 출혈이 멈추면 압박 붕대로 상처를 고정합니다.
2. 가능하면 상처 부위를 심장보다 높게 올려줍니다.
3. 출혈이 계속되거나 상처가 깊다면 119에 신고하거나 병원을 방문하세요.
   - **[Action Button: 119 호출]**

**Image**: `assets/images/bleeding_illustrations/step4_bandage.png`

---

## 모드 2: 대량/동맥 출혈 (Severe Arterial Bleeding)

### Step 1/5: 119 신고 및 안전 확보
**Title**: 119 신고 요청

**Instructions**:
1. 즉시 119에 신고를 요청하거나 직접 신고합니다.
   - **[Action Button: 119 호출]**
2. 환자를 안전한 장소로 이동시킵니다.
3. 가능하면 보호 장갑을 착용합니다.

**Image**: `assets/images/bleeding_illustrations/severe_step1_call.png`

---

### Step 2/5: 출혈 부위 확인
**Title**: 출혈 부위 신속 확인

**Instructions**:
1. 동맥 출혈 특징: 선홍색 피가 맥박에 맞춰 뿜어져 나옴
2. 출혈 부위를 신속하게 파악합니다.
3. 큰 이물질이 박혀 있다면 제거하지 마세요.

**Image**: `assets/images/bleeding_illustrations/severe_step2_identify.png`

---

### Step 3/5: 강력한 직접 압박
**Title**: 강력한 직접 압박

**Instructions**:
1. 가장 깨끗한 천이나 거즈로 상처를 강하게 압박합니다.
2. 체중을 실어 양손으로 세게 누릅니다.
3. 최소 10분 이상 절대 압박을 풀지 마세요.

**Image**: `assets/images/bleeding_illustrations/severe_step3_pressure.png`

---

### Step 4/5: 지혈대 사용 (필요시)
**Title**: 지혈대 사용

**Instructions**:
1. 직접 압박으로 지혈이 안 되면 지혈대를 고려합니다.
2. 상처 부위보다 심장에 가까운 쪽(5~7cm 위)에 지혈대를 감습니다.
3. 피가 멈출 때까지 조입니다.
4. **중요**: 지혈대 적용 시간을 반드시 기록하세요.

**Image**: `assets/images/bleeding_illustrations/severe_step4_tourniquet.png`

**Warning**: 지혈대는 최후의 수단입니다. 잘못 사용하면 조직 손상을 유발할 수 있습니다.

---

### Step 5/5: 쇼크 예방 및 관찰
**Title**: 쇼크 예방

**Instructions**:
1. 환자를 눕히고 다리를 15~30cm 높여줍니다.
2. 담요 등으로 체온을 유지시켜 줍니다.
3. 의식이 없어지면 심폐소생술을 준비하세요.
   - **[Action Button: CPR 이동]** (actionRoute: '/cpr_guide')
4. 구급대가 도착할 때까지 환자 상태를 계속 관찰합니다.

**Image**: `assets/images/bleeding_illustrations/severe_step5_shock.png`

---

## 모드 3: 코피 (Nosebleed)

### Step 1/3: 자세 잡기
**Title**: 올바른 자세

**Instructions**:
1. 고개를 약간 앞으로 숙입니다. (뒤로 젖히면 안 됨!)
2. 입으로 숨을 쉬게 합니다.
3. 피를 삼키지 않도록 뱉어내게 합니다.

**Image**: `assets/images/bleeding_illustrations/nose_step1_position.png`

**Warning**: 고개를 뒤로 젖히면 피가 목으로 넘어가 구역질이나 구토를 유발할 수 있습니다.

---

### Step 2/3: 코 압박
**Title**: 코 압박 지혈

**Instructions**:
1. 엄지와 검지로 코의 부드러운 부분(콧볼)을 잡습니다.
2. 최소 10~15분간 지속적으로 압박합니다.
3. 중간에 확인하려고 손을 떼지 마세요.

**Image**: `assets/images/bleeding_illustrations/nose_step2_pinch.png`

**Note**: 타이머 기능 추가 고려 (10분 카운트다운)

---

### Step 3/3: 후속 조치
**Title**: 후속 조치 및 주의사항

**Instructions**:
1. 출혈이 멈추면 코를 풀거나 만지지 않습니다.
2. 냉찜질을 코 위(콧등)에 해주면 도움이 됩니다.
3. 다음 경우 병원 방문이 필요합니다:
   - 20분 이상 출혈이 계속될 때
   - 머리 부상 후 코피가 날 때
   - 코피가 자주 반복될 때

**Image**: `assets/images/bleeding_illustrations/nose_step3_aftercare.png`

---

## UI/UX 고려사항

### 모드 전환 UI
- CPR 가이드와 유사한 플로팅 모드 스위치 버튼 사용
- 또는 화면 진입 시 모드 선택 다이얼로그/바텀시트 표시

### 모드 선택 옵션
```dart
enum BleedingMode {
  general,    // 일반 외상 출혈 (4단계)
  severe,     // 대량/동맥 출혈 (5단계)
  nosebleed,  // 코피 (3단계)
}
```

### 특수 기능
1. **타이머 기능**: 압박 시간 측정 (10분 카운트다운)
2. **119 호출 버튼**: 헤더에 항상 표시
3. **CPR 연계 버튼**: 의식 없을 때 CPR 가이드로 바로 이동
4. **지혈대 시간 기록**: 대량 출혈 모드에서 시간 기록 기능

### 필요 이미지 에셋
```
assets/images/bleeding_illustrations/
├── step1_safety.png          # 안전 확인
├── step2_check.png           # 상처 확인
├── step3_pressure.png        # 직접 압박
├── step4_bandage.png         # 붕대 고정
├── severe_step1_call.png     # 119 신고
├── severe_step2_identify.png # 출혈 확인
├── severe_step3_pressure.png # 강력 압박
├── severe_step4_tourniquet.png # 지혈대
├── severe_step5_shock.png    # 쇼크 예방
├── nose_step1_position.png   # 코피 자세
├── nose_step2_pinch.png      # 코 압박
└── nose_step3_aftercare.png  # 후속 조치
```

---

## 데이터 모델 제안

```dart
class BleedingStep {
  final int stepNumber;
  final int totalSteps;
  final String title;
  final List<BleedingInstruction> instructions;
  final String imageAsset;
  final bool hasTimer;        // 타이머 표시 여부
  final String? warningText;  // 경고 메시지 (있는 경우)

  BleedingStep({
    required this.stepNumber,
    required this.totalSteps,
    required this.title,
    required this.instructions,
    required this.imageAsset,
    this.hasTimer = false,
    this.warningText,
  });
}

class BleedingInstruction {
  final int number;
  final String text;
  final String? actionRoute;   // CPR 이동 등
  final String? actionLabel;   // 버튼 라벨

  BleedingInstruction({
    required this.number,
    required this.text,
    this.actionRoute,
    this.actionLabel,
  });
}
```

---

## 라우팅 제안

```dart
// main.dart 또는 routes.dart
'/bleeding_guide': (context) => const BleedingGuideScreen(),
'/bleeding_guide/general': (context) => const BleedingGuideScreen(mode: BleedingMode.general),
'/bleeding_guide/severe': (context) => const BleedingGuideScreen(mode: BleedingMode.severe),
'/bleeding_guide/nosebleed': (context) => const BleedingGuideScreen(mode: BleedingMode.nosebleed),
```

---

## 참고 자료
- 대한적십자사 응급처치 가이드라인
- 대한심폐소생협회 기본소생술 교육 자료
- 응급의료에 관한 법률 시행규칙
