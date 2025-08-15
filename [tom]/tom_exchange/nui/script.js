// ===== Constants & helpers =====
const RATE_CASH_TO_CHIP = 1; // 1 cash -> 1 chip
const RATE_CHIP_TO_CASH = 0.9; // 1 chip -> 0.8 cash (10 chip -> 8 cash)

const $ = (id) => document.getElementById(id);
const nf = new Intl.NumberFormat("vi-VN");

function clampInt(n) {
  const v = Math.floor(Number(n));
  if (Number.isNaN(v) || v < 0) return 0;
  return v;
}

// ===== Core conversions =====
function updateFromCash() {
  const cash = clampInt($("cash").value);
  // Cash -> Chip (1:1)
  const chipOut = cash * RATE_CASH_TO_CHIP;

  // Nếu đổi ngược lại ngay: Chip -> Cash (làm tròn xuống)
  const cashBack = Math.floor(chipOut * RATE_CHIP_TO_CASH);

  $("chipResult").value = nf.format(chipOut);
  $("cashBack").textContent = nf.format(cashBack);
}

function updateFromChip() {
  const chip = clampInt($("chip").value);
  // Chip -> Cash (0.8 per chip, làm tròn xuống)
  const cashOut = Math.floor(chip * RATE_CHIP_TO_CASH);

  // Với số cash nhận được, mua lại chip (1:1)
  const chipBack = cashOut * RATE_CASH_TO_CHIP;

  $("cashResult").value = nf.format(cashOut);
  $("chipBack").textContent = nf.format(chipBack);
}

// ===== Events =====
window.addEventListener("DOMContentLoaded", () => {
  // Gõ tới đâu cập nhật tới đó
  $("cash").addEventListener("input", updateFromCash);
  $("chip").addEventListener("input", updateFromChip);

  // Nút bấm vẫn dùng được
  $("toChip").addEventListener("click", updateFromCash);
  $("toCash").addEventListener("click", updateFromChip);

  // Enter để quy đổi
  $("cash").addEventListener("keydown", (e) => {
    if (e.key === "Enter") updateFromCash();
  });
  $("chip").addEventListener("keydown", (e) => {
    if (e.key === "Enter") updateFromChip();
  });

  // Ctrl/Cmd + K để clear nhanh
  window.addEventListener("keydown", (e) => {
    if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
      e.preventDefault();
      ["cash", "chip", "chipResult", "cashResult"].forEach(
        (id) => ($(id).value = "")
      );
      $("cashBack").textContent = "0";
      $("chipBack").textContent = "0";
      $("cash").focus();
    }
  });
});

// Thay toàn bộ handler message cũ bằng đoạn này
window.addEventListener("message", (e) => {
  const card = document.querySelector(".card");
  if (!card) return;

  if (e.data?.action === "show") {
    card.style.display = "block"; // bật UI
  } else if (e.data?.action === "hide") {
    card.style.display = "none"; // tắt UI
  } else if (e.data?.action === "notify") {
    const p = e.data?.payload || {};
    showToast(
      p.message || (p.ok ? "Đổi thành công." : "Đổi thất bại."),
      !!p.ok
    );
  }
});

// (khuyến nghị) Phím ESC để đóng nhanh
window.addEventListener("keydown", (e) => {
  if (e.key === "Escape") {
    fetch(`https://${GetParentResourceName()}/close`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: "{}",
    });
  }
});

function nuiExchange(mode, amount) {
  return fetch(`https://${GetParentResourceName()}/exchange`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ mode, amount }),
  }).then((r) => r.json());
}

function showToast(text, ok) {
  let t = document.getElementById("toast");
  if (!t) {
    t = document.createElement("div");
    t.id = "toast";
    t.style.position = "fixed";
    t.style.left = "50%";
    t.style.bottom = "24px";
    t.style.transform = "translateX(-50%)";
    t.style.padding = "10px 14px";
    t.style.borderRadius = "8px";
    t.style.fontWeight = "600";
    t.style.background = ok ? "rgba(34,197,94,0.9)" : "rgba(239,68,68,0.9)";
    t.style.color = "#fff";
    t.style.zIndex = 9999;
    document.body.appendChild(t);
  }
  t.textContent = text;
  t.style.background = ok ? "rgba(34,197,94,0.9)" : "rgba(239,68,68,0.9)";
  t.style.display = "block";
  setTimeout(() => (t.style.display = "none"), 2000);
}

// Nút bấm vẫn dùng được
$("toChip").addEventListener("click", async () => {
  const amount = clampInt($("cash").value);
  updateFromCash();
  if (amount <= 0) return showToast("Số tiền không hợp lệ.", false);
  try {
    const res = await nuiExchange("cash_to_chip", amount);
    showToast(
      res?.message || (res?.ok ? "Đổi thành công." : "Đổi thất bại."),
      !!res?.ok
    );
  } catch {
    showToast("Không thể gửi yêu cầu.", false);
  }
});

$("toCash").addEventListener("click", async () => {
  const amount = clampInt($("chip").value);
  updateFromChip();
  if (amount <= 0) return showToast("Số chip không hợp lệ.", false);
  try {
    const res = await nuiExchange("chip_to_cash", amount);
    showToast(
      res?.message || (res?.ok ? "Đổi thành công." : "Đổi thất bại."),
      !!res?.ok
    );
  } catch {
    showToast("Không thể gửi yêu cầu.", false);
  }
});
