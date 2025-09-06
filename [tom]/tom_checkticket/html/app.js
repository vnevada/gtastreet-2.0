// app.js — LSPD Ticket Dashboard (clean center, proper open/close)

let raw = [];

const app = document.getElementById("app");
const rows = document.getElementById("rows");
const emptyEl = document.getElementById("empty");
const searchEl = document.getElementById("search");
const typeEl = document.getElementById("type");
const overdueEl = document.getElementById("overdue");
const btnClose = document.getElementById("btnClose");

// Keep body as flex for vertical centering; hide only #app to avoid layout jump
document.body.style.display = "flex";
app.style.display = "none";

// ---- utils -------------------------------------------------------
function formatMoney(n) {
  if (typeof n !== "number") return "—";
  return "$" + n.toLocaleString("en-US");
}
function fmt(dtStr) {
  if (!dtStr) return "—";
  const d = new Date(dtStr.replace(" ", "T") + "Z"); // server UTC -> Z
  return isNaN(d) ? dtStr : d.toLocaleString();
}

// ---- render ------------------------------------------------------
function render() {
  const q = (searchEl.value || "").toLowerCase().trim();
  const type = typeEl.value;
  const overdue = overdueEl.value;

  rows.innerHTML = "";

  let data = raw.slice();
  if (type) data = data.filter((x) => x.type === type);
  if (overdue)
    data = data.filter((x) => (x.is_overdue ? "yes" : "no") === overdue);
  if (q) {
    data = data.filter((x) => {
      const blob = [
        x.type,
        x.violator || "",
        x.plate || "",
        x.violation || "",
        x.officer || "",
        (x.price || "") + "",
      ]
        .join(" ")
        .toLowerCase();
      return blob.includes(q);
    });
  }

  if (data.length === 0) {
    emptyEl.classList.remove("hidden");
    return;
  } else {
    emptyEl.classList.add("hidden");
  }

  data.forEach((t) => {
    const tr = document.createElement("tr");
    const who =
      t.type === "vehicle"
        ? t.owner
          ? `${t.owner} (${t.plate || "—"})`
          : t.plate || "—"
        : t.violator || "—";
    const badge = `<span class="badge ${t.type}">${t.type}</span>`;
    const status = t.wanted
      ? `<span class="status wanted">Truy nã</span>`
      : t.is_overdue
      ? `<span class="status overdue">Quá hạn</span>`
      : `<span class="status ontime">Còn hạn</span>`;

    // ✅ Định nghĩa actionCellHTML ở đây
    const actionCellHTML = t.wanted
      ? `<button class="btn btn-wanted" data-action="unwanted" data-id="${t.id}">Hủy truy nã</button>`
      : t.is_overdue
      ? `<button class="btn btn-wanted btn-danger" data-action="wanted" data-id="${t.id}">Truy nã</button>`
      : "";

    tr.innerHTML = `
      <td>${t.id}</td>
      <td>${badge}</td>
      <td>${who}</td>
      <td>${t.violation || "—"}</td>
      <td>${formatMoney(t.price)}</td>
      <td>${t.officer || "—"}</td>
      <td>${fmt(t.attime_dt)}</td>
      <td>${fmt(t.due_at)}</td>
      <td>
        <span class="status-chip ${
          t.wanted ? "wanted" : t.is_overdue ? "overdue" : "ontime"
        }">
          ${t.wanted ? "Truy nã" : t.is_overdue ? "Quá hạn" : "Còn hạn"}
        </span>
      </td>
      <td>${actionCellHTML}</td>
    `;
    rows.appendChild(tr);
  });
}

// ===== Modal & Toast =====
const modalEl = document.getElementById("wantedModal");
const modalTxt = document.getElementById("wantedText");
const modalIdEl = document.getElementById("wantedTicketId");
const btnYes = document.getElementById("btnWantedConfirm");
const btnNo = document.getElementById("btnWantedCancel");
const toastEl = document.getElementById("toast");

let _pendingWantedId = null;
let _pendingAction = "wanted"; // "wanted" | "unwanted"

function openActionModal(action, id) {
  _pendingAction = action;
  _pendingWantedId = id;
  modalIdEl.textContent = String(id);
  // đổi text trong modal theo action
  modalTxt.textContent =
    action === "wanted" ? "Xác nhận TRUY NÃ vé #" : "Xác nhận HỦY TRUY NÃ vé #";
  modalEl.classList.remove("hidden");
  modalEl.setAttribute("aria-hidden", "false");
  btnYes.focus();
}

function closeActionModal() {
  modalEl.classList.add("hidden");
  modalEl.setAttribute("aria-hidden", "true");
  _pendingWantedId = null;
  _pendingAction = "wanted";
}

function showToast(msg) {
  toastEl.textContent = msg;
  toastEl.classList.remove("hidden");
  toastEl.classList.add("show");
  setTimeout(() => {
    toastEl.classList.remove("show");
    setTimeout(() => toastEl.classList.add("hidden"), 180);
  }, 1500);
}

// Click nút Truy nã trong bảng
rows.addEventListener("click", (ev) => {
  const btn = ev.target.closest("button[data-action]");
  if (!btn) return;
  const id = Number(btn.getAttribute("data-id"));
  const action = btn.getAttribute("data-action"); // "wanted" | "unwanted"
  if (!id || !action) return;
  openActionModal(action, id);
});

// Modal actions
btnNo.addEventListener("click", closeActionModal);
btnYes.addEventListener("click", () => {
  if (!_pendingWantedId) return;
  const id = _pendingWantedId;
  const action = _pendingAction; // "wanted" | "unwanted"

  fetch(`https://${GetParentResourceName()}/${action}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ id }),
  })
    .then(() => {
      closeActionModal();

      // Cập nhật local state để UI đổi ngay (khỏi cần mở/đóng lại)
      const idx = raw.findIndex((x) => x.id === id);
      if (idx >= 0) {
        raw[idx].wanted = action === "wanted";
      }
      render();

      // Đổi text nút (phòng khi còn tham chiếu trong DOM)
      const btn = rows.querySelector(
        `button[data-action='${action}'][data-id='${id}']`
      );
      if (btn) {
        btn.disabled = true;
        btn.textContent = action === "wanted" ? "Đã truy nã" : "Đã hủy";
      }

      showToast(
        (action === "wanted" ? "Đã gửi truy nã" : "Đã hủy truy nã") +
          ` cho vé #${id}`
      );
    })
    .catch(() => {
      closeActionModal();
      showToast("Lỗi gửi yêu cầu");
    });
});

// Keyboard: ESC để đóng, Enter xác nhận
window.addEventListener("keydown", (e) => {
  if (modalEl.classList.contains("hidden")) return;
  if (e.key === "Escape") {
    e.preventDefault();
    closeWantedModal();
  }
  if (e.key === "Enter") {
    e.preventDefault();
    btnYes.click();
  }
});

// ---- NUI bridge --------------------------------------------------
window.addEventListener("message", (e) => {
  const { action, payload } = e.data || {};

  if (action === "open") {
    raw = (payload || []).map((t) => ({
      id: t.id,
      type: t.type,
      violator: t.violator,
      plate: t.plate,
      owner: t.owner,
      violation: t.violation,
      price: Number(t.price) || 0,
      officer: t.officer,
      attime_dt: t.attime_dt,
      due_at: t.due_at,
      is_overdue: !!t.is_overdue,
      wanted: !!t.wanted,
    }));
    render();
    app.style.display = ""; // show card (respect CSS display)
    rows.parentElement.scrollTop = 0;
  }

  if (action === "close") {
    doClose();
  }
});

// ---- close handlers ----------------------------------------------
function doClose() {
  // Ẩn card ngay (UI snappy)
  document.getElementById("app").style.display = "none";
  // Gọi NUI callback để Lua tắt NUI focus
  fetch(`https://${GetParentResourceName()}/close`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: "{}",
  }).catch(() => {
    // nếu có lỗi, vẫn giữ UI ẩn; Lua sẽ tắt focus lần sau
  });
}

document.getElementById("btnClose").addEventListener("click", doClose);
window.addEventListener("keydown", (e) => {
  if (e.key === "Escape") doClose();
});

btnClose.addEventListener("click", doClose);

// Esc to close
window.addEventListener("keydown", (ev) => {
  if (ev.key === "Escape") doClose();
});

// Filters
[searchEl, typeEl, overdueEl].forEach((el) =>
  el.addEventListener("input", render)
);

// ===============
// Tab Truy nã
// ===============
// State cho tab Truy nã
let wantedPage = 1;
const wantedPageSize = 25; // bạn đổi 50 nếu muốn
let wantedTotal = 0;

const wantedTab = document.getElementById("tab-wanted");
const wantedBody = document.getElementById("wanted-tbody");
const wantedSearch = document.getElementById("wanted-search");
const wantedRefresh = document.getElementById("wanted-refresh");
const wantedPrev = document.getElementById("wanted-prev");
const wantedNext = document.getElementById("wanted-next");
const wantedPageInfo = document.getElementById("wanted-pageinfo");

async function nuiCall(name, payload) {
  const res = await fetch(`https://tom_checkticket/${name}`, {
    method: "POST",
    headers: { "Content-Type": "application/json; charset=UTF-8" },
    body: JSON.stringify(payload || {}),
  });
  return await res.json();
}

async function loadWantedList(page = 1) {
  wantedPage = page;
  const search = wantedSearch.value || "";
  try {
    const data = await nuiCall("pd_get_people", {
      search,
      page: wantedPage,
      pageSize: wantedPageSize,
    });
    const rows = (data && data.people) || [];
    wantedTotal = Number((data && data.total) || 0);
    renderWantedRows(rows);
    renderWantedPager();
  } catch (e) {
    console.error("loadWantedList error", e);
  }
}

function renderWantedRows(rows) {
  wantedBody.innerHTML = rows
    .map((row) => {
      const fullName =
        `${row.firstname || ""} ${row.lastname || ""}`.trim() || "(No Name)";
      const idf =
        row.identifier && row.identifier !== "undefined"
          ? row.identifier
          : null;
      const uid = row.id; // <- dùng làm fallback khi thiếu identifier
      const isWanted = Number(row.wanted) === 1;

      const statusHtml = isWanted
        ? `<span class="badge-wanted">WANTED</span>`
        : `<span class="badge-clear">Clear</span>`;

      // Nếu thiếu identifier, vẫn HIỆN nút và gắn data-id để fallback
      const actionHtml = isWanted
        ? `<button class="btn btn-small" data-act="clear" data-idf="${
            idf || ""
          }" data-uid="${uid}">Hủy</button>`
        : `<button class="btn btn-small" data-act="set"   data-idf="${
            idf || ""
          }" data-uid="${uid}">Truy nã</button>`;

      return `
      <tr>
        <td>${fullName}</td>
        <td>${statusHtml}</td>
        <td>${actionHtml}</td>
      </tr>
    `;
    })
    .join("");

  // Click: ưu tiên identifier, nếu không có thì dùng id
  wantedBody.querySelectorAll("button[data-act]").forEach((btn) => {
    btn.addEventListener("click", async () => {
      const act = btn.dataset.act;
      const identifier = btn.dataset.idf || null;
      const uid = Number(btn.dataset.uid || 0) || null;
      if (!identifier && !uid) return; // không có gì để update

      try {
        const res = await nuiCall("pd_set_wanted", {
          identifier: identifier, // có thì dùng
          id: uid, // fallback khi thiếu identifier
          wanted: act === "set" ? 1 : 0,
        });
        if (res && res.ok) loadWantedList(wantedPage);
      } catch (e) {
        console.error("pd_set_wanted error", e);
      }
    });
  });
}

function renderWantedPager() {
  const totalPages = Math.max(Math.ceil(wantedTotal / wantedPageSize), 1);
  wantedPage = Math.min(Math.max(wantedPage, 1), totalPages);
  wantedPageInfo.textContent = `Trang ${wantedPage} / ${totalPages}`;
  wantedPrev.disabled = wantedPage <= 1;
  wantedNext.disabled = wantedPage >= totalPages;
}

// Sự kiện
wantedRefresh?.addEventListener("click", () => loadWantedList(1));
wantedSearch?.addEventListener("keydown", (e) => {
  if (e.key === "Enter") loadWantedList(1);
});
wantedPrev?.addEventListener("click", () => loadWantedList(wantedPage - 1));
wantedNext?.addEventListener("click", () => loadWantedList(wantedPage + 1));

// Khi chuyển qua tab "Truy nã", tự load trang 1
document.querySelectorAll(".tab-btn").forEach((btn) => {
  btn.addEventListener("click", () => {
    const tab = btn.dataset.tab;
    if (tab === "wanted") loadWantedList(1);
  });
});

// --- Tab switcher ---
function showTab(name) {
  // Ẩn tất cả section
  document
    .querySelectorAll("section.tab")
    .forEach((s) => s.classList.add("hidden"));
  // Hiện section theo tên
  const target = document.getElementById(`tab-${name}`);
  if (target) target.classList.remove("hidden");

  // Active trạng thái nút tab
  document.querySelectorAll("nav.tabs .tab-btn").forEach((b) => {
    b.classList.toggle("active", b.dataset.tab === name);
    b.setAttribute("aria-selected", b.dataset.tab === name ? "true" : "false");
  });

  // Tải dữ liệu khi vào tab wanted
  if (name === "wanted") loadWantedList(1);
}

// Thay block addEventListener cũ bằng block này:
const tabsNav = document.querySelector("nav.tabs");
if (tabsNav) {
  tabsNav.addEventListener("click", (e) => {
    const btn = e.target.closest(".tab-btn");
    if (!btn) return;
    showTab(btn.dataset.tab);
  });
}
