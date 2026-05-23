---
type: doc
project: quivow
doc_lane: api
updated_at: 2026-05-22T00:00:00
tags: [docs, api, contract]
status: gate2-temp-defaults
prd_version: "0.4"
---

# 로컬 데이터·위젯 계약 (초안)

Gate 2에서 필드·버전·오류 코드를 확정한다. 앱 = Source of Truth.

## 1. 저장소

| 저장소 | 용도 | 플랫폼 |
|--------|------|--------|
| App DB | Challenge, FailureEvent, UserSettings | SQLite/Drift 등 |
| Shared prefs / App Group | WidgetSnapshot JSON | Android DataStore · iOS App Group |

## 2. 엔티티

### Challenge

| 필드 | 타입 | 필수 | 설명 |
|------|------|:----:|------|
| id | UUID string | ✓ | |
| startAt | ISO8601 local | ✓ | 챌린지 시작 시각 |
| targetDays | int | ✓ | 1~42 (U2 확장 전) |
| status | enum | ✓ | `active` \| `completed` \| `failed` |
| endedAt | ISO8601 \| null | | 종료 시각 |
| abstinenceDefinition | string | ✓ | 사용자 확인 문구 스냅샷 |
| lastCommittedElapsed | int | ✓ | 마지막 커밋 경과 일(E-TIME-02). `active` 갱신 시 갱신 |

**불변:** `active`일 때 `targetDays` 변경 불가 (P-C6).

### FailureEvent

| 필드 | 타입 | 필수 |
|------|------|:----:|
| id | UUID | ✓ |
| challengeId | UUID | ✓ |
| at | ISO8601 | ✓ |
| tags | string[] | |
| note | string | | max **500** (U11 확정, 입력 제한) |
| stressLevel | int 1~5 | |

### UserSettings

| 필드 | 타입 | 기본값 |
|------|------|--------|
| targetDaysDefault | int | 42 |
| notificationsEnabled | bool | **false** (U8 temp) |
| theme | `system` \| `light` \| `dark` | `system` |
| schemaVersion | int | 1 |
| hasOnboarded | bool | false |

## 3. 파생 값 (서버 없음)

```text
elapsedDays = max(0, floor(localDate(now) - localDate(startAt)))  // active만 증가, §10 E-TIME
storedElapsed = challenge.lastCommittedElapsed  // E-TIME-02: max(stored, elapsedDays)
stepDays = ceil(targetDays / maxStage)
stageIndex = min(floor(storedElapsed / stepDays), maxStage)
remainingDays = max(0, targetDays - storedElapsed)
dayIndex = storedElapsed
label = "D+" + dayIndex
```

`maxStage`: **42** (U3 확정). `stepDays = ceil(targetDays / maxStage)`.

### 3.0 인덱스 규칙 (구현 고정)

| 필드 | 규칙 |
|------|------|
| `dayIndex` | `storedElapsed` (D+N, N=0 시작) |
| `stageIndex` | `min(floor(dayIndex / stepDays), maxStage)` — **0-based** |
| F2 에셋 파일 | `assets/stages/stage_{NN}.webp` — **NN = 00..41** (42장). `stageIndex >= 42` → `stage_41.webp` |
| `maxStage` 의미 | 단계 **개수** 42; `dayIndex` 42일째는 에셋 41(맑음) 사용 |

### 3.2 S2 오늘 한 줄 (U7)

`getDailyLine(challenge, date)` → 명언 1件:

```json
{
  "type": "quote",
  "text": "…",
  "attribution": "…",
  "quoteId": "q001"
}
```

- **`attribution` 필수** — UI에 반드시 표시(예: `— {attribution}`). 빈 값이면 다음 명언 또는 E-CNT-04 폴백.
- 효과 문구는 S3 마일스톤 전용(F3); S2 기본은 명언.

### 3.1 `scaleMilestoneDays(targetDays)`

`requirements/content-catalog-outline.md` §1.1과 **동일 알고리즘**. S3·F3 조회 키.

## 4. WidgetSnapshot (공유 JSON)

```json
{
  "schemaVersion": 1,
  "updatedAt": "2026-05-22T09:00:00+09:00",
  "challengeId": "uuid-or-null",
  "status": "active",
  "dayIndex": 12,
  "targetDays": 42,
  "stageIndex": 12,
  "remainingDays": 30,
  "label": "D+12",
  "widgetMessage": null
}
```

| status | widgetMessage 예시 |
|--------|-------------------|
| active | null |
| failed | "다시 시작하기" |
| completed | "완료했어요" |
| none | "챌린지를 시작해 보세요" |

### 4.1 위젯 크기별 표시 (Phase 4, F9·F10)

[`decisions/2026-05-22-gate2-defaults.md`](../decisions/2026-05-22-gate2-defaults.md). 동일 `WidgetSnapshot`을 읽고 **뷰 티어**만 다름.

| 티어 | 필수 표시 | 비주얼 에셋 |
|------|-----------|-------------|
| **small** | `label`, `dayIndex`, `remainingDays`, `status` | 없음(숫자·짧은 문구만) |
| **large** | small 필드 + (active 시) `stageIndex` | `assets/stages/stage_{NN}.webp` (NN=00..41) |

### 4.2 공유 저장소 키 (Phase 4)

| 플랫폼 | 키 |
|--------|-----|
| Android | `quivow_widget_snapshot_v1` (DataStore / SharedPreferences) |
| iOS | App Group `group.com.quivow.app` · 파일 `widget_snapshot_v1.json` |

- `failed`/`completed`/`none`: large도 `widgetMessage`·동결 `stageIndex` 또는 텍스트-only.
- 명언·`attribution`: **위젯에 넣지 않음**(공간·가독성). 앱 S2 전용.

## 5. 트랜잭션: `recordFailure`

**입력:** `challengeId`, `FailureEvent` payload

**성공 시 (원자):**

1. Insert FailureEvent
2. Update Challenge → `failed`, `endedAt=now`
3. Cancel notifications (F11) — **Phase 3: no-op**(F11 미구현). Phase 4부터 실행.
4. Write WidgetSnapshot — Phase 3: 앱 DB만; 위젯 쓰기 Phase 4.
5. Commit

**실패 시:** 롤백, Challenge remains `active` (§11-7, E-FAIL-01).

## 6. 트랜잭션: `startNewChallenge`

**입력:** `targetDays`, `abstinenceDefinition`

**전제:** no other `active` (또는 자동 수리 §8.4).

**성공:** new Challenge `active`, WidgetSnapshot 갱신.

## 7. `refreshProgressOnForeground`

**when:** 앱 포그라운드, `Challenge.status=active`

1. `elapsedDays` 계산 (§3, E-TIME-01~03)
2. `lastCommittedElapsed = max(stored, elapsed)`
3. `elapsedDays >= targetDays` → `completed`, `endedAt=now` (E-TIME-05)
4. WidgetSnapshot 갱신(Phase 4)
5. Commit

## 8. S6 행동 1개 (MVP)

- 사용자 선택 행동 템플릿 ID: **세션·UI 상태만**, DB 영구 저장 **없음**(D-C7). Later: `UserSettings.lastRestartActionId`.

## 9. 오류 코드 (로컬)

| code | HTTP 대응 | 설명 | UX |
|------|-----------|------|-----|
| `STORAGE_READ_FAILED` | — | DB open/read | E-STOR-01 |
| `STORAGE_WRITE_FAILED` | — | commit fail | 재시도, 롤백 |
| `STORAGE_FULL` | — | disk | E-STOR-02 |
| `VALIDATION_TARGET_DAYS` | — | not in 1..42 | 인라인 |
| `CHALLENGE_NOT_ACTIVE` | — | idempotent fail tap | 무시 |
| `MIGRATION_FAILED` | — | schema | E-STOR-05 |

MVP는 네트워크 오류 코드 없음.

## 10. F6 `buildRestartSummary(events[])`

- 입력: 최근 5건 `FailureEvent` (기기 전체)
- 출력: `{ summaryLine: string | null, suggestedActionId: string }`
- `events.length < 2` → `summaryLine: null`

## 11. 스키마 버전

| version | 변경 |
|---------|------|
| 1 | 초기 |

마이그레이션 실패 정책: PRD §8.4, E-STOR-05.

## 12. Gate 2 체크리스트

- [x] `maxStage=42`·에셋 경로 `assets/stages/{0..41}` 또는 `{1..42}` (U3 확정, 구현 시 0/1-based 통일)
- [x] `notificationsEnabled` 기본 false (U8)
- [x] note max 500 (U11)
- [x] 명언 `attribution` 필수·S2 표시 (U7)
- [x] 위젯 small/large 역할 분리 (U6)
- [ ] Android·iOS shared key·App Group 이름 구현 시 고정
