const wrap = document.getElementById("wrap");
const btnClose = document.getElementById("btnClose");
const foodGrid = document.getElementById("foodGrid");
const drinkGrid = document.getElementById("drinkGrid");

let items = [];
let MAX_QTY = 20;

function openUI(payload) {
  items = payload.items || [];
  MAX_QTY = Number(payload.maxQty || 20);
  render();
  wrap.classList.remove("hidden");
}

function closeUI() {
  wrap.classList.add("hidden");
  fetch(`https://maico_store/close`, { method: "POST", body: "{}" });
}

function render() {
  // tách food/drink
  const foods = items.filter((i) => i.section === "food");
  const drinks = items.filter((i) => i.section === "drink");

  foodGrid.innerHTML = foods.map(toCard).join("");
  drinkGrid.innerHTML = drinks.map(toCard).join("");

  // bind buttons
  document.querySelectorAll("[data-buy]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const name = btn.getAttribute("data-buy");
      const input = btn.closest(".card").querySelector('input[type="number"]');
      let qty = parseInt(input?.value ?? "1", 10);
      if (isNaN(qty) || qty < 1) qty = 1;
      if (qty > MAX_QTY) qty = MAX_QTY;
      input.value = qty; // normalize UI

      fetch(`https://maico_store/buy`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ name, qty }),
      });
    });
  });
}

function toCard(it) {
  const id = `qty_${it.name}`;
  return `
    <div class="card">
      <div class="card__title">${it.label}</div>
      <div class="card__price">$${it.price}</div>

      <div class="card__actions">
        <div class="qty">
          <label for="${id}">SL:</label>
          <input id="${id}" type="number" min="1" max="${MAX_QTY}" value="1" />
        </div>
        <button class="btn" data-buy="${it.name}">Mua</button>
      </div>
    </div>
  `;
}

// NUI open/close
window.addEventListener("message", (e) => {
  const data = e.data || {};
  if (data.action === "open") {
    openUI(data);
  }
});

btnClose.addEventListener("click", closeUI);

// ESC để đóng
window.addEventListener("keydown", (e) => {
  if (e.key === "Escape") {
    closeUI();
  }
});

function openUI(payload) {
  items = payload.items || [];
  render();
  document.body.classList.add("ui-open"); // ← bật UI
}

function closeUI() {
  document.body.classList.remove("ui-open"); // ← tắt UI
  fetch(`https://maico_store/close`, { method: "POST", body: "{}" });
}

function forceClose() {
  document.body.classList.remove("ui-open"); // ← tắt cưỡng bức khi resource start/reload
}

window.addEventListener("message", (e) => {
  const data = e.data || {};
  if (data.action === "open") openUI(data);
  else if (data.action === "forceClose") forceClose();
});
