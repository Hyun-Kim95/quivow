---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T00:00:00
tags: [docs, design, brief]
prd_ref: requirements/quivow-42day-abstinence-prd.md
---

# 디자인 브리프 (목업 전)

Phase 1 이중 목업(자체 + Stitch) 입력용. 선택 전 **확정 색·폰트 수치는 목업 단계**.

## 1. 제품 톤

| 축 | 방향 |
|----|------|
| 감정 | 차분·응원·**비난 없음** |
| 비주얼 메타포 | **독소가 차 있다가 빠져나감** → 맑은 실루엣(Stitch·목업 SSOT) |
| 정보 | 짧은 한 줄 + 필요 시 상세(S3) |
| 실패 | 기록·다음 행동, 점수·랭킹·빨간 경고 남용 금지 |

## 2. 핵심 UI 블록

### S2 홈

- **히어로**: 스테이지 일러스트/이미지 (접근성: `D+12, 42일 중 12일째` 텍스트)
- **숫자**: D+N, 남은 N일
- **한 줄**: **명언** + **출처(누가)** 한 줄 필수 (예: `— 윈스턴 처칠`)
- **CTA**: 실패 기록(secondary 톤), 재시작(primary, `failed`만)

### S5 실패

- 확인 → 선택 입력 → 저장
- 하단 고정: **도움말·응급 링크**

### S6 재시작

- 패턴 한 줄 카드
- 행동 1개 칩/라디오

## 3. 비주얼·스테이지

- U3 **확정**: **42단계** · `assets/stages/` **42장** (앱 F2 + Large 위젯)
- 라이트 **필수**, 다크: 시스템 연동 + 동일 실루엣 톤 조정
- 폴백 에셋 1장

## 4. 상태 UI (목업 필수)

각 화면 `requirements/screen-inventory.md`의 로딩·빈·오류·권한 프레임 포함.

- 로딩: 스켈레톤 또는 스피너(히어로 영역)
- 오류: 인라인 배너 + 재시도
- `failed` 홈: 실패 버튼 **disabled** 시각 명확

## 5. 접근성·반응형

- 터치 타깃 44pt+
- 아이콘만 버튼 금지
- 대비 WCAG 4.5:1 목표
- 폰 세로 기준; 태블릿은 Later

## 6. 목업 산출물 체크

- [x] S0~S9 — **Stitch** [`stitch-preview.html`](./stitch-preview.html) (선택안 SSOT, 2026-05-22)
- [x] 동일 범위 — 자체 `mock-internal` (참고용)
- [x] S2, S5, S6 — **Stitch** (추가 화면 generate 가능)
- [x] 라이트 + 다크 1세트 이상 — 자체 토글
- [x] 실패·재시작 흐름 연결
- [ ] (Phase 4) W1 — **Small**: D+N·남은 일 숫자만 / **Large**: 독소 배출 실루엣 (`gate2-defaults`)

## 7. Stitch·자체 트랙

- 동일 화면 ID(S0~S9)로 비교
- PRD §12 U1~U3·U6 반영 전제 라벨 표기
