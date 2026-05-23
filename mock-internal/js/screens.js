/** @typedef {{ id: string; label: string; badge: string; render: () => string }} ScreenDef */

/** @type {ScreenDef[]} */
const SCREENS = [
  {
    id: "s1",
    label: "S1 온보딩",
    badge: "S1",
    render: () => `
      <div class="screen-panel active">
        <h2 style="margin:0 0 8px;font-size:1.25rem">42일, 함께 지켜볼게요</h2>
        <p style="color:var(--text-muted);font-size:0.85rem;margin:0 0 20px">의료 서비스가 아닌 동기 부여 도구입니다. 만 17세 이상.</p>
        <div class="form-group">
          <label>목표 일수</label>
          <select><option selected>42일</option><option>21일</option><option>30일</option></select>
        </div>
        <div class="form-group">
          <label>금주 범위</label>
          <input type="text" value="모든 알코올 음료" readonly />
        </div>
        <p style="font-size:0.75rem;color:var(--text-muted)">데이터는 이 기기에만 저장됩니다.</p>
        <button type="button" class="btn btn-primary">챌린지 시작</button>
        <a href="#" class="crisis-link">면책 · 개인정보 · 도움말</a>
      </div>`,
  },
  {
    id: "s2-active",
    label: "S2 홈 · 진행",
    badge: "S2 · active",
    render: () => {
      const day = typeof window.__quivowDay === "number" ? window.__quivowDay : 12;
      return `
      <div class="screen-panel active">
        ${renderCleanSelfVisual(day, 42)}
        <div class="stats-row">
          <div class="stat-card"><div class="label">오늘</div><div class="value">D+${day}</div></div>
          <div class="stat-card"><div class="label">남은 일</div><div class="value">${42 - day}</div></div>
        </div>
        <div class="quote-card">
          <p style="margin:0">“작은 기록이 큰 변화의 시작이에요.”</p>
          <p style="margin:6px 0 0;font-size:0.75rem;color:var(--text-muted)">— 예시 인물 (출처)</p>
        </div>
        <button type="button" class="btn btn-secondary">실패 기록하기</button>
        <button type="button" class="btn btn-ghost">마일스톤 보기</button>
      </div>`;
    },
  },
  {
    id: "s2-failed",
    label: "S2 홈 · 실패 후",
    badge: "S2 · failed",
    render: () => {
      const day = typeof window.__quivowDay === "number" ? window.__quivowDay : 12;
      return `
      <div class="screen-panel active">
        <div class="banner banner-warn">기록이 남았어요. 다음 시도가 더 쉬워질 수 있어요.</div>
        ${renderCleanSelfVisual(day, 42)}
        <div class="stats-row">
          <div class="stat-card"><div class="label">상태</div><div class="value" style="font-size:1rem">일시 중단</div></div>
          <div class="stat-card"><div class="label">이전 진행</div><div class="value">D+${day}</div></div>
        </div>
        <button type="button" class="btn btn-secondary" disabled>실패 기록하기</button>
        <button type="button" class="btn btn-primary">재시작하기</button>
      </div>`;
    },
  },
  {
    id: "s2-none",
    label: "S2 · 챌린지 없음",
    badge: "S2 · none",
    render: () => `
      <div class="screen-panel active">
        <div class="empty-state">
          <p style="font-size:2rem;margin:0">○</p>
          <p>아직 진행 중인 챌린지가 없어요.</p>
          <button type="button" class="btn btn-primary" style="margin-top:16px">챌린지 시작</button>
        </div>
      </div>`,
  },
  {
    id: "s3",
    label: "S3 마일스톤",
    badge: "S3",
    render: () => `
      <div class="screen-panel active">
        <p style="font-size:0.8rem;color:var(--text-muted);margin-top:0">개인차가 있을 수 있어요.</p>
        <div class="milestone-list">
          <div class="milestone-item"><span class="day">D+7</span><div><strong>1주</strong><p style="margin:4px 0 0;font-size:0.8rem;color:var(--text-muted)">수면 리듬이 나아질 수 있어요.</p></div></div>
          <div class="milestone-item locked"><span class="day">D+14</span><div><strong>2주</strong><p style="margin:4px 0 0;font-size:0.8rem">도달 시 열립니다.</p></div></div>
          <div class="milestone-item locked"><span class="day">D+21</span><div><strong>3주</strong></div></div>
        </div>
      </div>`,
  },
  {
    id: "s5",
    label: "S5 실패 기록",
    badge: "S5",
    render: () => `
      <div class="screen-panel active">
        <p style="margin-top:0">괜찮아요. 기록만 남겨 두면 다음에 도움이 돼요.</p>
        <div class="form-group">
          <label>상황 (선택)</label>
          <div class="chips">
            <span class="chip">외식·모임</span>
            <span class="chip selected">스트레스</span>
            <span class="chip">혼자</span>
          </div>
        </div>
        <div class="form-group">
          <label>메모 (선택)</label>
          <textarea rows="2" placeholder="짧게 남겨도 돼요"></textarea>
        </div>
        <button type="button" class="btn btn-primary">기록하고 저장</button>
        <button type="button" class="btn btn-ghost">취소</button>
        <a href="#" class="crisis-link">위기 · 상담 · 응급 안내</a>
      </div>`,
  },
  {
    id: "s6",
    label: "S6 재시작",
    badge: "S6",
    render: () => `
      <div class="screen-panel active">
        <div class="quote-card" style="border-color:var(--accent)">
          <strong>패턴</strong><br />최근 실패는 금요일 저녁, 스트레스가 높았어요.
        </div>
        <p style="font-size:0.85rem;color:var(--text-muted)">이번 주 시도할 행동 1가지</p>
        <div class="chips">
          <span class="chip selected">금요일 18시 알림</span>
          <span class="chip">대체 음료 준비</span>
        </div>
        <button type="button" class="btn btn-primary">새 챌린지 시작</button>
      </div>`,
  },
  {
    id: "s7",
    label: "S7 완료",
    badge: "S7",
    render: () => `
      <div class="screen-panel active">
        <div class="banner banner-info">42일을 해냈어요!</div>
        ${renderCleanSelfVisual(42, 42)}
        <div class="stats-row">
          <div class="stat-card"><div class="label">완료</div><div class="value">42일</div></div>
          <div class="stat-card"><div class="label">실패 기록</div><div class="value">1</div></div>
        </div>
        <button type="button" class="btn btn-primary">새 챌린지</button>
      </div>`,
  },
  {
    id: "s8",
    label: "S8 히스토리",
    badge: "S8",
    render: () => `
      <div class="screen-panel active">
        <div class="milestone-list">
          <div class="milestone-item"><span class="day">5/10</span><div><strong>실패</strong><p style="margin:4px 0 0;font-size:0.8rem;color:var(--text-muted)">D+12 · 스트레스</p></div></div>
          <div class="milestone-item"><span class="day">4/20</span><div><strong>시작</strong><p style="margin:4px 0 0;font-size:0.8rem;color:var(--text-muted)">42일 챌린지</p></div></div>
        </div>
      </div>`,
  },
  {
    id: "s9",
    label: "S9 설정",
    badge: "S9",
    render: () => `
      <div class="screen-panel active">
        <div class="form-group"><label>알림</label><select><option>끔</option><option>켬</option></select></div>
        <div class="form-group"><label>테마</label><select><option>시스템</option><option>라이트</option><option>다크</option></select></div>
        <button type="button" class="btn btn-secondary">데이터 전체 삭제</button>
        <a href="#" class="crisis-link">면책 · 개인정보 · 도움말</a>
      </div>`,
  },
  {
    id: "s0",
    label: "S0 로딩/오류",
    badge: "S0",
    render: () => `
      <div class="screen-panel active">
        <div class="skeleton" style="margin-bottom:16px"></div>
        <p style="text-align:center;color:var(--text-muted);font-size:0.85rem">데이터 불러오는 중…</p>
      </div>`,
  },
];

if (typeof STAGE_DEMO_SCREEN !== "undefined") {
  SCREENS.unshift(STAGE_DEMO_SCREEN);
}
