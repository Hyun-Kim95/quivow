# mock-internal (자체 디자인안)

PRD·`docs/design/design-brief.md` 기준 **정적 목업**. 기능·API 연결 없음.

## 보기

브라우저에서 `index.html` 열기:

```text
d:\cursor\quivow\mock-internal\index.html
```

또는 로컬 서버:

```powershell
cd d:\cursor\quivow\mock-internal
npx -y serve .
```

## 포함 화면

| ID | 화면 |
|----|------|
| S1 | 온보딩 |
| S2 | active / failed / none |
| S3 | 마일스톤 |
| S5 | 실패 기록 |
| S6 | 재시작 |
| S7 | 완료 |
| S8 | 히스토리 |
| S9 | 설정 |
| S0 | 로딩(스켈레톤) |

사이드바에서 **로딩·오류 배너** 토글 가능. **다크 모드** 지원.

## F2 — 독소가 빠져나가는 나 (목업)

- 연출: 몸속 **독소(보라·올리브 톤)** 가 차 있다가, 날이 지날수록 **아래로 배출**되며 맑은 실루엣이 드러남.
- 사이드바 **「진행 일수 (독소 배출 데모)」** 슬라이더(0~42). **★ 비주얼 스테이지**에서 D+0 vs D+42 비교 권장.
- 구현: `js/clean-self-visual.js`, `css/clean-self.css` (최종 앱은 일러스트/스테이지 이미지 권장).

## 비교

Stitch안: [`docs/design/stitch-track.md`](../docs/design/stitch-track.md)
