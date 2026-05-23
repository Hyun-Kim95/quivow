---
type: doc
project: quivow
doc_lane: qa
updated_at: 2026-05-22T00:00:00
tags: [docs, qa, acceptance]
prd_version: "0.4"
---

# 수용 기준 매트릭스

PRD §11 ↔ 테스트·Gate 3.

| ID | PRD 수용 | 검증 방법 | Phase | E-* |
|:--:|----------|-----------|-------|-----|
| A1 | §11-1 양 OS 동일 D+N·스테이지 | T1 양 플랫폼 | 3 | — |
| A2 | §11-2 실패→failed·히스토리 | T2 + S8 | 3 | E-FAIL |
| A3 | §11-3 재시작 요약 ≥2건 | T2 (2회 실패 후) | 3 | E-F6 |
| A4 | §11-4 마일스톤 스케일 | **T4** targetDays=21 (U2: 1~42 전제) | 3 | P-C1 |
| A5 | §11-5 로컬만 안내 | S1·S9 카피 검수 | 3 | — |
| A6 | §11-6 위젯 동기화 | T9 | 4 | E-WDG |
| A7 | §11-7 저장 실패 active | T3 | 3 | E-FAIL-01 |
| A8 | §11-8 미실행 소급 | T5 | 3 | E-TIME-01 |
| A9 | §11-9 시계 뒤로 | T6 | 3 | E-TIME-02 |
| A10 | §11-10 failed CTA | T2 | 3 | E-LIFE-02 |
| — | P-C7 (제안 UX) | T8 (권장) | 3 | P-C7 |

## 기능 ↔ 수용

| 기능 | A* |
|------|-----|
| F1 | A1, A8, A9 |
| F2 | A1 |
| F3 | A4 |
| F5 | A2, A7 |
| F6 | A3 |
| F7 | A5 |
| F9–F10 | A6 |

## DoD (Phase 3)

- [ ] A1~A5, A7~A10 Pass (Android)
- [ ] A1~A5, A7~A10 Pass (iOS)
- [ ] §12 U1·U3·U6 확정 또는 임시 기본 문서화

## DoD (Phase 4)

- [ ] A6 Pass
- [ ] E-NOT-01~03 스모크
