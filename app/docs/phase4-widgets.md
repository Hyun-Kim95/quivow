# Phase 4 — Home Widgets & Notifications

## WidgetSnapshot (Dart, implemented)

- Writer: `lib/widget_bridge/widget_snapshot_writer.dart`
- Android key: `quivow_widget_snapshot_v1` (SharedPreferences; migrate to DataStore in native)
- iOS: App Group `group.com.quivow.app`, file `widget_snapshot_v1.json`

## Native extensions (to implement)

### Android — Glance Small/Large

- Read JSON from `quivow_widget_snapshot_v1`
- **Small:** `label`, `dayIndex`, `remainingDays`, `widgetMessage` only
- **Large:** above + `assets/stages/stage_{NN}.webp` via Flutter asset bundle copy or synced file

### iOS — WidgetKit

- App Group container, `widget_snapshot_v1.json`
- Same field rules as [`local-data-contract.md`](../../docs/api/local-data-contract.md) §4.1

## F11 Notifications

- `NotificationService` — opt-in (U8 default off)
- Schedule/cancel hooks from `recordFailure` / `refreshProgressOnForeground` when enabled
