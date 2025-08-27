// app.js — tom_weaponshop (clean & optimized)

/* ====== Env flags ====== */
const isNui = typeof GetParentResourceName === "function";

/* ====== Anti-double-submit for checkout ====== */
let isPaying = false;

/* ====== State ====== */
let PRODUCTS = [];
const state = { filter: "All", cart: new Map() };

/* ====== Utilities ====== */
const el = (sel) => document.querySelector(sel);
const cardsEl = el("#cards");
const cartList = el("#cartList");
const fmt = (n) => n.toLocaleString("de-DE") + "$"; // 10.000$

/* ====== NUI fetch helper (safe when dev in browser) ====== */
async function nuiFetch(name, data = {}) {
  if (!isNui) {
    console.warn("[weaponshop] Not in FiveM (dev mode), skip NUI:", name);
    return null; // tránh "Failed to fetch" khi mở index.html local
  }
  const res = await fetch(`https://${GetParentResourceName()}/${name}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(data),
  });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

/* ====== Data load ====== */
async function loadProducts() {
  try {
    console.log("[weaponshop] loadProducts start, isNui =", isNui);
    const rows = (await nuiFetch("getProducts", {})) || [];
    PRODUCTS = rows.map((r) => ({
      id: r.id,
      name: r.name,
      price: r.price,
      caliber: r.caliber,
      category: r.category,
      image: r.image || "",
      stock: Number(r.stock ?? 0),
      stats:
        typeof r.stats === "string"
          ? JSON.parse(r.stats)
          : r.stats || { accuracy: 0, firerate: 0, range: 0 },
    }));
  } catch (e) {
    console.error("loadProducts error:", e);
    PRODUCTS = [];
  }
}

/* ====== UI renderers ====== */
function cardTemplate(p) {
  return `<div class="card" data-id="${p.id}">
    <div class="gunbox">
      <div class="info-chip"></div>
      <img src="${p.image}" alt="${p.name}" class="gun-img" />
    </div>

    <div class="title-row">
      <div class="title">${p.name}</div>
      <div class="stock">Stock: ${p.stock ?? 0}</div>
    </div>
    <div class="price-inline">${fmt(p.price)}</div>

    <div class="separator"></div>
    <div class="meta">Loại đạn: ${p.caliber}</div>
    <div class="actions">
      <button class="btn primary" data-add="${p.id}">THÊM VÀO GIỎ</button>
    </div>
  </div>`;
}

function renderCards() {
  const list = PRODUCTS.filter(
    (p) => state.filter === "All" || p.category === state.filter
  );
  cardsEl.innerHTML = list.map(cardTemplate).join("");
}

function renderCart() {
  const rows = [];
  let subtotal = 0;
  for (const item of state.cart.values()) {
    subtotal += item.price * item.qty;
    rows.push(`<div class="row">
      <div style="font-weight:700">${item.name}</div>
      <div style="text-align:right">${fmt(item.price)}</div>
      <div class="qty">
        <button title="Giảm" data-dec="${item.id}">⟨</button>
        <span>${item.qty}</span>
        <button title="Tăng" data-inc="${item.id}">⟩</button>
      </div>
      <div class="trash" title="Xóa" data-del="${item.id}">
        <i class="fas fa-trash"></i>
      </div>
    </div>`);
  }
  cartList.innerHTML = rows.join("");
  const vat = Math.round(subtotal * 0.1);
  el("#subtotal").textContent = fmt(subtotal);
  el("#vat").textContent = fmt(vat);
  el("#total").textContent = fmt(subtotal + vat);
}

/* ====== Tooltip for stats ====== */
const tooltip = document.createElement("div");
tooltip.className = "stats-pop tooltip";
document.body.appendChild(tooltip);

function statBar(w) {
  return `<div class="bar"><span style="width:${Math.max(
    0,
    Math.min(100, w)
  )}%"></span></div>`;
}
function statsHTML(p) {
  return `
    <div class="h">THÔNG SỐ</div>
    <div style="font-size:12px; font-weight:700; color:#fff">${p.name}</div>
    <div style="font-size:12px; color:var(--muted)">Loại đạn: ${p.caliber}</div>
    <div class="stat"><div>Accuracy</div>${statBar(p.stats.accuracy)}</div>
    <div class="stat"><div>Fire Rate</div>${statBar(p.stats.firerate)}</div>
    <div class="stat"><div>Range</div>${statBar(p.stats.range)}</div>
  `;
}
function positionTooltip(clientX, clientY) {
  const wrap = document.querySelector(".wrap").getBoundingClientRect();
  tooltip.style.left = clientX + 12 + "px";
  tooltip.style.top = clientY + 14 + "px";
  const r = tooltip.getBoundingClientRect();
  let x = r.left,
    y = r.top;
  if (r.right > wrap.right - 8) x = wrap.right - r.width - 8;
  if (r.bottom > wrap.bottom - 8) y = wrap.bottom - r.height - 8;
  if (r.left < wrap.left + 8) x = wrap.left + 8;
  if (r.top < wrap.top + 8) y = wrap.top + 8;
  tooltip.style.left = x + "px";
  tooltip.style.top = y + "px";
}
cardsEl.addEventListener("mousemove", (e) => {
  const box = e.target.closest(".gunbox");
  const card = e.target.closest(".card");
  if (!box || !card) {
    tooltip.style.display = "none";
    return;
  }
  const id = Number(card.dataset.id);
  const p = PRODUCTS.find((x) => x.id === id);
  if (!p) return;
  tooltip.innerHTML = statsHTML(p);
  tooltip.style.display = "block";
  positionTooltip(e.clientX, e.clientY);
});
cardsEl.addEventListener("mouseleave", () => {
  tooltip.style.display = "none";
});

/* ====== Cart ops ====== */
function addToCart(id) {
  const p = PRODUCTS.find((x) => x.id == id);
  if (!p) return;
  const item = state.cart.get(p.id) || {
    id: p.id,
    name: p.name,
    price: p.price,
    qty: 0,
  };
  item.qty += 1;
  state.cart.set(p.id, item);
  renderCart();
}

/* ====== DOM events ====== */
document.addEventListener("click", (e) => {
  const add = e.target.closest("[data-add]");
  if (add) {
    addToCart(add.getAttribute("data-add"));
    return;
  }

  const inc = e.target.closest("[data-inc]");
  if (inc) {
    const it = state.cart.get(+inc.getAttribute("data-inc"));
    if (it) {
      it.qty++;
      renderCart();
    }
    return;
  }

  const dec = e.target.closest("[data-dec]");
  if (dec) {
    const it = state.cart.get(+dec.getAttribute("data-dec"));
    if (it) {
      it.qty--;
      if (it.qty <= 0) state.cart.delete(it.id);
      renderCart();
    }
    return;
  }

  const del = e.target.closest("[data-del]");
  if (del) {
    state.cart.delete(+del.getAttribute("data-del"));
    renderCart();
    return;
  }
});

document.querySelector("#tabs").addEventListener("click", (e) => {
  const t = e.target.closest(".tab");
  if (!t) return;
  document
    .querySelectorAll(".tab")
    .forEach((x) => x.classList.remove("active"));
  t.classList.add("active");
  state.filter = t.dataset.cat;
  renderCards();
});

/* ====== Checkout payload ====== */
function buildCartPayload() {
  const items = [];
  let subtotal = 0;
  for (const it of state.cart.values()) {
    items.push({ id: it.id, qty: it.qty });
    subtotal += it.price * it.qty;
  }
  const vat = Math.round(subtotal * 0.1);
  const total = subtotal + vat;
  return { items, subtotal, vat, total };
}

/* ====== Checkout (single source of truth, anti-spam) ====== */
async function checkout(method) {
  if (!isNui) return;
  if (isPaying) return; // chặn double submit
  isPaying = true;

  try {
    const payload = buildCartPayload();
    const res = await fetch(`https://${GetParentResourceName()}/checkout`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ method, ...payload }),
    });
    await res.json().catch(() => ({})); // NUI cb trả ok ngay để tránh timeout
  } finally {
    // mở lại trong handler 'checkoutResult' để chắc chắn flow đã xong
  }
}

/* ====== Hook buttons to checkout ====== */
el("#payCash").onclick = () => checkout("cash");
el("#payCard").onclick = () => checkout("bank");

/* ====== Init ====== */
(async () => {
  await loadProducts();
  renderCards();
  renderCart();
})();

/* ====== NUI Bridge ====== */
// Dev: nếu chạy ngoài FiveM thì hiện sẵn UI; trong NUI thì ẩn tới khi client.lua gửi 'show'
document.body.style.display = isNui ? "none" : "block";

window.addEventListener("message", (event) => {
  const a = event.data?.action;
  console.log("[NUI] message:", a, event.data);

  if (a === "show") {
    document.body.style.display = "block";
  } else if (a === "hide") {
    document.body.style.display = "none";
  } else if (a === "checkoutResult") {
    // mở khóa anti-spam
    isPaying = false;

    if (event.data.ok) {
      // clear giỏ + refresh stock
      state.cart.clear();
      renderCart();

      if (Array.isArray(event.data.products)) {
        PRODUCTS = event.data.products.map((r) => ({
          id: r.id,
          name: r.name,
          price: r.price,
          caliber: r.caliber,
          category: r.category,
          image: r.image || "",
          stock: Number(r.stock ?? 0),
          stats:
            typeof r.stats === "string"
              ? JSON.parse(r.stats)
              : r.stats || { accuracy: 0, firerate: 0, range: 0 },
        }));
        renderCards();
      }
    } else {
      // KHÔNG alert – tNotif hiển thị từ client.lua rồi
      // (giữ nguyên giỏ hàng để người chơi chỉnh sửa & thử lại)
    }
  }
});

/* ====== Close button (NUI -> client.lua) ====== */
const closeBtn = document.querySelector(".close");
if (closeBtn) {
  closeBtn.addEventListener("click", () => {
    if (isNui) {
      fetch(`https://${GetParentResourceName()}/close`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: "{}",
      });
    } else {
      document.body.style.display = "none";
    }
  });
}
