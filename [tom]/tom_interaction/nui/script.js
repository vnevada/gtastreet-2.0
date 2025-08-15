document.addEventListener("DOMContentLoaded", () => {
  const interactionMenu = document.getElementById("interactionMenu");
  const eKeyWrapper = document.getElementById("eKeyWrapper");
  const eKeyAnimation = document.getElementById("eKeyAnimation");
  const eKeyBtn = eKeyWrapper?.querySelector(".e-key-button");

  // gom xử lý key/hideKey/label để không còn innerText gây lệch
  function applyKeycap(d) {
    if (!eKeyWrapper || !eKeyBtn) return;

    const key = ((d.key ?? "E") + "").trim().slice(0, 2).toUpperCase();
    eKeyBtn.setAttribute("data-key", key); // dùng data-attr để CSS ::after hiển thị
    eKeyWrapper.classList.toggle("is-key-hidden", !!d.hideKey);

    if (typeof d.label === "string") {
      eKeyWrapper.setAttribute("data-label", d.label);
      const cap = eKeyWrapper.querySelector(".e-caption");
      if (cap) cap.textContent = d.label;
    }
  }

  let isMenuVisible = false;
  let dynamicOptions = [];

  // ---------- Helpers ----------
  const getPRN = () =>
    typeof GetParentResourceName === "function"
      ? GetParentResourceName()
      : "tom_interaction";

  // Ẩn mọi submenu đang mở
  function hideAllSubOptions(root) {
    root
      .querySelectorAll(".sub-options")
      .forEach((el) => (el.style.display = "none"));
  }

  // Tạo 1 nhánh theo layout có sẵn
  function createBranch(item, parentIdx, root) {
    const branch = document.createElement("div");
    branch.className = "menu-branch";

    // Có children -> dùng "menu-item-with-sub"
    if (Array.isArray(item.children) && item.children.length > 0) {
      const wrap = document.createElement("div");
      wrap.className = "menu-item-with-sub";

      const main = document.createElement("div");
      main.className = "menu-item";
      main.innerHTML = `
      ${item.icon ? `<i class="${item.icon} menu-icon"></i>` : ""}
      <span class="menu-label">${item.label || ""}</span>
      <i class="fa-solid fa-chevron-right submenu-arrow"></i>
      ${
        item.description
          ? `<div class="menu-desc">${item.description}</div>`
          : ""
      }
    `;

      const sub = document.createElement("div");
      sub.className = "sub-options";
      sub.style.display = "none";

      // render các sub-option
      item.children.forEach((child, ci) => {
        const c = document.createElement("div");
        c.className = "sub-option";
        c.innerHTML = `<div class="sub-label">${child.label || ""}</div>${
          child.description
            ? `<div class="sub-desc">${child.description}</div>`
            : ""
        }`;
        c.addEventListener("click", () => {
          fetch(`https://${getPRN()}/PickOptionChild`, {
            method: "POST",
            headers: { "Content-Type": "application/json; charset=UTF-8" },
            body: JSON.stringify({ parent: parentIdx + 1, child: ci + 1 }),
          });
        });
        sub.appendChild(c);
      });

      // hover vào item cha -> show submenu bên phải
      main.addEventListener("mouseenter", () => {
        hideAllSubOptions(root);
        sub.style.display = "block";
      });

      wrap.appendChild(main);
      wrap.appendChild(sub);
      branch.appendChild(wrap);
    } else {
      // Không có children -> item phẳng (giữ click PickOption như cũ)
      const main = document.createElement("div");
      main.className = "menu-item";
      main.innerHTML = `
      ${item.icon ? `<i class="${item.icon} menu-icon"></i>` : ""}
      <span class="menu-label">${item.label || ""}</span>
      ${
        item.description
          ? `<div class="menu-desc">${item.description}</div>`
          : ""
      }
    `;
      main.addEventListener("click", () => {
        fetch(`https://${getPRN()}/PickOption`, {
          method: "POST",
          headers: { "Content-Type": "application/json; charset=UTF-8" },
          body: JSON.stringify({ index: parentIdx + 1 }),
        });
      });
      branch.appendChild(main);
    }

    return branch;
  }

  // Render toàn bộ danh sách theo layout “menu-branch / sub-options” SẴN CÓ
  function renderBranches(list) {
    const container = document.querySelector(".interaction-menu");
    if (!container) return;
    container.innerHTML = ""; // xoá render cũ
    const root = document.createElement("div");
    root.className = "menu-branches-root";
    container.appendChild(root);

    list.forEach((item, i) => {
      root.appendChild(createBranch(item, i, root));
    });

    // click ra ngoài cột chính -> ẩn submenu
    container.addEventListener("mouseleave", () => hideAllSubOptions(root), {
      once: true,
    });
  }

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
      const options = Array.isArray(list) ? list : [];
      const hasChildren = options.some(
        (it) => Array.isArray(it && it.children) && it.children.length > 0
      );
      if (hasChildren) {
        // DÙNG layout sub-option bạn đã làm sẵn
        renderBranches(options);
      } else {
        // KHÔNG có children -> giữ renderer cũ (1 cột)
        renderDynamicMenu(options);
      }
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
        applyKeycap(d);
        eKeyWrapper.style.display = "flex";
      } else {
        eKeyWrapper.style.display = "none";
      }
      return;
    }

    if (d.action === "hideE") return TI.hideE();

    // Anchor 3D -> 2D
    if (d.action === "updateE") {
      if (d.visible) {
        applyKeycap(d);
        TI.showE(d.x ?? 0, d.y ?? 0, d.label);
      } else {
        TI.hideE();
      }
      return;
    }
  });
});
