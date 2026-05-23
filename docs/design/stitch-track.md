---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22T18:00:00
tags: [docs, design, stitch]
status: complete-mockup-set
---

# Stitch 트랙 (2B) — Quivow

CLI: `stitch-design-cli` · 인증: `C:\Users\User\.cursor\mcp.json` → `mcpServers.stitch.env.STITCH_API_KEY` (**레포에 키 저장 금지**)

## 프로젝트

| 항목 | 값 |
|------|-----|
| projectId | `3628080733028082068` |
| title | Quivow 42-day abstinence |
| designSystem | **Tranquil Path** |
| primary | `#2d7d8e` · 실패 `#d98c7a` |

**미리보기:** [`stitch-preview.html`](./stitch-preview.html) · **ID 목록:** [`stitch-screens.json`](./stitch-screens.json)

## PRD 화면 매핑 (전체)

| PRD | screenId | 비고 |
|-----|----------|------|
| S0 | `934e613477dc463787c06608625630f6` | 스플래시 |
| S1 | `9f90ebc5fcf94c2e9df0e9c9a8ec0b89` | 온보딩 |
| S2 active D+0 | `1f5e5db64de044e880b27d65c1cacab0` | |
| S2 active D+12 | `dce4dae5ab614c3fa80badd8ea9204a6` | **기본** |
| S2 active D+42 | `9ed6cfdc2e9e4f59bfb3f5746e1f447a` | 완료 직후 홈 |
| S2 failed | `022cce9c2eec42fd8d0f1dc723021c40` | 독소 히어로 동결 |
| S2 none | `d73fad4e98784355a1f4c67b2a51df78` | 빈 상태 |
| S2 dark | `e9d4d51d075c4698b84d854fcec5a0d6` | D+12 variant |
| S3 | `9e39063fd3b541f4b619b5d834180bf9` | 마일스톤 |
| S5 | `f32f2809a4e24760b1219972bd7a1c78` | 실패 기록 |
| S6 | `8f206f7d72244d9b9bebfb3ca4ce8bc5` | 재시작 |
| S7 | `64e12ae3968347808c5dda238a707acf` | 완료 축하 |
| S8 | `274b089dbc31482bb7a7442f1921373f` | 히스토리 |
| S9 | `c6f3d591911b42418afc20729dd50fe1` | 설정 |

### F2 히어로 에셋

| 일차 | screenId |
|------|----------|
| D+0 | `ce51482913654e0d9f585d595e0bf8bb` |
| D+12 | `ce072a8db1be4cc9b6edfc84f42db676` |
| D+42 | `10f7d2a0884c42f5ae26948e70de4e61` |

### 구버전 (미사용)

`4a4866842b454bbc974c63690eeb0fc7`, `d5c064f896ba4574a4056f3bb8955495`

## 미포함·선택

| PRD | 상태 |
|-----|------|
| S4 명언 상세 | MVP 생략 가능(U7) — S2 인라인으로 대체 |
| S5/S6 독소 히어로 | 기존 화면 유지 — 톤만 Tranquil Path 일치 |

## CLI — 일괄 스크린샷 URL

```powershell
$cfg = Get-Content "$env:USERPROFILE\.cursor\mcp.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$env:STITCH_API_KEY = $cfg.mcpServers.stitch.env.STITCH_API_KEY
$ids = @(
  "934e613477dc463787c06608625630f6","9f90ebc5fcf94c2e9df0e9c9a8ec0b89",
  "1f5e5db64de044e880b27d65c1cacab0","dce4dae5ab614c3fa80badd8ea9204a6",
  "9ed6cfdc2e9e4f59bfb3f5746e1f447a","022cce9c2eec42fd8d0f1dc723021c40",
  "d73fad4e98784355a1f4c67b2a51df78","e9d4d51d075c4698b84d854fcec5a0d6",
  "9e39063fd3b541f4b619b5d834180bf9","f32f2809a4e24760b1219972bd7a1c78",
  "8f206f7d72244d9b9bebfb3ca4ce8bc5","64e12ae3968347808c5dda238a707acf",
  "274b089dbc31482bb7a7442f1921373f","c6f3d591911b42418afc20729dd50fe1"
)
npx -y stitch-design-cli@0.1.3 screen get --project-id 3628080733028082068 `
  --screen-id $ids --include-image --json
```

## 산출물

| 경로 | 설명 |
|------|------|
| `stitch-export/gen-*.json` | 2026-05-22 generate 로그 (gitignore) |
| `stitch-preview.html` | 전체 미리보기 |
| `stitch-design-system.md` | 토큰 요약 |

## 알려진 제한

- Stitch title·일부 한글 UI 인코딩 깨짐 가능 → **스크린샷** 기준 검토
- HTML download URL 만료 가능
