---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T00:00:00
tags: [docs, design, stitch, tokens]
---

# Stitch 디자인 시스템 — Tranquil Path

Stitch 프로젝트 `3628080733028082068` 생성 시 자동 적용. Gate 2·Flutter 테마 이관 참고.

## 색상 (요약)

| 역할 | HEX |
|------|-----|
| Primary Teal | `#2d7d8e` |
| Secondary Mint | `#b9e2d5` |
| Tertiary / 실패 포인트 | `#d98c7a` |
| Background | `#fbf9f6` |
| Surface neutral | `#f2f0ed` |

## 타이포

- **Noto Sans** — headline 28~32px, body 16~18px

## 형태·간격

- corner: 16px (lg), 버튼 pill
- padding: 24px horizontal, 8px grid

## 컴포넌트 가이드 (Stitch)

- 카드: white on warm gray, ambient shadow
- 입력: soft well, focus 2px teal
- 실패: Gentle Terracotta, 공격적 red 지양

전체 `designMd`는 `stitch-export/screens-fetch.json` 내 `designSystem` 필드 참고.

## 자체안과 비교

| | 자체 mock-internal | Stitch |
|--|------------------|--------|
| Primary | `#2d8c7a` | `#2d7d8e` |
| 폰트 | 시스템 산세리프 | Noto Sans |
| 톤 | 동일(차분·응원) | 동일 + 시스템 문서화 |

선택 후 **한 팔레트로 통합** (65-design-gate).
