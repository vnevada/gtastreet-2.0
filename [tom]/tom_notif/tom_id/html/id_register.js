(() => {
  // State
  let fromPolicePanel = false;
  let fromPolicePanelDL = false;
  let fromPolicePanelFL = false;
  let realSubmissions = [];
  let currentTargetAvatar = null;
  let currentTargetInputName = null;
  let currentImage = 0;
  let currentPage = 1;
  let currentPageCollectID = 1;
  const rowsPerPage = 6;

  // Selectors cache
  const $ = (s) => document.querySelector(s);
  const $$ = (s) => Array.from(document.querySelectorAll(s));
  const mainTitle = $("#main-title");
  const container = $(".container");
  const idCardForm = $("#idCardForm");
  const driverLicenseForm = $("#driverLicenseForm");
  const firearmsLicenseForm = $("#firearmsLicenseForm");
  const documentSelectionView = $("#documentSelectionView");
  const carouselSection = $("#carouselSection");
  const submitBtn = $("#submitBtn");
  const avatarLabels = $$(".avatar-label");
  const avatarURLModal = $("#avatarURLModal");
  const avatarURLInput = $("#avatarURLInput");
  const saveAvatarURL = $("#saveAvatarURL");
  const closeAvatarBtns = ["#closeAvatarURLModal", "#cancelAvatarURL"];
  const confirmPopup = $("#confirmPopup");
  const confirmYes = $("#confirmYes");
  const confirmNo = $("#confirmNo");
  const myTableBody = $("#mySubmissionsTableBody");
  const policeTableBody = $("#policeSubmissionsTableBody");
  const confirmReceiveModal = $("#confirmReceiveModal");
  const receiveDocTypeSpan = $("#receiveDocType");
  const confirmReceiveYes = $("#confirmReceiveYes");
  const confirmReceiveNo = $("#confirmReceiveNo");
  const carouselImages = ["card1.png", "card2.png", "card3.png"];
  const carouselCaptions = [
    "Đây là mẫu ID Card",
    "Đây là mẫu Driver License",
    "Đây là mẫu Firearms License",
  ];
  const prevSlide = $("#prevSlide");
  const nextSlide = $("#nextSlide");
  const carouselImage = $("#carouselImage");
  const carouselCaption = $("#carouselCaption");

  // Helpers
  const hide = (el) => el && (el.style.display = "none");
  const show = (el, d = "block") => el && (el.style.display = d);
  const hideAll = (els) => els.forEach((el) => hide(el));
  const enableEditing = () => {
    $$("form input,form select,form textarea").forEach((el) => {
      el.removeAttribute("readonly");
      el.removeAttribute("disabled");
    });
    avatarLabels.forEach((l) => (l.style.pointerEvents = "auto"));
  };
  const disableEditing = () => {
    $$("form input,form select,form textarea").forEach((el) => {
      el.setAttribute("readonly", true);
      el.setAttribute("disabled", true);
    });
    avatarLabels.forEach((l) => (l.style.pointerEvents = "none"));
  };
  const updateTitle = (t) => (mainTitle.textContent = t);
  const closeUI = () => {
    container.scrollTop = 0;
    container.classList.add("hidden");
    fetch(`https://${GetParentResourceName()}/close`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });
  };

  // Navigation
  const navItems = $$(".nav-item");
  const views = $$(".view");
  navItems.forEach((item) =>
    item.addEventListener("click", () => {
      navItems.forEach((n) => n.classList.remove("active"));
      item.classList.add("active");

      const view = item.dataset.view;
      const target = $(`#${view}View`);
      hideAll(views);
      show(target);

      switch (view) {
        case "policePanel":
          renderPoliceSubmissionsFromData(realSubmissions);
          updateTitle("Police Panel");
          break;
        case "collectId":
          renderMySubmissions();
          updateTitle("Collect ID");
          break;
        case "idCard":
          hide(idCardForm);
          hide(driverLicenseForm);
          hide(firearmsLicenseForm);
          show(documentSelectionView, "flex");
          show(carouselSection, "flex");
          updateTitle("Documents");
          show(submitBtn, "inline-flex");
          break;
      }
    })
  );

  // Theme toggle
  $("#light-icon");
  $("#dark-icon");
  $(".theme-toggle").addEventListener("click", () => {
    document.body.classList.toggle("light-mode");
    $("#light-icon").classList.toggle("active");
    $("#dark-icon").classList.toggle("active");
  });

  // Carousel
  const updateCarousel = () => {
    carouselImage.src = carouselImages[currentImage];
    carouselCaption.textContent = carouselCaptions[currentImage];
  };
  updateCarousel();
  prevSlide.addEventListener("click", () => {
    currentImage =
      (currentImage - 1 + carouselImages.length) % carouselImages.length;
    updateCarousel();
  });
  nextSlide.addEventListener("click", () => {
    currentImage = (currentImage + 1) % carouselImages.length;
    updateCarousel();
  });

  // Document selection
  $$(".card-option").forEach((opt) =>
    opt.addEventListener("click", () => {
      const titleText = opt.querySelector("h3")?.innerText.trim();
      enableEditing();
      switch (titleText) {
        case "ID Card":
          fromPolicePanel = false;
          idCardForm.reset();
          $("#avatarPreview").src = "avatar_placeholder.png";
          show(submitBtn, "inline-flex");
          hide(documentSelectionView);
          hide($(".carousel-container"));
          show(idCardForm);
          updateTitle("Đăng ký ID Card");
          break;
        case "Driver License":
          fromPolicePanelDL = false;
          driverLicenseForm.reset();
          $("#driverAvatarPreview").src = "avatar_placeholder.png";
          show(driverLicenseForm);
          hide(documentSelectionView);
          hide(carouselSection);
          hide($("#idCardView"));
          $('#driverLicenseForm button[type="submit"]').style.display =
            "inline-flex";
          updateTitle("Đăng ký Bằng Lái Xe");
          break;
        case "Firearms License": {
          // reset flag nguồn từ Police nếu có
          fromPolicePanelDL = false; // (nếu bạn muốn tách flag riêng có thể tạo fromPolicePanelFL)
          // reset form + avatar
          firearmsLicenseForm.reset();
          $("#firearmsAvatarPreview").src = "avatar_placeholder.png";

          // hiển thị form Firearms
          hide(documentSelectionView);
          hide(carouselSection);
          hide($("#idCardView"));
          show(firearmsLicenseForm);
          $('#firearmsLicenseForm button[type="submit"]').style.display =
            "inline-flex";
          updateTitle("Đăng ký Firearms License");
          break;
        }
      }
    })
  );

  // Back buttons
  $("#backToSelectionBtn").addEventListener("click", () => handleBack("id"));
  $("#backToSelectionDLBtn").addEventListener("click", () => handleBack("dl"));
  $("#backToSelectionFLBtn").addEventListener("click", () => handleBack("fl"));

  function handleBack(type = "id") {
    const formEl =
      type === "dl"
        ? driverLicenseForm
        : type === "fl"
        ? firearmsLicenseForm
        : idCardForm;

    const isFromPolice =
      type === "dl"
        ? fromPolicePanelDL
        : type === "fl"
        ? fromPolicePanelFL
        : fromPolicePanel;

    if (isFromPolice) {
      hide(formEl);
      show($("#policePanelView"));
      updateTitle("Police Panel");
      if (type === "dl") fromPolicePanelDL = false;
      else if (type === "fl") fromPolicePanelFL = false;
      else fromPolicePanel = false;
    } else {
      // 👇 BỔ SUNG DÒNG NÀY
      show($("#idCardView"), "block"); // bật lại container cha
      hide(formEl);
      show(documentSelectionView, "flex");
      show(carouselSection, "flex");
      updateTitle("Documents");
      if (type === "dl") {
        $('#driverLicenseForm button[type="submit"]').style.display =
          "inline-flex";
      } else if (type === "fl") {
        $('#firearmsLicenseForm button[type="submit"]').style.display =
          "inline-flex";
      }
    }

    show(submitBtn, "inline-flex");
    enableEditing();
  }

  // Popup message
  function showPopupMessage(msg) {
    const p = $("#popupMessage");
    if (!p) {
      console.warn("[DEBUG] popupMessage missing:", msg);
      return;
    }
    p.textContent = msg;
    p.classList.replace("hidden", "show");
    setTimeout(() => p.classList.replace("show", "hidden"), 2500);
  }

  // $("#firearmsCardOption").addEventListener("click", () =>
  //   showPopupMessage("🔒 Firearms License hiện chưa khả dụng.")
  // );

  // Window messages
  window.addEventListener("message", ({ data }) => {
    console.log("[DEBUG] NUI nhận message:", data);

    // Mở giao diện đăng ký / quản lý license
    if (data.type === "openLicenseUI") {
      const licenseContainer = document.querySelector(".container");
      if (!licenseContainer) {
        console.warn("[DEBUG] ❌ Không tìm thấy .container");
        return;
      }

      licenseContainer.classList.remove("hidden");
      licenseContainer.scrollTo(0, 0); // Đảm bảo mở ở đầu giao diện

      // Ẩn toàn bộ view trước đó (fix lỗi treo UI)
      const allViews = document.querySelectorAll(".view");
      allViews.forEach((v) => {
        v.classList.remove("active");
        v.style.display = "none"; // 💥 Thêm dòng này để reset UI
      });

      // Ẩn các form nếu còn mở
      hide(idCardForm);
      hide(driverLicenseForm);
      hide(firearmsLicenseForm);

      // Hiển thị lại phần Documents mặc định
      const docSelection = document.getElementById("documentSelectionView");
      const carouselSection = document.getElementById("carouselSection");
      const idCardView = document.getElementById("idCardView");

      show(idCardView, "block");
      show(docSelection, "flex");
      show(carouselSection, "flex");

      docSelection.classList.add("active");

      window.currentJob = data.job || "unknown";
      window.currentFirstname = data.firstname || "";
      window.currentLastname = data.lastname || "";
      window.currentIdentifier = data.identifier || "";

      // Kích hoạt tab Documents
      document
        .querySelectorAll(".nav-item")
        .forEach((el) => el.classList.remove("active"));
      const docTab = document.querySelector('.nav-item[data-view="idCard"]');
      if (docTab) docTab.classList.add("active");

      // Hiện các tab dành cho police nếu đúng job
      $$(".police-only").forEach((el) => {
        el.style.display =
          data.job === "police" || data.factionCategory === "police"
            ? "flex"
            : "none";
      });
    }

    // Mở bảng danh sách người gần để gửi ID của mình cho họ
    if (data.type === "openNearbyIDList") {
      window.currentDocType = data.docType || "idcard"; // 🧠 Lưu loại giấy tờ

      const nearbyContainer = document.getElementById("nearbyListPanel");
      if (!nearbyContainer) return;

      nearbyContainer.innerHTML = ""; // Xóa danh sách cũ

      // Nút xem ID của chính mình
      const myBtn = document.createElement("button");
      myBtn.className = "btn btn-primary";
      myBtn.innerHTML = '<i class="fas fa-id-badge"></i> Xem ID của tôi';
      myBtn.onclick = () => {
        console.log(
          "[DEBUG] 🟢 Gửi yêu cầu xem ID của tôi | Type:",
          window.currentDocType
        );

        fetch(`https://${GetParentResourceName()}/showMyOwnID`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ docType: window.currentDocType || "idcard" }),
        });

        document.getElementById("nearbyPanelWrapper")?.classList.add("hidden");
        fetch(`https://${GetParentResourceName()}/closeNearbyList`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: "{}",
        });
      };

      nearbyContainer.appendChild(myBtn);

      // Danh sách người gần: Gửi ID của tôi cho họ xem
      data.nearby.forEach((player, index) => {
        const btn = document.createElement("button");
        btn.className = "btn btn-secondary";
        btn.innerHTML = `<i class="fas fa-user"></i> [ID: ${player.id}]`;
        btn.onclick = () => {
          fetch(`https://${GetParentResourceName()}/sendMyIDToTarget`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              id: player.id,
              docType: window.currentDocType || "idcard", // ← thêm dòng này
            }),
          });
          hideNearbyListUI();
        };
        nearbyContainer.appendChild(btn);
      });

      // Hiển thị panel
      const panelWrapper = document.getElementById("nearbyPanelWrapper");
      if (panelWrapper) panelWrapper.classList.remove("hidden");
    }

    // Realtime: Thêm người gần mới
    if (data.type === "addNearbyEntry") {
      const container = document.getElementById("nearbyListPanel");
      if (!container) {
        console.warn("[DEBUG] ❌ Không tìm thấy nearbyListPanel!");
        return;
      }

      const player = data.entry;
      // // console.log(
      //   "[DEBUG] Thêm nút người gần:",
      //   player.name,
      //   "| ID:",
      //   player.id
      // );

      const btn = document.createElement("button");
      btn.className = "btn btn-secondary";
      btn.innerHTML = `<i class="fas fa-user"></i> [ID: ${player.id}]`;
      btn.onclick = () => {
        // // console.log(
        //   "[DEBUG] Gửi ID của tôi cho người gần (realtime):",
        //   player.name,
        //   "| ID:",
        //   player.id
        // );
        fetch(`https://${GetParentResourceName()}/sendMyIDToTarget`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            id: player.id,
            docType: window.currentDocType || "idcard",
          }),
        });
      };
      container.appendChild(btn);
    }

    // Làm mới danh sách submissions
    if (data.type === "refreshSubmissionList") {
      // Gán lại job/faction để đảm bảo đúng khi NUI mở lần đầu
      window.currentJob = data.job || window.currentJob || "unknown";
      window.factionCategory =
        data.factionCategory || window.factionCategory || "unknown";

      console.log("[DEBUG] ✅ currentJob:", window.currentJob);
      console.log("[DEBUG] ✅ factionCategory:", window.factionCategory);
      console.log("[DEBUG] ✅ submissions:", data.submissions?.length || 0);

      // Luôn render phần của người chơi
      renderMySubmissionsFromData(data.submissions);

      // Nếu là police (theo job hoặc faction), render bảng quản lý
      if (
        window.currentJob === "police" ||
        window.factionCategory === "police"
      ) {
        renderPoliceSubmissionsFromData(data.submissions);
      }
    }

    // Đóng toàn bộ giao diện
    if (data.type === "closeAll") {
      const licenseContainer = document.getElementById("licenseFormContainer");
      if (licenseContainer) licenseContainer.classList.add("hidden");

      const panelWrapper = document.getElementById("nearbyPanelWrapper");
      if (panelWrapper) panelWrapper.classList.add("hidden");
    }
  });

  // Renderers
  function renderMySubmissionsFromData(data) {
    const filteredData = data.filter(
      (item) =>
        (item.identifier || "").toLowerCase() ===
        (window.currentIdentifier || "").toLowerCase()
    );

    const totalPages = Math.ceil(filteredData.length / rowsPerPage);
    const start = (currentPageCollectID - 1) * rowsPerPage;
    const pageData = filteredData.slice(start, start + rowsPerPage);

    myTableBody.innerHTML = pageData.length
      ? ""
      : '<tr><td colspan="4">Không có đơn đăng ký nào.</td></tr>';

    pageData.forEach(({ id, type, name, date, status, collected }) => {
      const cls =
        status === "approved"
          ? "approved"
          : status === "rejected"
          ? "rejected"
          : "pending";

      const row = document.createElement("tr");
      row.innerHTML = `
      <td>${type}</td>
      <td>${name}</td>
      <td>${formatDate(date)}</td>
      <td style="text-align: center;">
      <div style="display: flex; flex-direction: column; align-items: center; gap: 4px;">
        <span class="status-tag ${cls}">${status}</span>
        ${
          status === "approved"
            ? collected == 1 || collected === true || collected === "1"
              ? `<span class="badge-collected">Đã nhận</span>`
              : `<button class="btn btn-sm btn-success" onclick="collectDocument('${type}', ${id})">Nhận</button>`
            : ""
        }
      </div>
    </td>`;
      myTableBody.appendChild(row);
    });

    renderMyPaginationControls(totalPages, filteredData);
  }

  window.collectDocument = (type, id) => {
    fetch(`https://${GetParentResourceName()}/markAsCollected`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ type, id }),
    }).then(() => {
      showPopupMessage(`Đã nhận ${type}!`);

      // ✅ Tìm nút Nhận vừa bấm và thay bằng "Đã nhận"
      const button = document.querySelector(
        `button[onclick="collectDocument('${type}', ${id})"]`
      );
      if (button) {
        const parent = button.parentElement;
        button.remove(); // Xoá nút
        const receivedTag = document.createElement("span");
        receivedTag.className = "badge-collected";
        receivedTag.textContent = "Đã nhận";
        parent.appendChild(receivedTag);
      }
    });
  };

  function renderMyPaginationControls(totalPages, fullData) {
    let container = document.getElementById("myPaginationControls");
    if (!container) {
      container = document.createElement("div");
      container.id = "myPaginationControls";
      container.style.display = "flex";
      container.style.justifyContent = "center";
      container.style.marginTop = "10px";
      container.style.gap = "5px";
      myTableBody.parentElement.appendChild(container);
    }
    container.innerHTML = "";

    for (let i = 1; i <= totalPages; i++) {
      const btn = document.createElement("button");
      btn.textContent = i;
      btn.className =
        "btn btn-sm " +
        (i === currentPageCollectID ? "btn-primary" : "btn-secondary");
      btn.onclick = () => {
        currentPageCollectID = i;
        renderMySubmissionsFromData(fullData);
      };
      container.appendChild(btn);
    }
  }

  function renderPoliceSubmissionsFromData(data, skipSave = false) {
    if (!policeTableBody) return;
    if (!skipSave) realSubmissions = data;

    const totalPages = Math.ceil(data.length / rowsPerPage);
    const start = (currentPage - 1) * rowsPerPage;
    const pageData = data.slice(start, start + rowsPerPage);

    policeTableBody.innerHTML = pageData.length
      ? ""
      : '<tr><td colspan="6">Không có đơn nào.</td></tr>';

    pageData.forEach((item, i) => {
      const { type, name, date, status } = item;
      const cls =
        status === "approved"
          ? "approved"
          : status === "rejected"
          ? "rejected"
          : "pending";
      const row = document.createElement("tr");
      row.innerHTML = `
      <td>${type}</td><td>${name}</td><td>${formatDate(date)}</td>
      <td><span class="status-tag ${cls}">${status}</span></td>
      <td>
        <button class="btn btn-primary btn-sm"
                onclick="showSubmissionDetailById(${item.id})">
          <i class="fa-solid fa-eye"></i> Xem
        </button>
      </td>
      <td>
  <button class="btn btn-success btn-sm" onclick="approveSubmission(${
    item.id
  })" data-id="${item.id}" ${status !== "pending" ? "disabled" : ""}>
    <i class="fa-solid fa-check"></i> Duyệt
  </button>
  <button class="btn btn-danger btn-sm" onclick="rejectSubmission(${
    item.id
  })" data-id="${item.id}" ${status !== "pending" ? "disabled" : ""}>
    <i class="fa-solid fa-xmark"></i> Từ chối
  </button>
</td>
`;
      policeTableBody.appendChild(row);
    });

    renderPaginationControls(totalPages);
  }

  function renderPaginationControls(totalPages) {
    let container = document.getElementById("paginationControls");
    if (!container) {
      container = document.createElement("div");
      container.id = "paginationControls";
      container.style.display = "flex";
      container.style.justifyContent = "center";
      container.style.marginTop = "10px";
      container.style.gap = "5px";
      policeTableBody.parentElement.appendChild(container);
    }
    container.innerHTML = "";

    const maxButtons = 5;
    let startPage = Math.max(1, currentPage - Math.floor(maxButtons / 2));
    let endPage = startPage + maxButtons - 1;

    if (endPage > totalPages) {
      endPage = totalPages;
      startPage = Math.max(1, endPage - maxButtons + 1);
    }

    // Dấu ... phía trước
    if (startPage > 1) {
      const dots = document.createElement("span");
      dots.textContent = "...";
      dots.style.color = "#888";
      dots.style.padding = "4px";
      container.appendChild(dots);
    }

    // Nút phân trang
    for (let i = startPage; i <= endPage; i++) {
      const btn = document.createElement("button");
      btn.textContent = i;
      btn.className =
        "btn btn-sm " + (i === currentPage ? "btn-primary" : "btn-secondary");
      btn.onclick = () => {
        currentPage = i;
        renderPoliceSubmissionsFromData(realSubmissions, true);
      };
      container.appendChild(btn);
    }

    // Dấu ... phía sau
    if (endPage < totalPages) {
      const dots = document.createElement("span");
      dots.textContent = "...";
      dots.style.color = "#888";
      dots.style.padding = "4px";
      container.appendChild(dots);
    }
  }

  // Keyboard & Close
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape") closeUI();
  });
  $("#closeBtn").addEventListener("click", closeUI);

  // Form submissions
  idCardForm.addEventListener("submit", (e) => {
    e.preventDefault();
    confirmPopup.classList.remove("hidden");
  });
  confirmYes.addEventListener("click", () => {
    confirmPopup.classList.add("hidden");
    const data = Object.fromEntries(new FormData(idCardForm));

    // 🛠 Thêm avatar nếu có
    const idCardAvatarSrc = $("#avatarPreview").src;
    if (
      idCardAvatarSrc &&
      !idCardAvatarSrc.includes("avatar_placeholder.png")
    ) {
      data.avatar = idCardAvatarSrc;
    } else {
      data.avatar = "";
    }

    fetch(`https://${GetParentResourceName()}/submitForm`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    }).then(closeUI);
  });
  confirmNo.addEventListener("click", () =>
    confirmPopup.classList.add("hidden")
  );

  driverLicenseForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const data = Object.fromEntries(new FormData(driverLicenseForm));

    // 🛠 Thêm avatar URL thủ công vì không có trong form
    const driverAvatarSrc = $("#driverAvatarPreview").src;
    if (
      driverAvatarSrc &&
      !driverAvatarSrc.includes("avatar_placeholder.png")
    ) {
      data.avatar = driverAvatarSrc;
    } else {
      data.avatar = "";
    }

    fetch(`https://${GetParentResourceName()}/submitDriverLicense`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    }).then(closeUI);
  });

  firearmsLicenseForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const data = Object.fromEntries(new FormData(firearmsLicenseForm));

    // kèm avatar nếu có
    const faAvatar = $("#firearmsAvatarPreview").src;
    data.avatar =
      faAvatar && !faAvatar.includes("avatar_placeholder.png") ? faAvatar : "";

    fetch(`https://${GetParentResourceName()}/submitFirearmsLicense`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    }).then(closeUI);
  });

  // Fetch & render my submissions
  function renderMySubmissions() {
    fetch(`https://${GetParentResourceName()}/getSubmissions`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: "{}",
    })
      .then((r) => r.json())
      .then((data) => renderMySubmissionsFromData(data));
  }

  // Receive document modal
  confirmReceiveYes.addEventListener("click", () => {
    confirmReceiveModal.classList.add("hidden");
    showPopupMessage(`Bạn đã nhận thành công ${currentReceiveType}!`);
    renderMySubmissions();
  });
  confirmReceiveNo.addEventListener("click", () =>
    confirmReceiveModal.classList.add("hidden")
  );

  // Utilities
  function formatDate(input) {
    const d = new Date(input);
    if (isNaN(d)) return "N/A";
    const dd = String(d.getDate()).padStart(2, "0");
    const mm = String(d.getMonth() + 1).padStart(2, "0");
    return `${dd}/${mm}/${d.getFullYear()}`;
  }
  function toDateOnlyString(i) {
    const d = new Date(i);
    return isNaN(d) ? "" : d.toISOString().split("T")[0];
  }

  // Show detail, approve, reject (exposed)
  window.showSubmissionDetail = (i) => {
    const item = realSubmissions[i];
    hide($("#policePanelView"));

    if (item.type === "ID Card") {
      fromPolicePanel = true;
      show($("#idCardView"));
      show(idCardForm);
      hide(documentSelectionView);
      hide(carouselSection);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#lastName").value = item.name.split(" ")[0] || "";
      $("#firstName").value = item.name.split(" ")[1] || "";
      $("#phoneNumber").value = item.details.phoneNumber || "";
      $("#gender").value = item.details.gender;
      $("#dob").value = toDateOnlyString(item.details.dob);
      $("#address").value = item.details.address;
      $("#features").value = item.details.features;
      $("#avatarPreview").src = item.details.avatar || "avatar_placeholder.png";

      hide(submitBtn);
    } else if (item.type === "Driver License") {
      fromPolicePanelDL = true;
      hide($("#idCardView"));
      hide(firearmsLicenseForm);
      show(driverLicenseForm);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#driverLastName").value = item.name.split(" ")[0] || "";
      $("#driverFirstName").value = item.name.split(" ")[1] || "";
      $("#driverphoneNumber").value = item.details.phoneNumber || "";
      $("#driverGender").value = item.details.gender;
      $("#driverDob").value = toDateOnlyString(item.details.dob);
      $("#driverAddress").value = item.details.address;
      $("#driverAvatarPreview").src =
        item.details.avatar || "avatar_placeholder.png";

      $('#driverLicenseForm button[type="submit"]').style.display = "none";
    } else if (item.type === "Firearms License") {
      // ✅ nhánh mới
      fromPolicePanelFL = true;
      hide($("#idCardView"));
      hide(driverLicenseForm);
      show(firearmsLicenseForm);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#firearmsLastName").value = item.name.split(" ")[0] || "";
      $("#firearmsFirstName").value = item.name.split(" ")[1] || "";
      $("#firearmsPhoneNumber").value = item.details.phoneNumber || "";
      $("#firearmsGender").value = item.details.gender;
      $("#firearmsDob").value = toDateOnlyString(item.details.dob);
      $("#firearmsAddress").value = item.details.address;
      $("#firearmsAvatarPreview").src =
        item.details.avatar || "avatar_placeholder.png";

      $('#firearmsLicenseForm button[type="submit"]').style.display = "none";
    }

    disableEditing();
  };

  window.showSubmissionDetailById = (id) => {
    const item = realSubmissions.find((sub) => sub.id === id);
    if (!item) {
      showPopupMessage("Không tìm thấy đơn này.");
      return;
    }

    hide($("#policePanelView"));

    if (item.type === "ID Card") {
      fromPolicePanel = true;
      show($("#idCardView"));
      show(idCardForm);
      hide(documentSelectionView);
      hide(carouselSection);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#lastName").value = item.name.split(" ")[0] || "";
      $("#firstName").value = item.name.split(" ")[1] || "";
      $("#phoneNumber").value = item.details.phoneNumber || "";
      $("#gender").value = item.details.gender;
      $("#dob").value = toDateOnlyString(item.details.dob);
      $("#address").value = item.details.address;
      $("#features").value = item.details.features;
      $("#avatarPreview").src = item.details.avatar || "avatar_placeholder.png";

      hide(submitBtn);
    } else if (item.type === "Driver License") {
      fromPolicePanelDL = true;
      hide($("#idCardView"));
      hide(firearmsLicenseForm);
      show(driverLicenseForm);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#driverLastName").value = item.name.split(" ")[0] || "";
      $("#driverFirstName").value = item.name.split(" ")[1] || "";
      $("#driverphoneNumber").value = item.details.phoneNumber || "";
      $("#driverGender").value = item.details.gender;
      $("#driverDob").value = toDateOnlyString(item.details.dob);
      $("#driverAddress").value = item.details.address;
      $("#driverAvatarPreview").src =
        item.details.avatar || "avatar_placeholder.png";

      $('#driverLicenseForm button[type="submit"]').style.display = "none";
    } else if (item.type === "Firearms License") {
      // ✅ nhánh mới
      fromPolicePanelFL = true;
      hide($("#idCardView"));
      hide(driverLicenseForm);
      show(firearmsLicenseForm);
      updateTitle("Xem chi tiết đơn đăng ký");

      $("#firearmsLastName").value = item.name.split(" ")[0] || "";
      $("#firearmsFirstName").value = item.name.split(" ")[1] || "";
      $("#firearmsPhoneNumber").value = item.details.phoneNumber || "";
      $("#firearmsGender").value = item.details.gender;
      $("#firearmsDob").value = toDateOnlyString(item.details.dob);
      $("#firearmsAddress").value = item.details.address;
      $("#firearmsAvatarPreview").src =
        item.details.avatar || "avatar_placeholder.png";

      $('#firearmsLicenseForm button[type="submit"]').style.display = "none";
    }

    disableEditing();
  };

  window.approveSubmission = (id) => {
    const item = realSubmissions.find((sub) => sub.id === id);
    if (!item) return showPopupMessage("Không tìm thấy đơn này.");
    if (item.status !== "pending")
      return showPopupMessage("Đơn này đã được xử lý.");

    fetch(`https://${GetParentResourceName()}/approveSubmission`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ type: item.type, id: item.id }),
    }).then(() => {
      showPopupMessage(`Đã duyệt đơn của ${item.name}!`);
      item.status = "approved";

      const row = document
        .querySelector(`button[data-id="${item.id}"]`)
        ?.closest("tr");
      if (row) {
        const tag = row.querySelector(".status-tag");
        tag.textContent = "approved";
        tag.className = "status-tag approved";
        row.querySelectorAll("button").forEach((b) => (b.disabled = true));
      }
    });
  };

  window.rejectSubmission = (id) => {
    const item = realSubmissions.find((sub) => sub.id === id);
    if (!item) return showPopupMessage("Không tìm thấy đơn này.");
    if (item.status !== "pending")
      return showPopupMessage("Đơn này đã được xử lý rồi.");

    fetch(`https://${GetParentResourceName()}/rejectSubmission`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ type: item.type, id: item.id }),
    }).then(() => {
      showPopupMessage(`Đã từ chối đơn của ${item.name}!`);
      item.status = "rejected";

      const row = document
        .querySelector(`button[data-id="${item.id}"]`)
        ?.closest("tr");
      if (row) {
        const tag = row.querySelector(".status-tag");
        tag.textContent = "rejected";
        tag.className = "status-tag rejected";
        row.querySelectorAll("button").forEach((b) => (b.disabled = true));
      }
    });
  };

  // Avatar URL modal
  const setupAvatarClick = (imgSel, inputName) => {
    const img = $(imgSel);
    img.style.cursor = "pointer";
    img.addEventListener("click", () => {
      currentTargetAvatar = img;
      currentTargetInputName = inputName;
      avatarURLModal.classList.remove("hidden");
      avatarURLInput.value = "";
    });
  };
  setupAvatarClick("#avatarPreview", "avatar");
  setupAvatarClick("#driverAvatarPreview", "avatar");
  setupAvatarClick("#firearmsAvatarPreview", "avatar");

  saveAvatarURL.onclick = () => {
    const url = avatarURLInput.value.trim();
    if (url.startsWith("http") && currentTargetAvatar) {
      currentTargetAvatar.src = url;
      let input = $(`input[name="${currentTargetInputName}"]`);
      if (!input) {
        input = document.createElement("input");
        input.type = "hidden";
        input.name = currentTargetInputName;
        currentTargetAvatar.closest("form")?.appendChild(input);
      }
      input.value = url;
    }
    avatarURLModal.classList.add("hidden");
    currentTargetAvatar = null;
    currentTargetInputName = null;
  };
  closeAvatarBtns.forEach(
    (sel) =>
      ($(sel).onclick = () => {
        avatarURLModal.classList.add("hidden");
        currentTargetAvatar = null;
        currentTargetInputName = null;
      })
  );

  const searchInput = document.getElementById("searchSubmissions");
  if (searchInput) {
    searchInput.addEventListener("input", () => {
      const keyword = searchInput.value.trim().toLowerCase();
      const filtered = realSubmissions.filter((item) =>
        item.name.toLowerCase().includes(keyword)
      );
      renderPoliceSubmissionsFromData(filtered, true);
    });
  }

  // ID CARDsetTimeout(() => {
  window.addEventListener("message", function (event) {
    const data = event.data;
    // console.log("[DEBUG] 📩 NUI nhận message:", JSON.stringify(data, null, 2));

    // ✅ Hiển thị ID Card
    if (data.type === "showIDCard") {
      const idUI = document.getElementById("idCardUI");
      if (!idUI) {
        console.warn("[DEBUG] ❌ Không tìm thấy phần tử ID Card UI.");
        return;
      }

      // // console.log(
      //   `[DEBUG] 🎫 Hiển thị ID: ${data.firstname} ${data.lastname} | Viewer: ${
      //     data.viewer || "unknown"
      //   }`
      // );
      idUI.classList.remove("hidden");

      if (data.viewer === "target") {
        hideNearbyListUI();
      }

      document.getElementById("avatarField").src =
        data.avatar || data.avatar_url || "avatar_placeholder.png";
      document.getElementById("firstnameField").innerText =
        data.firstname || "";
      document.getElementById("firstnameField2").innerText =
        data.firstname || "";
      document.getElementById("lastnameField").innerText = data.lastname || "";
      document.getElementById("dobField").innerText = data.dob || "";

      const genderValue = data.gender?.toLowerCase?.() || "";
      document.getElementById("genderField").innerText = genderValue.includes(
        "nam"
      )
        ? "M"
        : "F";

      document.getElementById("nationalityField").innerText = "USA";
      document.getElementById("issuedField").innerText = data.issued || "";
      document.getElementById("expiredField").innerText = data.expired || "";
      document.getElementById("idField").innerText = data.id || "N/A";
      document.getElementById("addressField").innerText = data.address || "";

      // ⏳ Tự ẩn sau 10 giây
      setTimeout(() => {
        idUI.classList.add("hidden");
        fetch(`https://${GetParentResourceName()}/closeIdCard`, {
          method: "POST",
        });
      }, 10000);
    }

    // ✅ Hiển thị Driver License
    if (data.type === "showDriverLicense") {
      const dlUI = document.getElementById("driverLicenseUI");
      if (!dlUI) {
        console.warn("[DEBUG] ❌ Không tìm thấy phần tử Driver License UI.");
        return;
      }

      // // console.log(
      //   `[DEBUG] 🪪 Hiển thị Driver License: ${data.firstname} ${data.lastname}`
      // );
      dlUI.classList.remove("hidden");

      (
        document.getElementById("driverAvatarField") ||
        document.querySelector("#driverLicenseUI img.flag-underlay")
      ).src = data.avatar || data.avatar_url || "avatar_placeholder.png";
      document.getElementById("driverFirstnameField").innerText =
        data.firstname || "";
      document.getElementById("driverLastnameField").innerText =
        data.lastname || "";
      document.getElementById("driverDobField").innerText = data.dob || "";
      document.getElementById("driverGenderField").innerText =
        data.gender || "";
      document.getElementById("driverLicenseClassField").innerText =
        data.class || "N/A";
      document.getElementById("driverIssuedField").innerText =
        data.issued || "";
      document.getElementById("driverExpiredField").innerText =
        data.expired || "";
      document.getElementById("driverIdField").innerText = data.id || "N/A";
      document.getElementById("driverAddressField").innerText =
        data.address || "";
      document.getElementById("driverSignatureField").innerText =
        data.firstname || "";

      // ⏳ Tự ẩn sau 10 giây
      setTimeout(() => {
        dlUI.classList.add("hidden");
        fetch(`https://${GetParentResourceName()}/closeDriverLicense`, {
          method: "POST",
        });
      }, 10000);
    }

    // ✅ Hiển thị Firearms License
    if (data.type === "showFirearmsLicense") {
      const faUI = document.getElementById("firearmsLicenseUI");
      if (!faUI) {
        console.warn("[DEBUG] ❌ Không tìm thấy phần tử Firearms License UI.");
        return;
      }

      faUI.classList.remove("hidden");

      // avatar + các trường
      document.getElementById("firearmsAvatarField").src =
        data.avatar || data.avatar_url || "avatar_placeholder.png";
      document.getElementById("firearmsFirstnameField").innerText =
        data.firstname || "";
      document.getElementById("firearmsLastnameField").innerText =
        data.lastname || "";

      document.getElementById("firearmsDobField").innerText = data.dob || "";
      document.getElementById("firearmsGenderField").innerText =
        data.gender || "";
      document.getElementById("firearmsIssuedField").innerText =
        data.issued || "";
      document.getElementById("firearmsExpiredField").innerText =
        data.expired || "";
      document.getElementById("firearmsIdField").innerText = data.id || "N/A";
      document.getElementById("firearmsAddressField").innerText =
        data.address || "";

      // ⏳ Tự ẩn sau 10 giây
      setTimeout(() => {
        faUI.classList.add("hidden");
        fetch(`https://${GetParentResourceName()}/closeFirearmsLicense`, {
          method: "POST",
        });
      }, 10000);
    }
  });
})();

window.closeNearbyPanel = function () {
  document.getElementById("nearbyPanelWrapper").classList.add("hidden");
  fetch(`https://${GetParentResourceName()}/closeNearbyList`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: "{}",
  });
};

function hideNearbyListUI() {
  // console.log("[DEBUG] 📦 Ẩn UI Danh Sách ID (nearbyPanelWrapper)");

  const nearbyPanel = document.getElementById("nearbyPanelWrapper");
  if (nearbyPanel) {
    nearbyPanel.classList.add("hidden");
    // console.log("[DEBUG] ✅ Đã ẩn nearbyPanelWrapper");
  }

  fetch(`https://${GetParentResourceName()}/closeNearbyList`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: "{}",
  }).then(() => {
    // console.log("[DEBUG] ✅ Gửi closeNearbyList thành công");
  });
}
