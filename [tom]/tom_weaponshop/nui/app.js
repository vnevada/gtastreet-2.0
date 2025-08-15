/* ====== Sample Data ====== */
const PRODUCTS = [
  {
    id: 1,
    name: "Glock 17",
    price: 10000,
    caliber: "9mm",
    category: "Pistols",
    image: "images/glock17.png",
    stats: { accuracy: 62, firerate: 72, range: 38 },
  },
  {
    id: 2,
    name: "Glock 18C",
    price: 12000,
    caliber: "9mm",
    category: "Pistols",
    image: "images/glock18c.png",
    stats: { accuracy: 55, firerate: 86, range: 35 },
  },
  {
    id: 3,
    name: "Colt 1911",
    price: 11000,
    caliber: ".45 ACP",
    category: "Pistols",
    stats: { accuracy: 68, firerate: 60, range: 45 },
  },
  {
    id: 4,
    name: "Desert Eagle",
    price: 16000,
    caliber: ".50 AE",
    category: "Pistols",
    stats: { accuracy: 70, firerate: 48, range: 55 },
  },
  {
    id: 5,
    name: "MP5",
    price: 24000,
    caliber: "9mm",
    category: "Smgs",
    stats: { accuracy: 60, firerate: 88, range: 55 },
  },
  {
    id: 6,
    name: "Uzi",
    price: 15000,
    caliber: "9mm",
    category: "Smgs",
    stats: { accuracy: 50, firerate: 90, range: 40 },
  },
];

const state = { filter: "All", cart: new Map() };

const el = (sel) => document.querySelector(sel);
const cardsEl = el("#cards");
const cartList = el("#cartList");

const fmt = (n) => n.toLocaleString("de-DE") + "$"; // 10.000$

function createGunSVG() {
  // Simple inline SVG silhouette (keeps UI self-contained)
  return `<svg viewBox="0 0 300 120" width="220" height="90" fill="currentColor" style="opacity:.9">
    <path d="M10 60 h190 l15 -20 h60 v30 h-35 l-8 10 h-30 l-6 -7 h-30 v7 h-70 v-12 h-20 v12 h-34 z"/>
  </svg>`;
}

function statBar(w) {
  return `<div class="bar"><span style="width:${Math.max(
    0,
    Math.min(100, w)
  )}%"></span></div>`;
}

function cardTemplate(p) {
  return `<div class="card" data-id="${p.id}">
    <div class="gunbox">
      <div class="info-chip">
      </div>
      <img src="${p.image}" alt="${p.name}" class="gun-img" />
    </div>

    <div class="title-row">
      <div class="title">${p.name}</div>
      <div class="price-inline">${fmt(p.price)}</div>
    </div>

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
      <div class="trash" title="Xóa" data-del="${item.id}">🗑️</div>
    </div>`);
  }
  cartList.innerHTML =
    rows.join("") ||
    `<div style="padding:18px; color:var(--muted)">Giỏ hàng trống.</div>`;
  const vat = Math.round(subtotal * 0.1);
  el("#subtotal").textContent = fmt(subtotal);
  el("#vat").textContent = fmt(vat);
  el("#total").textContent = fmt(subtotal + vat);
}

// ===== Tooltip: THÔNG SỐ chạy theo chuột =====
const tooltip = document.createElement("div");
tooltip.className = "stats-pop tooltip";
document.body.appendChild(tooltip);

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
  // đặt ngay dưới chân con trỏ, và clamp trong phạm vi .wrap
  const wrap = document.querySelector(".wrap").getBoundingClientRect();
  tooltip.style.left = clientX + 12 + "px";
  tooltip.style.top = clientY + 14 + "px";

  // Clamp để không tràn ra ngoài container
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

// Lắng nghe di chuột trong lưới cards
cardsEl.addEventListener("mousemove", (e) => {
  const box = e.target.closest(".gunbox"); // chỉ hiện khi di trên vùng hình
  const card = e.target.closest(".card");
  if (!box || !card) {
    tooltip.style.display = "none";
    return;
  }

  const id = Number(card.dataset.id);
  const p = PRODUCTS.find((x) => x.id === id);
  if (!p) return;

  // render nội dung và đặt vị trí theo chuột
  tooltip.innerHTML = statsHTML(p);
  tooltip.style.display = "block";
  positionTooltip(e.clientX, e.clientY);
});

// Ẩn khi rời khỏi khu vực card/grid
cardsEl.addEventListener("mouseleave", () => {
  tooltip.style.display = "none";
});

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

// ====== Events ======
document.addEventListener("click", (e) => {
  const add = e.target.closest("[data-add]");
  if (add) {
    addToCart(add.getAttribute("data-add"));
    return;
  }
  const inc = e.target.closest("[data-inc]");
  if (inc) {
    const id = +inc.getAttribute("data-inc");
    const it = state.cart.get(id);
    if (it) {
      it.qty++;
      renderCart();
    }
    return;
  }
  const dec = e.target.closest("[data-dec]");
  if (dec) {
    const id = +dec.getAttribute("data-dec");
    const it = state.cart.get(id);
    if (it) {
      it.qty--;
      if (it.qty <= 0) state.cart.delete(id);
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

document.querySelector("#payCash").addEventListener("click", () => {
  const total = document.querySelector("#total").textContent;
  alert("Thanh toán tiền mặt: " + total);
});
document.querySelector("#payCard").addEventListener("click", () => {
  const total = document.querySelector("#total").textContent;
  alert("Thanh toán thẻ: " + total);
});

// Init
renderCards();
renderCart();
