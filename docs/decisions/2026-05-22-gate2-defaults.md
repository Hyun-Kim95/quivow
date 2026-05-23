---
type: doc
project: quivow
doc_lane: decisions
updated_at: 2026-05-22T20:00:00
tags: [docs, decisions, gate2]
status: temp-defaults
---

# Gate 2 임시 기본값 (HUMAN, 2026-05-22)

PRD §12 U1~U11 및 위젯·명언 UI 요구. **구현 기본값**으로 사용. 변경 시 본 문서·`open-issues.md`·PRD §12 동시 갱신.

## U1~U11

| ID | 임시 확정 | 비고 |
|:--:|-----------|------|
| U1 | **Quivow** | 스토어·온보딩 표기 |
| U2 | S1·S6 **1~42일**, `active` 중 **변경 불가**(P-C6) | |
| U3 | **maxStage=42**, `stepDays=1` | **확정** (2026-05-22 HUMAN) · F2·Large 위젯 **42장** 에셋 |
| U4 | 실패 후 **새 Challenge**만(P-C4) | 이어하기 미구현 |
| U5 | **Flutter** | 2026-05-22 확정 |
| U6 | **앱 먼저**(Phase 3), 위젯 **Phase 4** | 크기별 스펙은 아래 **이미 확정** |
| U7 | S2 **명언 우선**, **출처(누가) 필수 표시** | 효과 문구는 마일스톤(S3) 중심 |
| U8 | 알림 기본 **off** | 온보딩에서 opt-in |
| U9 | 광고·후원 **MVP 제외** | |
| U10 | S6 행동 1개 **템플릿 자동 선택**, 변경 가능 | |
| U11 | 실패 메모 **최대 500자** + 입력 제한 | |

## 명언·한 줄 (U7 상세)

| 항목 | 규칙 |
|------|------|
| 데이터 | `quotes.json`: `text` + **`attribution` 필수**(빈 문자열 불가) |
| S2 UI | 본문 + **출처 한 줄**(예: `— {attribution}`) |
| 라이선스 | `license` 필드 유지(PRD §5.3) |
| 폴백 | E-CNT-04: attribution 포함된 기본 1条 |

## 홈 위젯 크기별 (Phase 4, F9·F10)

앱 F2(독소 배출)와 **동일 `stageIndex`·`dayIndex`** 사용. OS별 지원 크기는 플랫폼 가이드에 맞추되 **역할**은 고정.

| 티어 | OS 예시 | 표시 | 비주얼 |
|------|---------|------|--------|
| **Small** | Android 2×2, iOS Small | **D+N**, **남은 일**, `label` | 숫자·미니 진행만. **독소 일러스트 없음** |
| **Large** | Android 4×4+, iOS Large | 위 숫자 + (선택) 한 줄 | **독소 빠지는 실루엣**(앱 F2와 동일 스테이지 에셋) |
| **none/failed/completed** | 모든 크기 | `widgetMessage` 우선 | Small: 문구만; Large: 동결 스테이지 또는 안내 문구 |

| 항목 | 규칙 |
|------|------|
| 갱신 | 앱 DB → `WidgetSnapshot` → 플랫폼별 Small/Large 뷰 |
| 탭 | E-WDG-03 (PRD §10) |
| MVP Phase 3 | 위젯 **미구현**, 스냅샷 필드·에셋 규칙만 계약 |

## 관련 SSOT

- [`api/local-data-contract.md`](../api/local-data-contract.md) §4·§4.1
- [`requirements/content-catalog-outline.md`](../requirements/content-catalog-outline.md) §2
- [`design/design-brief.md`](../design/design-brief.md)
