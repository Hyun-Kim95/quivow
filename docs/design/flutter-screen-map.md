---
type: doc
project: quivow
doc_lane: design
updated_at: 2026-05-22
tags: [docs, design, flutter]
---

# Flutter 화면 맵 (Stitch SSOT)

| PRD | Stitch screenId | 라우트 | `app/lib` 경로 |
|-----|-----------------|--------|----------------|
| S0 | `934e613f…` | `/splash` | `features/splash/splash_screen.dart` |
| S1 | `9f90ebc5…` | `/onboarding` | `features/onboarding/onboarding_screen.dart` |
| S2 | `dce4dae5…` 등 | `/home` | `features/home/home_screen.dart` |
| S3 | `9e39063f…` | `/milestones` | `features/milestones/milestones_screen.dart` |
| S5 | `f32f…` | `/failure` | `features/failure/failure_screen.dart` |
| S6 | `8f20…` | `/restart` | `features/restart/restart_screen.dart` |
| S7 | `64e12ae3…` | `/complete` | `features/complete/complete_screen.dart` |
| S8 | `274b…` | `/history` | `features/history/history_screen.dart` |
| S9 | `c6f3…` | `/settings` | `features/settings/settings_screen.dart` |
| Shell | 탭 4개 | StatefulShell | `features/shell/quivow_tab_shell.dart` |

## 공통·F2

| 구성 | 경로 |
|------|------|
| Tranquil Path 테마 | `core/theme/app_theme.dart` |
| UI 기준선(간격/라운드/비율) | `core/ui_baseline.dart` |
| F2 비주얼 | `widgets/toxin_stage_visual.dart` |
| F2 에셋 정책(SSOT+폴백) | `assets/stages/stages_manifest.json`, `tool/generate_stage_assets.dart` |
| 명언+출처 | `widgets/quote_card.dart` |
| 탭 Shell | `features/shell/quivow_tab_shell.dart` |

## Phase 4

| 구성 | 경로 |
|------|------|
| WidgetSnapshot | `widget_bridge/widget_snapshot.dart` |
| 스냅샷 쓰기 | `widget_bridge/widget_snapshot_writer.dart` |
| 알림 F11 | `features/notifications/notification_service.dart` |

전체 Stitch ID: [`stitch-screens.json`](stitch-screens.json)
