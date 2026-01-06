# 3. User Flow - SOS Guide

**"최단 거리로 행동(Action)에 도달한다"**

## 1. Flowchart (Mermaid)

```mermaid
graph TD
    %% 노드 스타일 정의
    classDef start fill:#f9f,stroke:#333,stroke-width:2px;
    classDef action fill:#90EE90,stroke:#333,stroke-width:2px;
    classDef panic fill:#ffcccb,stroke:#333,stroke-width:2px;
    classDef endNode fill:#ddd,stroke:#333,stroke-width:2px;

    Start((앱 실행)) -->|로딩 없이 즉시| Main[메인: 상황 선택 카드]
    class Start start

    subgraph "1. 상황 식별 (Panic Mode)"
        Main -->|심정지/호흡곤란| CPR[CPR 가이드]
        Main -->|출혈/지혈| Bleeding[지혈 가이드]
        Main -->|화상| Burn[화상 처치]
        Main -->|지진/재난| Disaster[재난 대피]
    end

    subgraph "2. 행동 (Action Mode)"
        CPR --> Step1[Step 1: 의식 확인]
        Step1 -->|다음| Step2[Step 2: 119 신고 유도]
        Step2 -->|다음| Step3[Step 3: 흉부 압박 가이드]
        Step3 -->|타이머/박자| Compression[압박 반복]
        
        Bleeding --> B_Step1[Step 1: 출혈 부위 압박]
        B_Step1 -->|지혈 안됨| B_Step2[Step 2: 직접 압박 강화]
    end
    class Step1,Step2,Step3,Compression,B_Step1,B_Step2 action

    subgraph "3. 연결 (Emergency Call)"
        GlobalCall[긴급 신고 버튼 (Floating)] -.->|언제든 터치| Call119[119 전화 연결]
        GlobalCall -.->|길게 터치| CallFam[가족 전화 연결]
    end
    class Call119,CallFam panic

    Step3 --> Finish((상황 종료/구조대 도착))
    class Finish endNode
```

## 2. 주요 경로 설명
1.  **진입 (Entry)**: 스플래시 화면을 0.5초 이내로 최소화하고, 즉시 **상황 선택 카드(그리드)**가 있는 메인 화면으로 진입.
2.  **선택 (Selection)**: 사용자는 텍스트를 읽지 않고 **아이콘(심장, 불, 피)**만 보고 상황을 터치.
3.  **실행 (Action)**:
    *   화면 전체가 하나의 행동 지침으로 변환. (One Screen, One Action)
    *   하단 '다음' 버튼(또는 화면 터치)으로 다음 단계로 진행.
    *   필요 시 자동 음성 안내가 시작됨.
4.  **연결 (Connect)**: 화면 우측 하단(또는 상단)에 **빨간색 '119' 버튼**이 항상 떠 있어, 가이드를 보다가 해결이 안 되면 즉시 전화.
