# Seizure (Epilepsy) Guide Specification

## Overview
Add a new emergency guide for **Seizure / Epilepsy (발작/뇌전증)**. This guide focuses on ensuring patient safety, preventing secondary injuries, and securing the airway during a seizure. It emphasizes *not* restraining the patient and *not* performing CPR unless necessary after the seizure stops.

## Source Data (User Provided)
1. Clear dangerous objects.
2. Loosen tight clothing (ties, buttons).
3. Cushion the head.
4. Turn patient to the **SIDE** to prevent choking (tongue/vomit). Remove dentures if visible. Do not force body rotation.
5. **DO NOT** give any food or drink.
6. Stay with patient until fully recovered; reassure them.
7. Cyanosis (blue lips) or correct breathing pauses are normal; do not panic. CPR is not needed during seizure.
8. Call 119 if seizure lasts **> 5 minutes**.

## Implementation Details

### 1. Data Model
Re-use the pattern from `BleedingGuideScreen` or `CprGuideScreen`.
- Screen: `SeizureGuideScreen`
- Steps: List of `SeizureStep` objects.

### 2. Guide Steps (Display Flow)

#### Step 1: Safety & Positioning (안전 확보)
*   **Title**: 주변 안전 확보
*   **Image**: `seizure_step1_safety.png` (Clearing objects, cushioning head)
*   **Instructions**:
    1. 환자가 다칠 수 있는 날카롭거나 딱딱한 물건을 멀리 치우세요.
    2. 머리 밑에 옷이나 부드러운 것을 받쳐 머리를 보호합니다.
    3. 넥타이나 단추를 풀어 옷을 느슨하게 하고 숨쉬기 편하게 합니다.

#### Step 2: Airway & Vomit Prevention (기도 유지 및 구토 방지)
*   **Title**: 옆으로 눕히기
*   **Image**: `seizure_step2_side.png` (Recovery position, NOT forcing)
*   **Instructions**:
    1. **절대 똑바로 눕히지 마세요.** 혀나 구토물이 기도를 막을 수 있습니다.
    2. 몸을 **옆으로 눕혀** 기도를 확보하고, 구토물이 자연스럽게 나오게 합니다.
    3. 입에 보이는 의치가 있다면 빼주되, **입을 억지로 벌리지 마세요.**
    4. 몸을 억지로 잡거나 누르지 말고 자연스럽게 둡니다.

#### Step 3: Observation (관찰 및 금기사항)
*   **Title**: 관찰 및 금기사항
*   **Image**: `seizure_step3_donts.png` (No water sign, checking time)
*   **Instructions**:
    1. 물이나 약 등 **아무것도 먹이지 마세요.** (기도 흡인 위험)
    2. 입술이 파래지거나 숨을 잠깐 멈춰도 놀라지 마세요. 발작이 멈추면 회복됩니다.
    3. **발작 중에는 심폐소생술(CPR)을 하지 않습니다.**
    4. 발작 시작 시간을 체크하세요.

#### Step 4: Emergency Call (119 신고 기준)
*   **Title**: 119 신고 및 회복
*   **Image**: `seizure_step4_call.png` (Comforting patient, calling 119)
*   **Instructions**:
    1. 발작이 **5분 이상** 지속되면 즉시 119에 신고하고 병원으로 가야 합니다.
    2. 발작이 멈추면 환자가 완전히 정신이 들 때까지 옆에서 지켜보세요.
    3. 의식이 돌아오면 다정하게 안심시켜 줍니다.

### 3. UI/UX Design
*   **Color Theme**: Creating a new theme color usually involves distinctness.
    *   CPR: Red
    *   Choking: Blue/Orange
    *   Bleeding: Red/Crimson
    *   **Seizure**: **Purple** (Symbolic color for Epilepsy) or **Deep Indigo**.
*   **Navigation**: Add "발작 / 뇌전증" card to `HomeScreen`.
*   **Features**:
    *   **Timer**: Maybe a simple stopwatch to "Time the seizure"? (Optional, but useful since "5 minutes" is critical).
        *   User request: "발작이 5분이상 지속되고...".
        *   Proposal: Add a **Stopwatch** button or automatic counter in Step 3?
        *   *Decision*: Keep it simple for MVP. Just text instruction. If user wants timer later, we add it.

### 4. Assets Layout
*   `assets/images/seizure_illustrations/`
    *   `step1_safety.png`
    *   `step2_side.png`
    *   `step3_donts.png`
    *   `step4_call.png`

## Action Items
1.  Add `seizure_illustrations` to `pubspec.yaml`.
2.  Create `lib/screens/seizure_guide_screen.dart`.
3.  Update `lib/screens/home_screen.dart` to add the menu item.
4.  Generate Illustrations (Pending quota).
