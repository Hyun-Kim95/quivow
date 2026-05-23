---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T00:00:00
tags: [docs, design, flow]
---

# 화면 흐름 (Screen Flow)

## 앱 진입

```mermaid
flowchart TD
  S0[S0 스플래시]
  S0 -->|최초| S1[S1 온보딩]
  S0 -->|기존| ROUTE{챌린지 상태}
  S1 -->|시작| S2A[S2 active]
  ROUTE -->|active| S2A
  ROUTE -->|failed| S2F[S2 failed]
  ROUTE -->|none| S2N[S2 none]
  ROUTE -->|completed 직후| S2C[S2 completed]
```

## 일상·실패·재시작

```mermaid
flowchart LR
  S2A[S2 active]
  S3[S3 마일스톤]
  S5[S5 실패 기록]
  S6[S6 재시작]
  S7[S7 완료]
  S2A --> S3
  S2A -->|실패 CTA| S5
  S5 -->|저장 OK| S2F[S2 failed]
  S5 -->|안내| S6
  S2F --> S6
  S6 -->|새 챌린지| S2A
  S2A -->|targetDays 달성| S7
  S7 -->|새 챌린지| S6
```

## 설정·히스토리

```mermaid
flowchart TD
  S2[S2]
  S8[S8 히스토리]
  S9[S9 설정]
  S2 --> S8
  S2 --> S9
  S9 -->|데이터 삭제| S1
```

## 위젯 딥링크 (Phase 4)

| widget status | 대상 |
|---------------|------|
| active | S2 |
| failed | S6 |
| none | S2 시작 CTA |
| completed | S7 |

## 네비게이션 원칙 (Stitch SSOT)

- 하단 탭 **4개**: **홈**(S2) · **이정표**(S3) · **기록**(S8) · **설정**(S9)
- S5·S6: 탭 밖 **풀스크린** (홈 CTA·실패 플로우)
- S1·S7: 온보딩·완료는 Shell 밖
- `failed`에서 실패 기록 경로 **차단** (E-LIFE-02)
- S5·S6·S7: **광고 없음**
