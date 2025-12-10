// ✅ Tối ưu hóa bởi ChatGPT

function setStatusBar(selector, percent) {
  const fill = document.querySelector(selector);
  if (!fill) return;

  fill.style.height = `${percent}%`;
  fill.style.borderRadius = percent >= 100 ? "8px" : "0 0 8px 8px";
}

function updateBarGroup(percent) {
  const barCols = document.querySelectorAll(".bar-column");
  const activeBars = Math.round((percent / 100) * barCols.length);

  barCols.forEach((col, i) => {
    const barPercent = ((i + 1) / barCols.length) * 100;
    col.style.backgroundColor =
      i < activeBars ? (barPercent <= 90 ? "#73d0ff" : "#ff3838") : "#444";
  });
}

function setSeatbeltStatus(isOn) {
  const icon = document.getElementById("seatbelt-icon");
  if (icon)
    icon.src = isOn ? "icons/seatbelt-green.png" : "icons/seatbelt-red.png";
}

function updateSpeedDisplay(speed) {
  const padded = String(speed).padStart(3, "0");
  const digits = [padded[0], padded[1], padded[2]];
  const elements = [
    document.getElementById("digit-1"),
    document.getElementById("digit-2"),
    document.getElementById("digit-3"),
  ];

  const isAllZero = padded === "000";
  let firstNonZeroFound = false;

  for (let i = 0; i < 3; i++) {
    const el = elements[i];
    const digit = digits[i];

    el.textContent = digit;

    if (isAllZero) {
      el.classList.add("dim");
    } else {
      if (!firstNonZeroFound && digit !== "0") {
        firstNonZeroFound = true;
      }

      if (firstNonZeroFound) {
        el.classList.remove("dim");
      } else {
        el.classList.add("dim");
      }
    }
  }
}

function updateFuelLevel(percent) {
  const fill = document.getElementById("fuel-fill");
  if (!fill || percent === undefined || percent === null || percent < 0) {
    fill.style.width = "0%";
    fill.style.backgroundColor = "transparent"; // Ẩn màu
    return;
  }
  const clamped = Math.max(0, Math.min(100, percent));
  fill.style.width = `${clamped}%`;
  fill.style.backgroundColor =
    clamped <= 25 ? "#ff0000" : clamped <= 50 ? "#ffe100" : "#ffffff";
}

function setMicActive(isActive) {
  const micBox = document.getElementById("mic-box");
  if (micBox) micBox.classList.toggle("active", isActive);
}

window.addEventListener("message", (event) => {
  const data = event.data;

  if (data.action === "hide") {
    document.body.style.display = "none";
  } else if (data.action === "show") {
    document.body.style.display = "block";
  }

  switch (data.action) {
    case "show":
      document.querySelector(".wrapper").style.display = "block";
      break;
    case "micTalking":
      setMicTalking(data.talking);
      break;
    case "hide":
      document.querySelector(".wrapper").style.display = "none";
      break;
    case "updateStatus":
      updateAllStatus(data);
      break;
    case "updateAll":
      if (data.data) updateAllStatus(data.data);
      break;
    case "updateMic":
      if (typeof data.mic === "number") setStatusBar(".mic-fill", data.mic);
      break;
    case "toggleVehicleUI": {
      const ui = document.getElementById("vehicle-ui");
      if (ui) ui.style.display = data.show ? "block" : "none";
      break;
    }
    case "toggleVehicleStats": {
        const ui = document.getElementById("vehicle-ui");
        if (ui) {
            if (data.show) {
                ui.classList.remove("hide-stats");
            } else {
                ui.classList.add("hide-stats");
            }
        }
        break;
    }
    case "updateStreet":
      updateStreetDisplay(data.direction, data.street);
      break;
    case "updateSpeed":
      if (typeof data.speed === "number") updateSpeedDisplay(data.speed);
      if (typeof data.speedBar === "number") updateBarGroup(data.speedBar);
      if (typeof data.fuel === "number") updateFuelLevel(data.fuel);
      break;
    case "updateSeatbelt": {
      const icon = document.getElementById("seatbelt-icon");
      if (icon)
        icon.src = data.status
          ? "icons/seatbelt-green.png"
          : "icons/seatbelt-red.png";
      break;
    }
  }
});

function setMicTalking(isTalking) {
  const micIcon = document.querySelector(".mic-icon");
  const wrapper = micIcon?.parentElement;

  //console.log("[MIC DEBUG] Nhận micTalking:", isTalking); // ✅ Log ra

  if (wrapper) {
    wrapper.classList.toggle("mic-talking", isTalking);
  }
}

function updateAllStatus(status) {
  if (typeof status.health === "number")
    setStatusBar(".heart-fill", status.health);
  if (typeof status.armor === "number")
    setStatusBar(".shield-fill", status.armor);
  if (typeof status.hunger === "number")
    setStatusBar(".burger-fill", status.hunger);
  if (typeof status.thirst === "number")
    setStatusBar(".water-fill", status.thirst);
  if (typeof status.oxy === "number") setStatusBar(".lungs-fill", status.oxy);
  if (typeof status.direction === "string" || typeof status.street === "string")
    updateStreetDisplay(status.direction, status.street);
}

function updateStreetDisplay(direction, street) {
  const compass = document.querySelector(".street-name-label .compass");
  const streetEl = document.querySelector(".street-name-label .street-text");
  if (compass && typeof direction === "string") compass.textContent = direction;
  if (streetEl && typeof street === "string")
    streetEl.textContent = street.toUpperCase();
}

// file html/script.js
const allowedResolutions = [
  { width: 1920, height: 1080 },
  { width: 1600, height: 900 }
];

function scaleHUD() {
  const wrapper = document.querySelector(".wrapper");
  if (!wrapper) return;

  const currentWidth = window.innerWidth;
  const currentHeight = window.innerHeight;

  const isAllowed = allowedResolutions.some(
    (res) => res.width === currentWidth && res.height === currentHeight
  );

  if (isAllowed) {
    wrapper.style.transform = `scale(${currentWidth / 1920}, ${
      currentHeight / 1080
    })`;
  } else {
    wrapper.style.transform = "scale(1)";
  }
}

window.addEventListener("resize", scaleHUD);

window.addEventListener("load", () => {
  scaleHUD();
  const payload = {
    width: window.innerWidth,
    height: window.innerHeight,
  };
  fetch(`https://${GetParentResourceName()}/setResolution`, {
    method: "POST",
    headers: { "Content-Type": "application/json; charset=UTF-8" },
    body: JSON.stringify(payload),
  }).catch(console.error);
});
