---
type: doc
project: quivow
doc_lane: hub
updated_at: 2026-05-22T00:00:00
tags: [docs, traceability]
document_set_version: "1.1"
prd_version: "0.4"
last_audit: "2026-05-22"
---

# 문서 추적·정합 매트릭스

초기 문서 세트 v1.0 **교차 점검(1.1)** 결과. SSOT는 PRD; 하위 문서는 PRD와 불일치 시 **PRD 우선**.

## 1. PRD 절 ↔ 산출물

| PRD | 주제 | 1차 문서 | 2차 |
|-----|------|----------|-----|
| §1~2 | 전제·목표 | PRD | `AGENTS.md` |
| §4 F* | 기능 | PRD | `screen-inventory.md` |
| §5, §10 | 정책·엣지 | PRD | `policy-index.md` |
| §6 | 화면 | PRD | `screen-inventory.md`, `design/screen-flow.md` |
| §7 | 스테이지 | PRD | `content-catalog-outline.md` §5 |
| §8 | 데이터 | PRD | `api/local-data-contract.md` |
| §11 | 수용 | PRD | `qa/acceptance-matrix.md`, `qa/test-plan-mvp.md` |
| §12 U* | 미확정 | PRD | `decisions/2026-05-22-open-issues.md` |
| — | 스토어·면책 | PRD §5.3, §5.6 | `legal/disclaimer-and-privacy-outline.md` |
| — | 스택·Phase | PRD §13 | `decisions/2026-05-22-mvp-architecture.md` |
| Gate 2 | 착수 체크 | — | `qa/stage3-entry-checklist.md` |

## 2. 해소한 충돌 (v1.1)

| ID | 충돌 | 해소 |
|----|------|------|
| D-C1 | PRD §5.1 “이어하기 미확정” vs P-C4·U4 임시 “새 시작” | §5.1을 P-C4와 동일 문구로 정렬. U4는 **예외 요청 시에만** 이어하기 검토 |
| D-C2 | `open-issues` U2 “42 고정” vs PRD·S1·E-CNT **1~42** | U2 임시값을 **“1~42 선택, 진행 중 변경 불가”**로 수정 |
| D-C3 | `screen-inventory` “단축 시작” 미정의 | **삭제** → `none`은 S1 온보딩만 (E-LIFE-01) |
| D-C4 | PRD §8.1 vs `local-data-contract` 필드 불일치 | PRD에 `abstinenceDefinition`, `lastCommittedElapsed` 추가 |
| D-C5 | `recordFailure` 3단계에서 F11 취소 vs Phase 3 F11 없음 | 계약에 **Phase 3 no-op** 명시 |
| D-C6 | P-C1 `scaleMilestoneDays` 알고리즘 분산 | `content-catalog-outline` §1.1 + 계약 §3.1에 명시 |
| D-C7 | S6 행동 1개 저장 여부 미정 | MVP **비영구**(세션만). Later `UserSettings.lastRestartActionId` |
| D-C8 | 허브에 `stage3`·`traceability`·`policy-index` 누락 | 허브·AGENTS 갱신 |

## 3. 의도적 미확정 (문서 간 동일)

U1, U3, U5, U6, U7, U8, U9, U10, U11 — `open-issues.md` ↔ PRD §12. 임시 기본값은 표에 **동기화** 유지.

## 4. 빈 항목·Later

| 항목 | 상태 |
|------|------|
| 목업 산출물 경로 | Phase 1 후 `design/mock-assets-index.md` |
| 스토어 최종 문구 | legal 검토 후 |
| `scaleMilestoneDays` 단위 테스트 | Phase 3 |
| 원문 요구 스냅샷 | `requirements/original-request-summary.md` (선택) |

## 5. 문서 세트 버전

| 버전 | 일자 | 요약 |
|------|------|------|
| 1.0 | 2026-05-22 | 초기 세트 작성 |
| 1.1 | 2026-05-22 | 교차 점검·D-C1~8 해소, PRD v0.4 |
