document.addEventListener("DOMContentLoaded", () => {
  const interactionMenu = document.getElementById("interactionMenu");
  const eKeyWrapper = document.getElementById("eKeyWrapper");
  const eKeyAnimation = document.getElementById("eKeyAnimation");

  let isMenuVisible = false;
  let dynamicOptions = [];

  // ---------- Helpers ----------
  const getPRN = () =>
    typeof GetParentResourceName === "function"
      ? GetParentResourceName()
      : "tom_interaction";

  const postNUI = (endpoint, bodyObj) => {
    try {
      return fetch(`https://${getPRN()}/${endpoint}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: bodyObj ? JSON.stringify(bodyObj) : undefined,
      });
    } catch (_) {}
  };

  // ---------- Private ----------
  const toggleMenu = (forceOpen = null) => {
    isMenuVisible = typeof forceOpen === "boolean" ? forceOpen : !isMenuVisible;
    interactionMenu.classList.toggle("show", isMenuVisible);
    eKeyAnimation?.classList.toggle("show", isMenuVisible);
    if (isMenuVisible) eKeyWrapper.style.display = "none";
  };

  const renderDynamicMenu = (list) => {
    // ❗ XÓA HẾT MENU TĨNH để không còn “Mở Kho Đồ / Khóa Xe / Kiểm Tra Căn Cước”
    interactionMenu.innerHTML = "";

    list.forEach((opt, idx) => {
      const item = document.createElement("div");
      item.className = "menu-item";

      const icon = document.createElement("i");
      icon.className = (opt.icon || "fa-solid fa-circle-dot") + " menu-icon";

      const label = document.createElement("span");
      label.className = "menu-label";
      label.textContent = opt.label || "Option #" + (idx + 1);

      item.appendChild(icon);
      item.appendChild(label);

      item.addEventListener("click", () => {
        // gửi index (1-based) về Lua
        fetch(`https://${getPRN()}/PickOption`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ index: idx + 1 }),
        });
        TI.closeMenu();
        postNUI("CloseMenu");
      });

      interactionMenu.appendChild(item);

      if (opt.hint) {
        const hint = document.createElement("div");
        hint.style.fontSize = "11px";
        hint.style.opacity = "0.7";
        hint.style.marginLeft = "28px";
        // hint.textContent = "Phím gợi ý: " + opt.hint;
        interactionMenu.appendChild(hint);
      }
    });
  };

  // ---------- Facade (Public API) ----------
  window.TI = {
    openMenu() {
      toggleMenu(true);
    },
    closeMenu() {
      toggleMenu(false);
    },
    setOptions(list) {
      dynamicOptions = Array.isArray(list) ? list : [];
      renderDynamicMenu(dynamicOptions); // <-- xoá menu tĩnh & vẽ mới
    },
    showE(xNorm, yNorm, label) {
      if (isMenuVisible) {
        eKeyWrapper.style.display = "none";
        return;
      }
      const px = (xNorm || 0) * window.innerWidth;
      const py = (yNorm || 0) * window.innerHeight;
      eKeyWrapper.style.left = `${px}px`;
      eKeyWrapper.style.top = `${py}px`;
      if (label) eKeyWrapper.setAttribute("data-label", label);
      eKeyWrapper.style.display = "flex";
    },
    hideE() {
      eKeyWrapper.style.display = "none";
    },
  };

  // ---------- Keyboard ----------
  document.addEventListener("keydown", (e) => {
    if (e.key && e.key.toLowerCase() === "e") {
      e.preventDefault();
      TI.openMenu();
    }
    if (e.key === "Escape" && isMenuVisible) {
      TI.closeMenu();
      postNUI("CloseMenu");
    }
  });

  // ---------- Click E UI ----------
  eKeyWrapper?.addEventListener("click", () => TI.openMenu());

  // ---------- Message từ Lua ----------
  window.addEventListener("message", (event) => {
    const d = event.data;
    if (!d || !d.action) return;

    if (d.action === "openMenu") return TI.openMenu();
    if (d.action === "closeMenu") return TI.closeMenu();
    if (d.action === "setOptions") return TI.setOptions(d.options || []);

    // Tương thích zone-based cũ
    if (d.action === "showE") {
      if (!isMenuVisible) {
        const btn = eKeyWrapper.querySelector(".e-key-button");
        if (btn) btn.innerText = "E";
        if (d.label) eKeyWrapper.setAttribute("data-label", d.label);
        eKeyWrapper.style.display = "flex";
      } else {
        eKeyWrapper.style.display = "none";
      }
      return;
    }
    if (d.action === "hideE") return TI.hideE();

    // Anchor 3D -> 2D
    if (d.action === "updateE") {
      if (d.visible) TI.showE(d.x ?? 0, d.y ?? 0, d.label);
      else TI.hideE();
      return;
    }
  });
});
