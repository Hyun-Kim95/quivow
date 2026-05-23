# Quivow — Agent brief

42일 금주 동반 앱 (Android·iOS). MVP는 **로컬 전용**, 백엔드 없음.

## SSOT

| 문서 | 경로 |
|------|------|
| PRD | `docs/requirements/quivow-42day-abstinence-prd.md` (v0.4, **승인됨**) |
| 앱 | `app/` (Flutter) |
| 문서 허브 | `docs/README.md` |
| 추적·정합 | `docs/traceability-matrix.md` (문서 세트 v1.1) |
| 로컬 계약 | `docs/api/local-data-contract.md` |
| 화면 | `docs/requirements/screen-inventory.md` |
| 정책 색인 | `docs/requirements/policy-index.md` |
| 오픈 이슈 | `docs/decisions/2026-05-22-open-issues.md` |
| QA | `docs/qa/test-plan-mvp.md`, `acceptance-matrix.md` |

## 전제

- 사업자 없음 · 수익 광고·후원만 (`.cursor/rules/product-monetization-default.mdc`)
- Phase 3 구현: `app/` (Stitch UI SSOT · `docs/design/flutter-screen-map.md`)
- 실패 UX: 비난 없음 · 저장 실패 시 `active` 유지 (E-FAIL-01)
- 실패 후 재시작: **새 Challenge** (P-C4)

## 단계

1. PRD HUMAN 승인
2. 이중 목업 (`docs/design/design-brief.md`, `screen-inventory.md`)
3. Gate 2: `local-data-contract` 확정, `stage3-entry-checklist.md`
4. Phase 3 앱 → Phase 4 위젯·알림

## 역할

| 작업 | 에이전트 |
|------|----------|
| 범위·PRD | prd-agent |
| UI·목업 | design-system-agent, frontend-agent |
| 로컬 스키마·트랜잭션 | backend-agent |
| 검증 | verify-change, qa-agent |

## 스택 (U5 확정)

**Flutter** · Drift · Phase 4 위젯 네이티브

## 문서 수정 시

- PRD 변경 → `traceability-matrix.md`·하위 문서 동기화
- 정책만 → `policy-index.md` 확인
