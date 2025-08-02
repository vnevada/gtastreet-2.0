const locationCoords = {
  // ✅ Supply Points (1 điểm cho mỗi loại)
  "Supply Drink": [618.5, 4536.0],
  "Supply Food": [727.0, 3885.5],
  "Supply Clothes": [755.0, 3883.0],
  "Supply Alcohol": [4019.0, 2500.0],
  "Supply Weapons": [469.0, 3924.0],
  "Supply Drugs": [5523.0, 4632.0],
  "Supply Eggs": [3412.0, 4701.0],

  // ✅ Order Points
  "Order Drink - Davis LTD 24/7": [1515.0, 3728.0],
  "Order Drink - Strawberry LTD": [1807.0, 3760.0],
  "Order Clothes - Strawberry Cloth": [1723.0, 3803.5],
  "Order Drink - Strawberry Club": [1831.0, 3858.0],
  "Order Drink - Little Seoul LTD": [2066.0, 3295.0],
  "Order Food - Strawberry LTD": [1801.0, 3767.0],
  "Order Food - Little Seoul Res": [2194.0, 3410.0],
  "Order Clothes - Rockford Hills": [2560.5, 3306.0],
  "Order Clothes - Morningwood Clo": [2492.0, 2828.0],
  "Order Drink - Downtown LS": [2894.0, 3991.0],
  "Order Food - Downtown Vinewoo": [2869.0, 3820.0],
  "Order Eggs - Little Seoul": [2173.0, 3430.0],
  "Order Eggs - Downtown Vinewoo": [2747.0, 4126.0],
  "Order Eggs - Davis Lucky": [1696.0, 3860.0],
  "Order Drugs - Burton Weed": [2626.0, 3692.0],
  "Order Drugs - Vespuci Beach": [1633.0, 2995.0],
  "Order Weapons - Pillbox Hill": [1935.0, 3759.0],
  "Order Weapons - Little Seoul": [1935.0, 3759.0],
  "Order Weapons - Rockfords Hill": [2406.0, 2904.0],
  "Order Alcohol - Strawberry Ave": [1802.0, 3839.0],
  "Order Alcohol - West Vinewood": [2869.0, 3384.0],
};

let ResourceName = "trucker";
let map;
let bounds;

window.addEventListener("message", function (event) {
  var data = event.data;
  if (data.clear == true) {
    $(".content").empty();
  }
  if (data.display == true) {
    $(".container").show();
  }
  if (data.display == false) {
    $(".container").fadeOut(100);
  }
});

document.addEventListener("DOMContentLoaded", function () {
  $(".container").hide();

  bounds = [
    [0, 0],
    [8192, 8192],
  ];
});

function CloseMenu() {
  $.post("https://vTrucker/CloseMenu");
  $(".container").fadeOut();
  $(".header").empty();
  $(".content").empty();
}

function CheckShipment(type) {
  $.post(`https://vTrucker/check-shipment`, JSON.stringify({ type: type }));
}

function FindShipment(id, type) {
  $.post(
    `https://vTrucker/find-shipment`,
    JSON.stringify({ id: id, type: type })
  );
}

function SelectedMenu(type, id, item) {
  if (type == "supply") {
    $.post(
      `https://vTrucker/trucker-selected-supply`,
      JSON.stringify({ id: id, item: item })
    );
  } else if (type == "order") {
    $.post(
      `https://vTrucker/trucker-selected-order`,
      JSON.stringify({ id: id })
    );
  }
}

window.addEventListener("message", function (event) {
  var data = event.data;
  if (data.display === true && data.check === false) {
    if (data.type == "supply") {
      if (data.nav == true) {
        $(".header").empty(``);
        $(".header").append(`<p>Start Shipment > Lựa chọn nguồn hàng</p>`);
        $(".content").empty();
        $(".content").append(`
                    <table id="nav">
                        <tr>
                            <th>Kho lấy hàng</th>
                            <th>Đang bán</th>
                            <th>Đang có</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `);
        $(".footer").empty();
        $(".footer").append(
          `<a>Hãy lựa chọn nguồn hàng bạn muốn mua để bán cho các doanh nghiệp</a>`
        );
      } else {
        $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                        <td><button class="button buttonEntered" onclick="SelectedMenu('supply' ,'${data.id}', '${data.item}')">Chọn</button></td>
                    </tr>
                `);
      }
    }

    if (data.type == "order") {
      if (data.nav == true) {
        $(".header").empty(``);
        $(".header").append(`<p>Start Shipment > Lựa chọn đơn hàng</p>`);
        $(".content").empty();
        $(".content").append(`
                    <table id="nav">
                        <tr>
                            <th>Doanh nghiệp</th>
                            <th>Đặt hàng</th>
                            <th>Đang cần</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `);
        $(".footer").empty();
        $(".footer").append(
          `<a>Hãy lựa chọn doanh nghiệp phù hợp để tiếp tục</a>`
        );
      } else {
        $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                        <td><button class="button buttonEntered" onclick="SelectedMenu('order', '${data.id}', '${data.item}')">Chọn</button></td>
                    </tr>
                `);
      }
    }
  }
  if (data.display === true && data.check === true) {
    if (data.type == "supply") {
      if (data.nav == true) {
        $(".header").empty(``);
        $(".header").append(`<p>Start Shipment > Kiểm tra nguồn hàng</p>`);
        $(".content").empty();
        $(".content").append(`
                    <table id="nav">
                        <tr>
                            <th>Kho lấy hàng</th>
                            <th>Đang bán</th>
                            <th>Đang có</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                        </tr>
                    </table>
                `);
        $(".footer").empty();
        $(".footer").append(`
                    <button class="button buttonEntered" onclick="CheckShipment('order')">Check Order</button>
                `);
      } else {
        $("#nav").append(`
                    <tr onclick="FindShipment(${data.id}, 'supply')">
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                    </tr>
                `);
      }
    }

    if (data.type == "order") {
      if (data.nav == true) {
        $(".header").empty(``);
        $(".header").append(`<p>Start Shipment > Kiểm tra đơn hàng</p>`);
        $(".content").empty();
        $(".content").append(`
                    <table id="nav">
                        <tr>
                            <th>Doanh nghiệp</th>
                            <th>Đặt hàng</th>
                            <th>Đang cần</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                        </tr>
                    </table>
                `);
        $(".footer").empty();
        $(".footer").append(`
                    <button class="button buttonEntered" onclick="CheckShipment('supply')">Check Supply</button>
                `);
      } else {
        $("#nav").append(`
                    <tr onclick="FindShipment(${data.id}, 'order')">
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                    </tr>
                `);
      }
    }
  }
});

// Lắng nghe yêu cầu show UI mới từ Lua
window.addEventListener("message", function (event) {
  const data = event.data;

  if (data.action === "showShipmentUI") {
    $(".shipment-ui").css("display", "flex").hide().fadeIn(200);

    setTimeout(() => {
      // Khởi tạo 1 lần duy nhất
      if (!map) {
        map = L.map("map", {
          crs: L.CRS.Simple,
          minZoom: -3,
          maxZoom: 1,
          zoom: -1,
          maxBounds: bounds,
          maxBoundsViscosity: 1.0,
          attributionControl: false,
          zoomControl: false,
          scrollWheelZoom: true,
          doubleClickZoom: false,
          boxZoom: false,
          keyboard: false,
          dragging: true,
          touchZoom: false,
        });

        L.control
          .attribution({
            prefix: false, // bỏ chữ "Leaflet"
          })
          .addTo(map)
          .setPrefix("")
          .addAttribution("Los Santos Map");

        L.imageOverlay("img/gta-map.jpg", bounds).addTo(map);
      }

      map.invalidateSize(); // BẮT BUỘC

      // Khi click vào bản đồ, hiển thị toạ độ điểm được click
      map.on("click", function (e) {
        const clickedX = e.latlng.lng.toFixed(2);
        const clickedY = e.latlng.lat.toFixed(2);

        // Popup tại điểm click
        L.popup()
          .setLatLng(e.latlng)
          .setContent(`📍 Toạ độ: X: ${clickedX}, Y: ${clickedY}`)
          .openOn(map);
      });

      const zoomOut = map.getBoundsZoom(bounds);
      if (isFinite(zoomOut)) {
        map.setMinZoom(zoomOut);
        map.setZoom(zoomOut);
        map.setView([2096, 4096], -2); // vị trí phía dưới map
      }

      // Chặn kéo lệch thêm bên phải và dưới
      map.on("move", () => {
        const b = map.getBounds();
        if (b.getSouth() > bounds[1][0] || b.getEast() > bounds[1][1]) {
          map.panInsideBounds(bounds, { animate: false });
        }
      });
    }, 200);

    $.post("https://vTrucker/focus", JSON.stringify({ focus: true }));
  }

  if (data.action === "hideShipmentUI") {
    $(".shipment-ui").fadeOut(200); // ẩn UI mới
    SetNuiFocus(false, false);
  }

  if (data.action === "loadBlips") {
    console.log("📍 Blip data nhận được:", data.data);
    const supply = data.data?.supply || [];
    const order = data.data?.order || [];

    supply.forEach((s) => {
      L.circleMarker([s.posY, s.posX], {
        radius: 5,
        color: "green",
      })
        .addTo(map)
        .bindPopup(`Supply: ${s.name}`)
        .on("click", () => handleBlipClick(s, "supply"));
    });

    order.forEach((o) => {
      L.circleMarker([o.posY, o.posX], {
        radius: 5,
        color: "red",
      })
        .addTo(map)
        .bindPopup(`Order: ${o.name}`)
        .on("click", () => handleBlipClick(o, "order"));
    });
  }
});

// Hàm tắt UI gọi từ Cancel hoặc ESC
function CloseShipment() {
  $.post("https://vTrucker/CloseMenu");
  $(".shipment-ui").fadeOut();
  SetNuiFocus(false, false);
}

let selectedRouteIndex = null;
let currentRoutes = [];

function sanitizeItem(item) {
  if (!item) return "default"; // fallback nếu lỗi

  return item
    .toLowerCase()
    .replace(/\s+/g, "") // xóa khoảng trắng
    .replace(/[^a-z0-9]/g, ""); // chỉ giữ ký tự a-z, 0-9
}

window.addEventListener("message", function (event) {
  const data = event.data;

  if (data.action === "showShipmentUI") {
    console.log("Received from NUI:", data); // ✅ In ra console để kiểm tra

    // Kiểm tra nếu không có 'data' hoặc không phải array
    if (!data.data || !Array.isArray(data.data)) {
      console.error(
        "❌ Dữ liệu nhận được không hợp lệ hoặc không phải mảng:",
        data.data
      );
      return;
    }

    $(".shipment-ui").fadeIn(200);
    $(".shipment-entries").empty();
    currentRoutes = data.data;

    data.data.forEach((route, index) => {
      const html = `
        <div class="shipment-entry" data-index="${index}" onclick="SelectRoute(${index})">
            <img src="img/${sanitizeItem(
              route.item
            )}.png" class="shipment-icon">
            <div class="shipment-info">
                <span class="shipment-title">${route.item}</span>
                <span class="shipment-sub">Route #${index + 1}</span>
                <span class="shipment-loc">${route.supply.name} → ${
        route.order.name
      }</span>
            </div>
            <div class="shipment-extra">
                <span class="shipment-distance">${route.distance} mi</span>
                <span class="shipment-price">$${route.price}</span>
            </div>
        </div>`;
      $(".shipment-entries").append(html);
    });
  }
});

let routeLine;
let pickupMarker;
let deliveryMarker;

function SelectRoute(index) {
  const buttons = document.getElementsByClassName("btn-confirm");
  for (const btn of buttons) {
    btn.addEventListener("click", TakeSelectedRoute);
  }
  document.getElementsByClassName("btn-confirm")[0].style.opacity = "1.0";

  selectedRouteIndex = index;
  $(".shipment-entry").removeClass("active");
  $(`.shipment-entry[data-index='${index}']`).addClass("active");

  const route = currentRoutes[index];

  // Xoá tuyến và marker cũ
  if (routeLine) map.removeLayer(routeLine);
  if (pickupMarker) map.removeLayer(pickupMarker);
  if (deliveryMarker) map.removeLayer(deliveryMarker);

  // 👉 Dùng toạ độ pixel đã set sẵn
  const from = locationCoords[route.supply.name] || [
    route.supply.y,
    route.supply.x,
  ];
  const to = locationCoords[route.order.name] || [route.order.y, route.order.x];

  // Kiểm tra tồn tại trước khi vẽ
  if (!from || !to) {
    console.warn("❌ Không tìm thấy toạ độ trong locationCoords");
    return;
  }

  // Marker điểm lấy hàng
  pickupMarker = L.circleMarker(from, {
    radius: 6,
    color: "blue",
  })
    .addTo(map)
    .bindPopup("📦 Điểm lấy hàng: " + route.supply.name)
    .openPopup();

  // Marker điểm giao hàng
  deliveryMarker = L.circleMarker(to, {
    radius: 6,
    color: "blue",
  })
    .addTo(map)
    .bindPopup("🎯 Điểm giao hàng: " + route.order.name);

  // Vẽ đường nối
  routeLine = L.polyline([from, to], {
    color: "white",
    dashArray: "4 4",
    weight: 2,
  }).addTo(map);

  map.fitBounds([from, to], { padding: [50, 50] });
}

function TakeSelectedRoute() {
  if (selectedRouteIndex !== null) {
    const route = currentRoutes[selectedRouteIndex];

    $.post(
      "https://vTrucker/takeRoute",
      JSON.stringify({
        route: {
          supply: {
            name: route.supply.name,
            x: route.supply.x,
            y: route.supply.y,
            z: route.supply.z,
          },
          order: {
            name: route.order.name,
            x: route.order.x,
            y: route.order.y,
            z: route.order.z,
          },
        },
      })
    );

    $(".shipment-ui").fadeOut();
  } else {
    alert("Please select a route.");
  }
}

function CloseShipment() {
  $.post("https://vTrucker/CloseMenu");
  $(".shipment-ui").fadeOut();
}

let selectedSupply = null;
let selectedOrder = null;

function handleBlipClick(point, type) {
  if (type === "supply") {
    selectedSupply = point;
  } else if (type === "order") {
    selectedOrder = point;
  }

  // Nếu đã chọn cả hai, vẽ line
  if (selectedSupply && selectedOrder) {
    // Xoá line cũ nếu có
    if (currentLine) {
      map.removeLayer(currentLine);
    }

    const from = [selectedSupply.posY, selectedSupply.posX];
    const to = [selectedOrder.posY, selectedOrder.posX];

    currentLine = L.polyline([from, to], {
      color: "white",
      dashArray: "4 4",
      weight: 2,
    }).addTo(map);
  }
}
