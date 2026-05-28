---
type: doc
project: quivow
doc_lane: qa
updated_at: 2026-05-22T00:00:00
tags: [docs, qa, gate2]
status: in-progress
---

# Stage 3 Entry Checklist (Quivow)

디자인 선택 **후** Gate 2·병렬 구현 착수 전 작성. 템플릿: `vendor/cursor-workspace-kit/docs/qa/stage3-entry-checklist.md`

## 1) PRD 확정 여부

- [x] PRD 문서 경로: `docs/requirements/quivow-42day-abstinence-prd.md` (v0.4+)
- [x] `docs/traceability-matrix.md` D-C 항목 반영 (v1.1)
- [x] PRD 버전/최종: v0.4 · 2026-05-22
- [x] HUMAN 승인 일자: **2026-05-22** ([`decisions/2026-05-22-human-approval.md`](../decisions/2026-05-22-human-approval.md))
- [x] U3 **maxStage=42** 확정 (2026-05-22)
- [ ] 잔여 temp: U1·U7·U8·U11 등 — `open-issues.md`

## 2) 디자인 기준 확정 여부

- [x] 선택안: **Stitch 기반** (Tranquil Path)
- [x] 선택 근거: [`docs/design/design-selection-record.md`](../design/design-selection-record.md) · S2 `dce4dae5ab614c3fa80badd8ea9204a6`
- [x] Stitch SSOT: `stitch-preview.html` S0~S9 + F2 (2026-05-22)
- [x] 라이트/다크 — S2 D+12 다크 variant `e9d4d51d075c4698b84d854fcec5a0d6` (나머지 화면 다크는 구현 시 토큰 확장)

## 3) Gate 2 (로컬 계약 + 상태 UI)

- [x] `docs/api/local-data-contract.md` Gate 2 temp 반영
- [x] `requirements/screen-inventory.md` 상태 UI 확정 (P1·P2 반영)
- [x] U5 스택: **Flutter** (2026-05-22)
- [x] Gate 2 temp: [`2026-05-22-gate2-defaults.md`](../decisions/2026-05-22-gate2-defaults.md) (U1~U11, 명언 출처, 위젯 Small/Large)
- [x] `local-data-contract.md` §3.0·§4.2 stageIndex·widget 키
- [x] 제품 구현 경로: `app/lib/features/*` — mock 전용 경로 **사용 안 함**

## 4) 리스크/오픈 이슈

- [x] `decisions/2026-05-22-open-issues.md` (temp 유지, P1·P2 구현 메모)
- [ ] 담당/기한: `

## 5) 승인 기록

- [x] PRD 승인: v0.4 확정
- [x] 디자인 승인: Stitch (Tranquil Path)
- [x] 승인 일시: 2026-05-22

## 6) 구현 착수 · Gate 3 (MVP)

- [x] 본 제품 코드베이스 구현 (`app/`, 2026-05-22)
- [x] `flutter analyze` — error 0
- [x] `flutter test` — domain + repository P0
- [x] S0~S9 + 탭 Shell + F2·명언 출처·Drift·WidgetSnapshot 쓰기
- [x] F2 에셋 42장 procedural PNG + `tool/generate_stage_assets.dart` / `scripts/stitch-batch-stages.ps1` (Stitch CLI 교체 가능)
- [ ] 양 OS 실기기 수동: `docs/qa/test-plan-mvp.md` T1~T8 (릴리즈 전)
- [x] Phase 4: `widget_bridge`·`NotificationService`·`app/docs/phase4-widgets.md` (네이티브 위젯 확장 대기)
