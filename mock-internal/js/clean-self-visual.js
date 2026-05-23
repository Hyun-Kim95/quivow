/**
 * PRD F2: N일에 따라 실루엣 안 독소가 줄고(배출), 맑은 몸이 드러남
 * @param {number} dayIndex D+N (0~targetDays)
 * @param {number} targetDays
 */
function renderCleanSelfVisual(dayIndex, targetDays = 42) {
  const progress = Math.min(1, Math.max(0, dayIndex / targetDays));
  const toxinRemain = 1 - progress;
  const clipY = 200 * progress;
  const clipH = Math.max(0, 200 * toxinRemain);
  const stepCount = 7;
  const filledSteps = Math.min(stepCount, Math.max(0, Math.ceil(progress * stepCount)));
  const dots = Array.from({ length: stepCount }, (_, i) =>
    `<span class="clean-self__dot${i < filledSteps ? " filled" : ""}" aria-hidden="true"></span>`
  ).join("");

  const pct = Math.round(progress * 100);
  const toxinPct = Math.round(toxinRemain * 100);
  const caption =
    dayIndex === 0
      ? "시작 — 독소가 몸을 가득 채우고 있어요"
      : progress >= 1
        ? "독소가 거의 빠져나갔어요"
        : `D+${dayIndex} — 독소가 빠져나가는 중 (${toxinPct}% 남음)`;

  const uid = "t" + dayIndex;

  return `
    <div class="clean-self clean-self--toxin" style="--clean-progress: ${progress.toFixed(3)}; --toxin-remain: ${toxinRemain.toFixed(3)}" role="img"
         aria-label="금주 ${dayIndex}일째, 몸속 독소 ${toxinPct}퍼센트 남음, 배출 진행 ${pct}퍼센트">
      <span class="clean-self__label">독소 배출</span>
      <div class="clean-self__wellness" aria-hidden="true"></div>
      <div class="clean-self__figure" aria-hidden="true">
        <svg viewBox="0 0 140 200" xmlns="http://www.w3.org/2000/svg">
          <defs>
            <clipPath id="toxin-clip-${uid}">
              <rect x="0" y="${clipY.toFixed(1)}" width="140" height="${clipH.toFixed(1)}" />
            </clipPath>
            <linearGradient id="toxin-fill-${uid}" x1="0" y1="1" x2="0" y2="0">
              <stop offset="0%" stop-color="#3d3550"/>
              <stop offset="45%" stop-color="#5c4a62"/>
              <stop offset="100%" stop-color="#6b8f4a"/>
            </linearGradient>
          </defs>
          <ellipse class="clean-self__body-clean" cx="70" cy="52" rx="32" ry="36"/>
          <path class="clean-self__body-clean" d="M28 95 Q70 78 112 95 L118 185 Q70 198 22 185 Z"/>
          <g clip-path="url(#toxin-clip-${uid})" class="clean-self__toxin-layer">
            <ellipse cx="70" cy="52" rx="32" ry="36" fill="url(#toxin-fill-${uid})" opacity="0.92"/>
            <path d="M28 95 Q70 78 112 95 L118 185 Q70 198 22 185 Z" fill="url(#toxin-fill-${uid})" opacity="0.88"/>
          </g>
          <g class="clean-self__veins" style="opacity:${(toxinRemain * 0.95).toFixed(2)}">
            <path d="M70 88 L70 165" stroke="#4a6744" stroke-width="2" fill="none" stroke-linecap="round"/>
            <path d="M52 110 Q70 130 88 110" stroke="#5c4a62" stroke-width="1.5" fill="none"/>
            <path d="M45 140 Q70 155 95 140" stroke="#6b5344" stroke-width="1.5" fill="none"/>
          </g>
        </svg>
      </div>
      <div class="clean-self__bubbles" aria-hidden="true">
        <span></span><span></span><span></span><span></span><span></span>
      </div>
      <div class="clean-self__outflow" aria-hidden="true"></div>
      <div class="clean-self__drips" aria-hidden="true">
        <span></span><span></span><span></span>
      </div>
      <p class="clean-self__caption">${caption}</p>
      <div class="clean-self__track" aria-hidden="true">${dots}</div>
    </div>`;
}

/** @type {ScreenDef} */
const STAGE_DEMO_SCREEN = {
  id: "visual-demo",
  label: "★ 비주얼 스테이지",
  badge: "F2",
  render: () => {
    const day = typeof window.__quivowDay === "number" ? window.__quivowDay : 12;
    return `
      <div class="screen-panel active">
        <p style="margin:0 0 12px;font-size:0.85rem;color:var(--text-muted)">
          PRD F2: 금주가 지날수록 몸속 <strong>독소</strong>가 차 있다가 아래로 <strong>빠져나가며</strong> 맑은 실루엣이 드러납니다. 슬라이더로 0일·42일을 비교해 보세요.
        </p>
        ${renderCleanSelfVisual(day, 42)}
        <div class="stats-row">
          <div class="stat-card"><div class="label">D+N</div><div class="value">D+${day}</div></div>
          <div class="stat-card"><div class="label">남은 일</div><div class="value">${42 - day}</div></div>
        </div>
      </div>`;
  },
};
