---
type: doc
project: quivow
doc_lane: qa
updated_at: 2026-05-22T00:00:00
tags: [docs, qa, test-plan]
prd_version: "0.4"
---

# 테스트 계획 — MVP

## 1. 범위

| Phase | 포함 | 제외 |
|-------|------|------|
| 3 (F1–F8) | S0~S9, 로컬 DB, 엣지 §10 | 위젯, 푸시 |
| 4 (F9–F11) | W1, 알림, 스냅샷 동기화 | 서버, 결제 |

플랫폼: Android·iOS **각각** 동일 시나리오.

## 2. 우선순위

| P | 영역 |
|---|------|
| P0 | 챌린지 시작·일수·완료·실패·재시작 |
| P0 | 실패 저장 트랜잭션 (E-FAIL-01) |
| P0 | E-TIME-01, E-TIME-02 |
| P1 | 마일스톤 스케일 (P-C1) |
| P1 | F6 요약 0/1/2+건 |
| P1 | S8 히스토리·S9 삭제 |
| P2 | 다크모드·접근성 스모크 |
| P2 | Phase 4 위젯·알림 |

## 3. 시나리오 (수동)

### T1 — 해피패스 42일

1. S1 시작, targetDays=42
2. (시뮬) 일자 전진 또는 대기
3. D+42 도달 → `completed`, S7

### T2 — 실패·재시작

1. S2 → S5 → 저장
2. S2 `failed`, 실패 CTA 비활성
3. S6 → 새 챌린지 → S2 `active` D+0

### T3 — 저장 실패

1. 저장소 mock 실패
2. S5 후仍 `active`, 재시도 성공

### T4 — 마일스톤 스케일 (P-C1)

1. S1 `targetDays=21` 시작
2. D+7 도달 시 scaled 마일스톤 해제 일자가 42일 기준 7일과 **비례**함 (`content-catalog-outline` §1.1)
3. A4

### T5 — 미실행 소급

1. active 상태에서 날짜 +3일 (개발자 메뉴 또는 시계)
2. 포그라운드 → D+3, 마일스톤 해제 반영

### T6 — 시계 뒤로

1. elapsed 10 → 시계 -2일 →仍 ≥10

### T7 — 동시 active 수리

1. DB에 active 2건 주입
2. 앱 기동 → 1건만 active

### T8 — 연속 실패 3회 제안 (P-C7)

1. 실패→재시작 3회 반복
2. 4번째 S6에서 목표 일수 다운 제안 노출, 거부 시 유지

### T9 — Phase 4 위젯

1. 앱 D+5 → 위젯 동일 label/stageIndex
2. failed → widgetMessage + S6 딥링크

## 4. 자동화 (권장 Later)

- `elapsedDays`, `stageIndex` 단위 테스트
- `recordFailure` 롤백 통합 테스트

## 5. 회귀

- PRD §11 수용 항목 전체: `acceptance-matrix.md`
- 정책 변경 시 §10 E-* 재실행

## 6. 출시 전

- `legal/disclaimer-and-privacy-outline.md` 문구 앱 반영
- 스토어 스크린샷 S2·S7

## 7. P2 스모크 (구현 후 수동)

| 항목 | 확인 |
|------|------|
| 접근성 | 주요 CTA `Semantics`·탭 라벨 |
| 반응형 | 360dp ListView overflow 없음 |
| S0 E-STOR-01 | 부트스트랩 실패 시 재시도 2회 + 버튼 |
| 디버그 +N일 | 설정 개발자 메뉴(kDebugMode) |
| 테마 | 설정 light/dark/system 전환 |

**결과 메모:** (릴리즈 전 기입)
