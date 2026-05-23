---
type: doc
project: quivow
doc_lane: requirements
updated_at: 2026-05-22T00:00:00
tags: [docs, requirements, policy]
prd_version: "0.4"
---

# 정책·엣지 색인

구현·QA용 빠른 참조. **SSOT:** PRD `quivow-42day-abstinence-prd.md`.

## 정책 정합 (P-C)

| ID | 한 줄 |
|----|--------|
| P-C1 | 마일스톤 일자 = `targetDays` 스케일 |
| P-C2 | `maxStage`(U3), `stepDays=ceil(targetDays/maxStage)` |
| P-C3 | 위젯 전 F9·F10 → 일상 UI는 S2 |
| P-C4 | 실패 후 재시작 = **새 Challenge**, 0일부터 |
| P-C5 | F6 요약: 기기 전체 실패 ≥2건 |
| P-C6 | `active` 중 `targetDays` 변경 불가 |
| P-C7 | 연속 실패 3회 → 목표 일수 다운 **제안**(선택) |

## §5.6 핵심

- `active` 1개 · 실패 되돌리기 없음 · 조기 완료 없음
- 로컬 자정 · 만 17세+ · S5+S9 위기 링크
- S5·S6·실패 직후 S7 광고 금지

## 엣지 그룹 (§10)

| 그룹 | 대표 |
|------|------|
| E-TIME | 미실행 소급, 시계 뒤로 감소 금지 |
| E-LIFE | failed 시 실패 CTA off |
| E-FAIL | 저장 실패 → active |
| E-STOR | 읽기 실패 시 온보딩 강제 금지 |
| E-WDG | 앱=SoT, 포그라운드 동기화 |

## 수용 필수 (§11)

A7 저장 실패 · A8 소급 · A9 시계 · A10 failed CTA — `qa/acceptance-matrix.md`
