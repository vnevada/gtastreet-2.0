const locationCoords = {
  // [Y, X] theo đúng Leaflet (tọa độ bạn lấy được từ bản đồ test)
  "Buccaneer Way": [621.5, 4537.0],
  "Innocence Blvd": [1772, 3782],
  "Signal St F": [721, 3871],
  "Mirror Park Blvd": [2430, 4570],
  "Signal St C": [725, 3871],
  "Plaice Pl": [918.5, 3729.5],
  "Voodoo Place A": [4017, 2488.5],
  "Voodoo Place C": [725, 3871],
  "Chupacabra St": [1090.5, 3667],
  "Voodoo Place W": [475, 3911.5],
  "Calafia Rd": [5502, 4613],
  "Senora Rd, Vinew": [3425.5, 4702],
  "Strawberry Ave A": [1821.5, 3853.5],
  "Palomino Ave D": [2053.5, 3284],
  "West Mirror Driv": [2437, 4539.5],
  "Clinton Ave": [2874, 4005.5],
  "Eclipse Blvd": [2842.5, 3390],
  "Calais Ave": [2178, 3424.5],
  "Strawberry Ave C": [1726, 3804.5],
  "Hawick Ave": [2507.5, 3832.5],
  "Palomino Ave C": [1948, 3198.5],
  "North Rockford C": [2172.5, 2985],
  "South Rockford": [2493.5, 2806],
  "Marathon Ave": [2234.5, 2854],
  "North Archer Ave": [2811, 3708],
  "Clinton Ave": [2860, 3815],
  "Strangeways Dr": [2798, 3345],
  "Milton Rd": [2864, 3384],
  "San Vitus Blvd": [2790, 3569],
  "Aguja St": [1753, 2983],
  "Alta St": [2660, 3899],
  "Palomino Ave F": [2078, 3305],
  "Imagination Ct": [1965.5, 2964],
  "North Rockford D": [3195.5, 2564],
  "Great Ocean Hwy A": [2748, 1759],
  "Great Ocean Hwy F": [2929, 1799],
  "Palomino Fwy": [3333, 1657],
  "La Puerta Fwy": [1495.5, 3382.5],
  "Goma St": [1624.5, 2985.5],
  "East Galileo Ave": [4601, 3783],
  "Buen Vino Rd,": [4238.5, 2287],
  "Davis Ave, Davis D": [701, 4285.5],
  "Davis Ave, Davis E": [1690, 3860],
  "Great Ocean Hwy W": [5914, 3006],
  "Bahama West Mama": [2240.5, 2850],
  "Burget Shot Mall": [2265, 3363.5],
  "Ginger St Mall": [2265, 3363.5],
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
  const buttons = document.getElementsByClassName('btn-confirm');
  for (const btn of buttons) {
    btn.addEventListener('click', TakeSelectedRoute);
  }
  document.getElementsByClassName('btn-confirm')[0].style.opacity = '1.0';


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
