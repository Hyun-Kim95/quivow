---
type: doc
project: quivow
doc_lane: decisions
updated_at: 2026-05-22T00:00:00
tags: [docs, decisions, architecture]
status: accepted
---

# ADR: MVP 아키텍처 (모바일·로컬 우선)

## 상태

**확정** — U5 **Flutter** (2026-05-22 HUMAN). U6 등 잔여는 `open-issues.md`.

## 맥락

- Android·iOS 동시 출시
- 백엔드 없음, 프라이버시 로컬
- 위젯·알림은 2단계 가능

## 결정 (제안)

| 영역 | 선택 | 근거 |
|------|------|------|
| 앱 프레임워크 | **Flutter** ✓ | 단일 UI·Drift/sqflite·양 OS; 위젯은 플러그인+네이티브 (Phase 4) |
| 대안 | Expo | **미채택** |
| 데이터 | Drift/sqflite 또는 hive + **트랜잭션 래퍼** | §8.4 원자 실패 기록 |
| 위젯 | Android Glance + iOS WidgetKit | 스냅샷 JSON 공유 |
| 분석 | 없음 (MVP) | PRD §5.4 |
| 인증 | 없음 | — |

## 모듈 (논리)

```text
lib/
  domain/     # Challenge, elapsedDays, stageIndex
  data/       # repositories, migrations
  features/
    onboarding/
    home/
    failure/
    restart/
    milestones/
    settings/
    history/
  widget_bridge/  # snapshot write (phase 4)
```

## 단계

| Phase | 산출 |
|-------|------|
| 3 | F1–F8, S0–S9 |
| 4 | F9–F11, W1 |

## 결과

- Gate 2 계약: `api/local-data-contract.md`
- BE 에이전트: 스키마·트랜잭션 문서만

## 미확정

- U6 위젯 Phase 3 동시 여부 (임시: 앱 먼저)

## 확정 (U3)

- **maxStage=42**, `stepDays=ceil(targetDays/42)` — F2·위젯 Large 에셋 **42장**
