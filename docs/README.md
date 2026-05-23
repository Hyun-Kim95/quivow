---
type: doc
project: quivow
doc_lane: hub
updated_at: 2026-05-22T00:00:00
tags: [docs, hub]
---

# Quivow 문서 허브

42일 금주 동반 앱(Android·iOS) 프로젝트 문서 인덱스.

## SSOT·상태

| 항목 | 값 |
|------|-----|
| PRD SSOT | [`requirements/quivow-42day-abstinence-prd.md`](./requirements/quivow-42day-abstinence-prd.md) v0.4 |
| 문서 세트 | v1.1 ([`traceability-matrix.md`](./traceability-matrix.md)) |
| PRD 상태 | **승인됨** v0.4 (2026-05-22) |
| 디자인 | **Stitch** 확정 · [`design/stitch-preview.html`](./design/stitch-preview.html) |
| 백엔드 | MVP 없음 (로컬만) |
| 수익 전제 | 사업자 없음, 광고·후원만 검토 |

## 문서 맵

| Lane | 문서 | 용도 |
|------|------|------|
| requirements | [PRD](./requirements/quivow-42day-abstinence-prd.md) | 목표·범위·정책·엣지·수용 기준 |
| requirements | [화면 목록](./requirements/screen-inventory.md) | S0~S9·W1, 상태·CTA |
| requirements | [콘텐츠 카탈로그 개요](./requirements/content-catalog-outline.md) | 마일스톤·명언 번들 구조 |
| requirements | [정책 색인](./requirements/policy-index.md) | P-C·§5.6·E-* 빠른 참조 |
| requirements | [원문 요구 요약](./requirements/original-request-summary.md) | 채팅 스냅샷 |
| hub | [추적·정합 매트릭스](./traceability-matrix.md) | PRD↔문서·D-C1~8 |
| design | [화면 흐름](./design/screen-flow.md) | 네비게이션·분기 |
| design | [이중 목업 비교](./design/dual-mockup-comparison.md) | 2A 자체 vs 2B Stitch |
| design | [자체 목업](../../mock-internal/index.html) | mock-internal |
| design | [Stitch 미리보기](./design/stitch-preview.html) | stitch-track |
| design | [디자인 브리프](./design/design-brief.md) | 톤·비주얼·목업 전제 |
| api | [로컬 데이터 계약](./api/local-data-contract.md) | 엔티티·위젯·오류·트랜잭션 |
| decisions | [HUMAN 승인](./decisions/2026-05-22-human-approval.md) | PRD v0.4 + Stitch (Gate 1) |
| decisions | [Gate 2 임시 기본값](./decisions/2026-05-22-gate2-defaults.md) | U1~U11·명언 출처·위젯 크기 |
| decisions | [MVP 아키텍처](./decisions/2026-05-22-mvp-architecture.md) | 스택·모듈·단계 |
| decisions | [오픈 이슈](./decisions/2026-05-22-open-issues.md) | U1~U11 추적 |
| qa | [테스트 계획 MVP](./qa/test-plan-mvp.md) | Phase·시나리오 |
| qa | [수용 기준 매트릭스](./qa/acceptance-matrix.md) | PRD §11 ↔ 검증 |
| qa | [Stage 3 체크리스트](./qa/stage3-entry-checklist.md) | Gate 2 후 착수 템플릿 |
| legal | [면책·개인정보 개요](./legal/disclaimer-and-privacy-outline.md) | 스토어·온보딩 문구 |
| changelog | [2026-05](./changelog/2026-05.md) | 문서·범위 변경 이력 |

## 라이프사이클 다음 단계

1. ~~**HUMAN** — PRD·디자인 승인~~ → **완료** ([`decisions/2026-05-22-human-approval.md`](./decisions/2026-05-22-human-approval.md))
2. ~~**Phase 1** — 이중 목업~~ → **완료** (Stitch S0~S9)
3. **Gate 2** — `local-data-contract`·미확정(U3/U5/U8 등), [`stage3-entry-checklist.md`](./qa/stage3-entry-checklist.md)
4. **Phase 3~4** — 본 제품 앱 MVP → 위젯·알림

## 폴더 규칙

- `requirements` — 무엇을 만들지
- `design` — 어떻게 보일지·흐름
- `api` — 로컬·위젯 계약 (REST 아님)
- `decisions` — 되돌리기 비싼 선택 기록
- `qa` — 검증·수용
- `legal` — 스토어·면책 초안
- `changelog` — 변경 이력
