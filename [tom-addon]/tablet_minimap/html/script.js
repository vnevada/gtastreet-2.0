// ===== NUI helper =====
const post = (name, data = {}) =>
  fetch(`https://${window.RES_NAME}/${name}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(data),
  }).catch(() => {});

// ===== DOM =====
const tablet = document.getElementById("tablet");
const btnClose = document.getElementById("btnClose");
const dragHandle = document.getElementById("dragHandle");

// ===== Leaflet state =====
let map,
  imageLayer,
  created = false;
let baseZoom = null;
const IMAGE_URL = "map.jpg";
let IMG_W = null,
  IMG_H = null;

// ===== Markers & line =====
let pointMarker = null; // Điểm A (điểm chính)
let secondMarker = null; // Điểm B (điểm thứ 2)
let routeLine = null; // Polyline đứt quãng A-B
let awaitingSecond = false;

// ===== UI hint =====
let hintEl = null;
function showHint(text) {
  if (!hintEl) {
    hintEl = document.createElement("div");
    hintEl.style.position = "fixed";
    hintEl.style.left = "50%";
    hintEl.style.bottom = "18px";
    hintEl.style.transform = "translateX(-50%)";
    hintEl.style.padding = "8px 12px";
    hintEl.style.border = "1px solid rgba(255,255,255,.25)";
    hintEl.style.background = "rgba(0,0,0,.55)";
    hintEl.style.color = "#fff";
    hintEl.style.borderRadius = "10px";
    hintEl.style.fontSize = "13px";
    hintEl.style.zIndex = "99999";
    document.body.appendChild(hintEl);
  }
  hintEl.textContent = text;
  hintEl.style.display = "block";
}
function hideHint() {
  if (hintEl) hintEl.style.display = "none";
}

// ===== Helpers =====
function removeAllPoints() {
  if (routeLine) {
    map.removeLayer(routeLine);
    routeLine = null;
  }
  if (secondMarker) {
    map.removeLayer(secondMarker);
    secondMarker = null;
  }
  if (pointMarker) {
    map.removeLayer(pointMarker);
    pointMarker = null;
  }
}

function drawOrUpdateRoute() {
  if (!map) return;
  if (pointMarker && secondMarker) {
    const a = pointMarker.getLatLng();
    const b = secondMarker.getLatLng();
    if (!routeLine) {
      routeLine = L.polyline([a, b], {
        weight: 2,
        opacity: 0.95,
        dashArray: "8 8",
      }).addTo(map);
    } else {
      routeLine.setLatLngs([a, b]);
    }
  } else if (routeLine) {
    map.removeLayer(routeLine);
    routeLine = null;
  }
}

function enableManualDragForCircle(marker, onDragged) {
  // circleMarker không có draggable sẵn -> kéo thủ công
  let dragging = false;
  let dragMove;
  marker.on("mousedown", (e) => {
    dragging = true;
    L.DomEvent.stopPropagation(e);
    dragMove = (ev) => {
      if (!dragging) return;
      if (ev.latlng) {
        marker.setLatLng(ev.latlng);
        marker.__lastLatLng = ev.latlng;
        if (onDragged) onDragged(ev.latlng);
      }
    };
    map.on("mousemove", dragMove);
    map.once("mouseup", () => {
      dragging = false;
      map.off("mousemove", dragMove);
    });
  });
}

// ===== Điểm A =====
function createOrMovePoint(latlng) {
  if (!map) return;

  if (!pointMarker) {
    pointMarker = L.circleMarker(latlng, {
      radius: 6,
      weight: 2,
      fill: true,
      fillOpacity: 1,
    }).addTo(map);

    pointMarker.__lastLatLng = latlng;

    // Popup A: Set Way Point + Xóa
    pointMarker.bindPopup(
      `<div style="display:flex;gap:8px;align-items:center;min-width:260px">
         <div style="font-weight:700">Điểm A</div>
         <div style="margin-left:auto;display:flex;gap:8px">
           <button id="pp-setwp" style="padding:4px 8px;border:1px solid rgba(255,255,255,.2);background:transparent;color:#fff;border-radius:6px;cursor:pointer">Set Way Point</button>
           <button id="pp-remove" style="padding:4px 8px;border:1px solid rgba(255,255,255,.2);background:transparent;color:#fff;border-radius:6px;cursor:pointer">Xóa</button>
         </div>
       </div>`,
      { closeButton: false, autoClose: false, closeOnClick: false }
    );

    // Kéo thả A
    enableManualDragForCircle(pointMarker, () => {
      drawOrUpdateRoute();
    });

    // Contextmenu xoá A (và cả B + line)
    pointMarker.on("contextmenu", () => removeAllPoints());

    // Gắn handler nút popup
    pointMarker.on("popupopen", () => {
      const btnRemove = document.getElementById("pp-remove");
      if (btnRemove) {
        btnRemove.addEventListener("click", (ev) => {
          ev.stopPropagation();
          removeAllPoints();
        });
      }

      const btnSetWp = document.getElementById("pp-setwp");
      if (btnSetWp) {
        btnSetWp.addEventListener("click", async (ev) => {
          ev.stopPropagation();
          if (!pointMarker || !pointMarker.__lastLatLng) return;
          const { lat, lng } = pointMarker.__lastLatLng;

          // Gửi waypoint A (tùy chọn, nếu bạn muốn bên Lua đặt waypoint game)
          try {
            await post("setWaypoint", { px: lng, py: lat });
          } catch (e) {}

          // Bật chế độ chọn điểm B
          startSelectSecond();
        });
      }
    });

    pointMarker.openPopup();
  } else {
    pointMarker.setLatLng(latlng);
    pointMarker.__lastLatLng = latlng;
    pointMarker.openPopup();
    drawOrUpdateRoute();
  }
}

// ===== Điểm B =====
function startSelectSecond() {
  // Clear B+line cũ để chọn lại
  if (routeLine) {
    map.removeLayer(routeLine);
    routeLine = null;
  }
  if (secondMarker) {
    map.removeLayer(secondMarker);
    secondMarker = null;
  }
  awaitingSecond = true;
  map.getContainer().style.cursor = "crosshair";
  showHint("Chọn điểm B trên minimap để nối đường (nhấp một lần).");
}

async function setSecondPoint(latlng) {
  if (!map) return;

  if (!secondMarker) {
    secondMarker = L.circleMarker(latlng, {
      radius: 6,
      weight: 2,
      fill: true,
      fillOpacity: 1,
    }).addTo(map);
    secondMarker.__lastLatLng = latlng;

    // Popup B: chỉ có Xóa B
    secondMarker.bindPopup(
      `<div style="display:flex;gap:8px;align-items:center;min-width:160px">
         <div style="font-weight:700">Điểm B</div>
         <button id="ppb-remove" style="margin-left:auto;padding:4px 8px;border:1px solid rgba(255,255,255,.2);background:transparent;color:#fff;border-radius:6px;cursor:pointer">Xóa</button>
       </div>`,
      { closeButton: false, autoClose: false, closeOnClick: false }
    );

    // Kéo thả B
    enableManualDragForCircle(secondMarker, () => {
      drawOrUpdateRoute();
    });

    // Xóa nhanh B (và line)
    secondMarker.on("contextmenu", () => {
      if (routeLine) {
        map.removeLayer(routeLine);
        routeLine = null;
      }
      if (secondMarker) {
        map.removeLayer(secondMarker);
        secondMarker = null;
      }
    });

    secondMarker.on("popupopen", () => {
      const btn = document.getElementById("ppb-remove");
      if (btn) {
        btn.addEventListener("click", (ev) => {
          ev.stopPropagation();
          if (routeLine) {
            map.removeLayer(routeLine);
            routeLine = null;
          }
          if (secondMarker) {
            map.removeLayer(secondMarker);
            secondMarker = null;
          }
        });
      }
    });
  } else {
    secondMarker.setLatLng(latlng);
    secondMarker.__lastLatLng = latlng;
  }

  // Vẽ/Update line
  drawOrUpdateRoute();

  // Tắt chế độ chọn
  awaitingSecond = false;
  map.getContainer().style.cursor = "";
  hideHint();

  // (Tùy chọn) Gửi cả cặp A-B về Lua
  try {
    if (pointMarker && secondMarker) {
      const a = pointMarker.__lastLatLng,
        b = secondMarker.__lastLatLng;
      await post("setWaypointPair", {
        ax: a.lng,
        ay: a.lat,
        bx: b.lng,
        by: b.lat,
      });
    }
  } catch (e) {}
}

// ===== Map init =====
function initMap() {
  if (created) return;

  const img = new Image();
  img.onload = () => {
    IMG_W = img.naturalWidth;
    IMG_H = img.naturalHeight;

    const bounds = L.latLngBounds([
      [0, 0],
      [IMG_H, IMG_W],
    ]);

    map = L.map("map", {
      crs: L.CRS.Simple,
      zoomSnap: 1,
      zoomDelta: 1,
      zoomControl: true,
      attributionControl: false,
      scrollWheelZoom: true,
      doubleClickZoom: true,
      dragging: true,
      inertia: false,
      maxBoundsViscosity: 1.0,
    });

    imageLayer = L.imageOverlay(IMAGE_URL, bounds).addTo(map);

    // Fit toàn ảnh -> lấy zoom "vừa khít", rồi đặt mặc định = x2
    map.fitBounds(bounds, { animate: false });
    const fitted = map.getZoom();
    baseZoom = fitted - 1;

    // Giới hạn zoom ±2 nấc quanh base
    map.setMinZoom(baseZoom - 2);
    map.setMaxZoom(baseZoom + 2);

    // Khóa pan trong biên
    map.setMaxBounds(bounds);

    // Đặt về giữa ảnh ở mức mặc định
    map.setView([IMG_H / 2, IMG_W / 2], baseZoom, { animate: false });

    // Clamp trong bounds
    const clamp = () => map.panInsideBounds(bounds, { animate: false });
    map.on("drag", clamp);
    map.on("zoomend", clamp);
    map.on("resize", clamp);

    // Click map
    map.on("click", (e) => {
      if (awaitingSecond) {
        // Đang chờ chọn điểm B -> không di chuyển A
        setSecondPoint(e.latlng);
      } else {
        // Bình thường: tạo/di chuyển điểm A
        createOrMovePoint(e.latlng);
        if (pointMarker) pointMarker.__lastLatLng = e.latlng;
      }
    });

    // Chuột phải map: xoá hết
    map.on("contextmenu", () => removeAllPoints());

    created = true;
    setTimeout(() => map.invalidateSize(), 0);
  };
  img.src = IMAGE_URL;
}

// ===== Open/Close UI =====
function openUI() {
  tablet.classList.remove("hidden");
  initMap();

  if (created && map && baseZoom != null) {
    map.setMinZoom(baseZoom - 2);
    map.setMaxZoom(baseZoom + 2);
    map.setView([IMG_H / 2, IMG_W / 2], baseZoom, { animate: false });
    setTimeout(() => map.invalidateSize(), 0);
  }
}
function closeUI() {
  tablet.classList.add("hidden");
  post("close");
  awaitingSecond = false;
  map && (map.getContainer().style.cursor = "");
  hideHint();
}

// Nút X
btnClose.addEventListener("click", closeUI);

// Kéo cả tablet (giữ logic cũ)
(function enableDrag(el, handle) {
  let sx = 0,
    sy = 0,
    dragging = false;
  function onDown(e) {
    const rect = el.getBoundingClientRect();
    if (getComputedStyle(el).transform !== "none") {
      el.style.transform = "none";
      el.style.left = rect.left + "px";
      el.style.top = rect.top + "px";
    }
    dragging = true;
    const r = el.getBoundingClientRect();
    const cx = e.touches ? e.touches[0].clientX : e.clientX;
    const cy = e.touches ? e.touches[0].clientY : e.clientY;
    sx = cx - r.left;
    sy = cy - r.top;

    document.addEventListener("mousemove", onMove);
    document.addEventListener("mouseup", onUp);
    document.addEventListener("touchmove", onMove);
    document.addEventListener("touchend", onUp);
  }
  function onMove(e) {
    if (!dragging) return;
    const cx = e.touches ? e.touches[0].clientX : e.clientX;
    const cy = e.touches ? e.touches[0].clientY : e.clientY;
    el.style.left = cx - sx + "px";
    el.style.top = cy - sy + "px";
    el.style.right = "auto";
    el.style.bottom = "auto";
    el.style.position = "absolute";
  }
  function onUp() {
    dragging = false;
    document.removeEventListener("mousemove", onMove);
    document.removeEventListener("mouseup", onUp);
    document.removeEventListener("touchmove", onMove);
    document.removeEventListener("touchend", onUp);
  }
  handle.addEventListener("mousedown", onDown);
  handle.addEventListener("touchstart", onDown);
})(tablet, dragHandle);

// Lắng nghe message từ Lua
window.addEventListener("message", (e) => {
  const d = e.data;
  if (!d || !d.action) return;
  if (d.action === "open") openUI();
  if (d.action === "close") closeUI();
});

// ESC để đóng
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape") closeUI();
});
