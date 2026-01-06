# 5. Design System - SOS Guide

**Concept**: Calm, Trustworthy, Medical, Urgent but Organized.
**Keywords**: 명확함(Clarity), 진정(Calm), 가독성(Readability).

## 1. Color Palette

### Primary Colors (Identity)
*   **Medical White**: `#FFFFFF` (메인 배경 - 깨끗함, 의료적 느낌)
*   **Trust Blue**: `#0052CC` (헤더, 강조 텍스트 - 신뢰감, 119/경찰 연상)
*   **Alert Red**: `#FF3B30` (중요 경고, 신고 버튼 - 긴급함, 생명)

### Secondary Colors (Functional)
*   **Calm Grey**: `#F5F7FA` (카드/버튼 배경 - 눈의 피로 감소)
*   **Text Black**: `#171717` (본문 텍스트 - 최대 가독성)
*   **Soft Text**: `#666666` (설명, 보조 텍스트)

### Semantic Colors
*   **Success (Good)**: `#34C759` (안전, 완료)
*   **Warning (Caution)**: `#FFCC00` (주의)
*   **Error (Critical)**: `#FF3B30` (위험)

## 2. Typography

폰트는 시스템 기본 폰트(San Francisco / Roboto_KR)를 사용하되, **가독성 최우선**으로 크기를 키웁니다.

*   **H1 (상황 타이틀)**: 32px / Bold (예: "심폐소생술")
*   **H2 (단계 지시)**: 28px / Bold (예: "어깨를 두드리세요")
*   **Body (보조 설명)**: 18px / Regular (예: "환자의 반응이 있는지 확인합니다.")
*   **Button (행동 유도)**: 20px / Bold / 높이 56px 이상

## 3. UI Components

### Situation Card (상황 카드)
*   **Shape**: 둥근 모서리 (Rounded Corner 16px).
*   **Layout**: 좌측 아이콘 (48px) + 우측 텍스트 (타이틀/서브타이틀).
*   **Interaction**: 터치 시 즉시 해당 가이드 페이지로 전환.

### Action Guide View (가이드 화면)
*   **Full Screen Image**: 화면의 50% 이상을 차지하는 명확한 일러스트/애니메이션.
*   **Floating Action Button (FAB)**: 우측 하단 고정된 '119 신고' 버튼 (빨간색 원형).
*   **Navigation**: 하단 '이전 / 다음' 큰 버튼 배치 or 화면 전체 터치로 다음 단계 진행.

### Iconography
*   선이 굵고 단순한 **Filled Style** 아이콘 사용.
*   직관적인 메타포 (하트=심장, 불=화상, 물결=지진).
