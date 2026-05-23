# Quivow App (Flutter)

42일 금주 챌린지 MVP — 로컬 Drift DB, Stitch Tranquil Path UI.

## 실행

```bash
cd app
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run tool/create_stage_placeholders.dart   # optional: 42× WebP placeholders
flutter run
```

## 구조

- `lib/domain/` — 경과일·stageIndex·마일스톤 스케일
- `lib/data/` — Drift + Repository
- `lib/features/` — S0~S9 화면
- `lib/widget_bridge/` — WidgetSnapshot (Phase 4 네이티브 위젯용)
- `assets/content/` — quotes, milestones, restart-actions
- `assets/stages/` — F2 `stage_00.webp` … `stage_41.webp`

## 디자인 SSOT

- [`docs/design/stitch-preview.html`](../docs/design/stitch-preview.html)
- [`docs/design/flutter-screen-map.md`](../docs/design/flutter-screen-map.md)
- 42장 에셋 배치: [`scripts/stitch-batch-stages.ps1`](../scripts/stitch-batch-stages.ps1)

## 테스트

```bash
flutter test
flutter analyze
```
