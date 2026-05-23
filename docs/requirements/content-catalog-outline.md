---
type: doc
project: quivow
doc_lane: requirements
updated_at: 2026-05-22T00:00:00
tags: [docs, requirements, content]
prd_ref: requirements/quivow-42day-abstinence-prd.md
---

# 콘텐츠 카탈로그 개요

앱 번들 정적 JSON(`ContentCache`) 구조 초안. 문구 확정·의학 검수는 목업 이후 단계.

## 1. 마일스톤 효과 (`milestones.json`)

### 스키마 (초안)

```json
{
  "version": 1,
  "locale": "ko",
  "items": [
    {
      "day": 7,
      "title": "1주",
      "body": "일반적으로 … 개인차가 있을 수 있어요.",
      "sourceUrl": null
    }
  ]
}
```

### 기본 일자 (targetDays=42)

| day | 라벨 |
|-----|------|
| 1 | 시작 |
| 3 | 3일 |
| 7 | 1주 |
| 14 | 2주 |
| 21 | 3주 |
| 30 | 1달 |
| 42 | 완료 구간 |

### 1.1 `scaleMilestoneDays` (P-C1, Gate 2 확정)

기준: `baseDays = [1, 3, 7, 14, 21, 30, 42]`.

```text
scaled(d) = min(targetDays, max(1, round(d * targetDays / 42)))
중복 제거·오름차순 정렬
targetDays <= 21 이면 baseDays를 [1, 3, 7, 14, 21]로 제한 후 동일식
```

예: `targetDays=21` → `[1, 2, 4, 7, 11, 15, 21]` (구현 시 단위 테스트). `api/local-data-contract.md` §3.1과 동일해야 함.

### 톤·정책

- 진단·처방 표현 금지
- “일반적으로”“개인차” 포함
- 출처 URL 선택

## 2. 명언·한 줄 (`quotes.json`)

```json
{
  "version": 1,
  "locale": "ko",
  "items": [
    {
      "id": "q001",
      "text": "작은 기록이 큰 변화의 시작이에요.",
      "attribution": "윈스턴 처칠",
      "license": "public-domain"
    }
  ]
}
```

| 필드 | 필수 | UI |
|------|:----:|-----|
| `text` | ✓ | S2 인용 본문 |
| **`attribution`** | ✓ | S2 **출처 한 줄** (`— {attribution}`). **누가 한 말인지 반드시 표시** |
| `license` | ✓ | 번들 검수·스토어 메타 |

- 로테이션: 챌린지 **`dayIndex`** 기준 `items[dayIndex % length]` (U7 temp: **명언만** S2)
- `attribution` 누락·공백 → 해당条 스킵 또는 E-CNT-04 폴백(출처 포함 1条)
- **위젯(Small/Large)에는 명언 미표시** — 숫자·(Large) 독소 비주얼만

## 3. 재시작 행동 템플릿 (`restart-actions.json`)

```json
{
  "templates": [
    { "id": "alert_fri", "label": "금요일 저녁 알림 받기", "kind": "notification" },
    { "id": "alt_drink", "label": "대체 음료 미리 준비", "kind": "habit" }
  ]
}
```

S6 기본 선택: 첫 항목 또는 F6 추천과 매칭(Later).

## 4. 실패 태그 (`failure-tags.json`)

| tagId | 라벨 |
|-------|------|
| `place_home` | 집 |
| `place_out` | 외식·모임 |
| `mood_stress` | 스트레스 |
| `mood_social` | 사교 |
| `with_alone` | 혼자 |
| `with_others` | 함께 |

MVP 고정 목록; 사용자 정의 태그는 Later.

## 5. 스테이지 에셋 (디자인 산출)

- 경로 규칙(예): `assets/stages/stage_{index}.webp`
- `maxStage` = **42** (U3 확정)
- 폴백: `stage_fallback.webp` (E-CNT)

## 6. 작업 순서

1. ~~U3 스테이지 **42** 확정~~ → 에셋 **42장**
2. milestones·quotes 초안 작성(한국어)
3. Gate 2에서 JSON 스키마 버전 고정
4. 스토어·면책 문구는 `legal/disclaimer-and-privacy-outline.md`
