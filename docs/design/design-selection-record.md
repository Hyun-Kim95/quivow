---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T12:00:00
tags: [docs, design, selection]
status: approved
---

# 디자인 선택 기록 (HUMAN)

## 선택 결과

| 항목 | 값 |
|------|-----|
| **선택안** | **2B Stitch** (Tranquil Path) |
| **선택 일시** | 2026-05-22 (채팅 HUMAN 확정) |
| **비교 문서** | [`dual-mockup-comparison.md`](./dual-mockup-comparison.md) |
| **구현 착수** | 디자인 승인 = 구현 착수 승인 (`70-client-lifecycle-default`) — **본 제품 코드** 기준 |

## 선택 근거 (사용자)

- 이중 목업 검토 후 **Stitch안**으로 확정.
- F2 **독소 배출** 연출: D+0 / D+12 / D+42 홈·히어로 (`stitch-preview.html`).

## 구현 기준 SSOT

| 용도 | 참조 |
|------|------|
| 미리보기·스크린샷 | [`stitch-preview.html`](./stitch-preview.html) |
| screenId·프로젝트 | [`stitch-track.md`](./stitch-track.md), [`stitch-screens.json`](./stitch-screens.json) |
| 디자인 토큰 | [`stitch-design-system.md`](./stitch-design-system.md) — primary `#2d7d8e`, 실패 `#d98c7a` |
| **S2 홈 기본** | `dce4dae5ab614c3fa80badd8ea9204a6` (D+12) |
| S2 D+0 | `1f5e5db64de044e880b27d65c1cacab0` |
| S2 D+42 | `9ed6cfdc2e9e4f59bfb3f5746e1f447a` |
| S5 / S6 | `f32f2809…` / `8f206f7d…` (기존, 필요 시 edit) |
| F2 히어로 | `ce514829…` / `ce072a8d…` / `10f7d2a0…` |

## Stitch 화면 세트 (2026-05-22 완료)

| PRD | screenId | 상태 |
|-----|----------|------|
| S0 | `934e613477dc463787c06608625630f6` | ● |
| S1 | `9f90ebc5fcf94c2e9df0e9c9a8ec0b89` | ● |
| S2 failed | `022cce9c2eec42fd8d0f1dc723021c40` | ● |
| S2 none | `d73fad4e98784355a1f4c67b2a51df78` | ● |
| S3 | `9e39063fd3b541f4b619b5d834180bf9` | ● |
| S7 | `64e12ae3968347808c5dda238a707acf` | ● |
| S8 | `274b089dbc31482bb7a7442f1921373f` | ● |
| S9 | `c6f3d591911b42418afc20729dd50fe1` | ● |
| 다크 S2 | `e9d4d51d075c4698b84d854fcec5a0d6` | ● (D+12 variant) |

전체: [`stitch-preview.html`](./stitch-preview.html) · [`stitch-track.md`](./stitch-track.md)

## 2A 자체 목업

- **참고용 유지** (`mock-internal/`) — 상태·플로우 검토·Gate 2 상태 UI 문구 참고 가능.
- **제품 UI SSOT 아님** — Stitch 토큰·화면 우선.

## PRD 승인 (동일 HUMAN, 2026-05-22)

- [`quivow-42day-abstinence-prd.md`](../requirements/quivow-42day-abstinence-prd.md) v0.4 **승인됨**
- 기록: [`decisions/2026-05-22-human-approval.md`](../decisions/2026-05-22-human-approval.md)

## 다음 단계

1. **Gate 2** — `docs/qa/stage3-entry-checklist.md` (로컬 계약·미확정 U3/U5/U6 등).
2. **Phase 3** — 본 제품 코드베이스 병렬 구현 (Stitch SSOT + `local-data-contract`).
