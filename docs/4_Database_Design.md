# 4. Data Design (JSON Structure) - SOS Guide

**SOS Guide**는 서버 데이터베이스를 사용하지 않고, 앱 내부에 포함된 **JSON 파일**로 모든 콘텐츠를 관리합니다.

## 1. 데이터 구조 (ERD 대체 - JSON Schema)

이 앱의 핵심 데이터는 **'매뉴얼 콘텐츠(Content)'**입니다.
계층 구조: `Category` > `Situation` > `Step`

```json
{
  "categories": [
    {
      "id": "c_emergency",
      "title": "응급 처치",
      "icon": "assets/icons/heart.png",
      "situations": [
        {
          "id": "s_cpr",
          "title": "심폐소생술",
          "subtitle": "숨을 쉬지 않아요",
          "color": "#FF5252", // 긴급함 강조 (Red)
          "steps": [
            {
              "order": 1,
              "text": "환자의 어깨를 두드리며 의식을 확인하세요.",
              "image": "assets/images/cpr_step1.webp",
              "voice": "assets/audio/cpr_step1.mp3",
              "timer_seconds": 0
            },
            {
              "order": 2,
              "text": "반응이 없다면 즉시 119에 신고하세요.",
              "image": "assets/images/cpr_step2.webp",
              "voice": "assets/audio/cpr_step2.mp3",
              "timer_seconds": 0
            },
            {
              "order": 3,
              "text": "가슴 중앙을 강하게 압박하세요. (분당 100~120회)",
              "image": "assets/images/cpr_step3_anim.webp",
              "voice": "assets/audio/cpr_step3_beat.mp3",
              "timer_seconds": 120 // 2분간 압박 타이머
            }
          ]
        },
        {
          "id": "s_bleeding",
          "title": "지혈",
          "subtitle": "피가 많이 나요",
          "color": "#FF5252",
          "steps": [...]
        }
      ]
    },
    {
      "id": "c_disaster",
      "title": "재난 대응",
      "icon": "assets/icons/earthquake.png",
      "situations": [...]
    }
  ]
}
```

## 2. 로컬 저장소 (User Preferences)

사용자 설정 데이터는 **Shared Preferences** (Key-Value)로 최소한만 저장합니다.

| Key | Type | Description |
| :--- | :--- | :--- |
| `user_emergency_contact` | String | 사용자가 설정한 비상 연락처 (예: "010-1234-5678") |
| `app_first_launch` | Boolean | 앱 최초 실행 여부 (온보딩 표시용) |
| `last_viewed_situation_id`| String | 마지막으로 봤던 매뉴얼 ID (앱 재실행 시 복귀용) |

## 3. 데이터 업데이트 전략
*   **초기**: 앱 빌드 시 `assets/data/content.json` 파일을 포함하여 배포.
*   **업데이트**: 앱스토어 업데이트를 통해 JSON 파일 및 리소스(이미지/오디오) 교체. (서버 다운로드 방식은 MVP 이후 고려)
