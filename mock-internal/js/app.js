(function () {
  const nav = document.getElementById("screenNav");
  const body = document.getElementById("phoneBody");
  const titleEl = document.getElementById("phoneTitle");
  const badgeEl = document.getElementById("phoneBadge");
  const themeToggle = document.getElementById("themeToggle");
  const loadingToggle = document.getElementById("loadingToggle");
  const errorToggle = document.getElementById("errorToggle");
  const tabbar = document.getElementById("phoneTabbar");
  const daySlider = document.getElementById("daySlider");
  const daySliderVal = document.getElementById("daySliderVal");

  let currentId = "visual-demo";
  window.__quivowDay = 12;

  const DAY_AWARE = new Set(["visual-demo", "s2-active", "s2-failed"]);

  function applyTheme(dark) {
    document.documentElement.setAttribute("data-theme", dark ? "dark" : "light");
    document.querySelectorAll("[data-theme-target]").forEach((el) => {
      el.setAttribute("data-theme", dark ? "dark" : "light");
    });
  }

  function renderScreen(id) {
    const def = SCREENS.find((s) => s.id === id) || SCREENS[0];
    currentId = def.id;
    let html = def.render();
    if (loadingToggle.checked && id !== "s0") {
      html = `<div class="skeleton" style="margin-bottom:12px"></div>` + html;
    }
    if (errorToggle.checked) {
      html =
        `<div class="banner banner-error">저장하지 못했어요. 다시 시도해 주세요.</div>` + html;
    }
    body.innerHTML = html;
    if (def.id === "visual-demo") titleEl.textContent = "비주얼";
    else if (def.label.startsWith("S2")) titleEl.textContent = "홈";
    else titleEl.textContent = def.label.replace(/^S\d+\s*/, "").split("·")[0].trim() || def.label;
    badgeEl.textContent = def.badge;
    nav.querySelectorAll("button").forEach((b) => {
      b.classList.toggle("active", b.dataset.id === id);
    });
  }

  SCREENS.forEach((s) => {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.dataset.id = s.id;
    btn.textContent = s.label;
    btn.addEventListener("click", () => renderScreen(s.id));
    nav.appendChild(btn);
  });

  ["홈", "마일스톤", "기록", "설정"].forEach((label, i) => {
    const ids = ["s2-active", "s3", "s8", "s9"];
    const b = document.createElement("button");
    b.type = "button";
    b.textContent = label;
    if (i === 0) b.classList.add("active");
    b.addEventListener("click", () => {
      tabbar.querySelectorAll("button").forEach((x) => x.classList.remove("active"));
      b.classList.add("active");
      renderScreen(ids[i]);
    });
    tabbar.appendChild(b);
  });

  themeToggle.addEventListener("change", () => applyTheme(themeToggle.checked));
  loadingToggle.addEventListener("change", () => renderScreen(currentId));
  errorToggle.addEventListener("change", () => renderScreen(currentId));

  if (daySlider) {
    daySlider.addEventListener("input", () => {
      window.__quivowDay = Number(daySlider.value);
      if (daySliderVal) daySliderVal.textContent = "D+" + window.__quivowDay;
      if (DAY_AWARE.has(currentId)) renderScreen(currentId);
    });
  }

  renderScreen(currentId);
})();
