---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T12:00:00
tags: [docs, design, comparison]
status: selection-complete
---

# 이중 목업 비교 (2A 자체 vs 2B Stitch)

Phase 1 산출물. **HUMAN 디자인 선택 완료** → [`design-selection-record.md`](./design-selection-record.md).

## 한눈에 보기

| | **2A 자체안** | **2B Stitch안** |
|--|---------------|-----------------|
| 열람 | [`mock-internal/index.html`](../../mock-internal/index.html) | [`stitch-preview.html`](./stitch-preview.html) |
| 문서 | [`mock-internal/README.md`](../../mock-internal/README.md) | [`stitch-track.md`](./stitch-track.md) |
| 화면 수 | S0~S9 전 상태(사이드바) | **S0~S9 Stitch 완비** + F2 3단 + 다크 |
| 디자인 시스템 | `mock-internal/css/tokens.css` | Tranquil Path → [`stitch-design-system.md`](./stitch-design-system.md) |
| 다크 모드 | 토글 지원 | LIGHT만(추가 generate 가능) |
| **F2 독소 배출** | **●** 슬라이더 + `★ 비주얼 스테이지`·S2 | **●** D+0/12/42 홈 + 히어로 3장 (`stitch-preview.html`) |
| 실패 색 | `#8b7355` soft | `#d98c7a` terracotta |
| Primary | `#2d8c7a` | `#2d7d8e` |

## PRD 커버리지

| PRD | 자체안 | Stitch |
|-----|:------:|:------:|
| S0 스플래시 | ● | ● |
| S1 온보딩 | ● | ● |
| S2 active / failed / none | ● | ● (+ D+0/42, 다크) |
| S3 마일스톤 | ● | ● |
| S5 실패 | ● | ● |
| S6 재시작 | ● | ● |
| S7 완료 | ● | ● |
| S8·S9 | ● | ● |
| 로딩·오류 토글 | ● | ○ (구현 시 상태 UI) |

● 포함 · ○ 미생성(추가 가능)

## F2 비주얼 (PRD 핵심 연출)

PRD **F2**: N일에 따라 **몸속 독소가 차 있다가 빠져나가며** 맑은 “나”가 드러나는 것이 제품 정체성이다.

| 안 | 현재 상태 | 확인 방법 |
|----|-----------|-----------|
| **2A 자체** | 실루엣 안 독소 레이어(clip) + 발밑 배출·거품 | `mock-internal/index.html` → **★ 비주얼 스테이지** → 슬라이더 **0 vs 42** |
| **2B Stitch** | `dce4dae5…` 등 D+0/12/42 — 독소→배출 실루엣 히어로 | `stitch-preview.html` → **F2 비교**·#s2 |

## 공통 강점

- 비난 없는 실패 UX, 응원 톤
- D+N·남은 일·한 줄 격언
- 실패 시 테라코타/소프트 톤(빨간 경고 아님)

## 차이·선택 시 고려

| 주제 | 자체안 | Stitch |
|------|--------|--------|
| 검토 속도 | 로컬 즉시, 모든 상태 | Stitch 앱·스크린샷, 핵심 플로우 |
| 구현 이관 | HTML/CSS 참고 | HTML export + 토큰 문서 |
| 비주얼 완성도 | 와이어~미드피 | 고해상도 UI |
| 유지 | 레포에서 직접 수정 | CLI `screen edit` |

## 2C 정합 (초기)

- 플랫폼: 둘 다 **모바일 세로** 전제 — PRD와 일치
- S5 위기 링크: Stitch·자체 모두 하단 링크 영역 있음
- 광고: 어느 안에도 실패 플로우 광고 없음 — PRD 일치

## HUMAN — 디자인 선택 (완료)

| 항목 | 결과 |
|------|------|
| 선택안 | **2B Stitch** (2026-05-22) |
| 기록 | [`design-selection-record.md`](./design-selection-record.md) |
| 기본 S2 | `dce4dae5ab614c3fa80badd8ea9204a6` (D+12) |

**Gate 1 완료:** PRD v0.4 + Stitch 디자인 승인 (2026-05-22). **다음:** Gate 2 → Phase 3 ([`stage3-entry-checklist.md`](../qa/stage3-entry-checklist.md)).
