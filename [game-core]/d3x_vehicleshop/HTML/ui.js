let isTestDriving = false;

// Đóng shop
function CloseShop() {
  $.post("https://d3x_vehicleshop/CloseMenu");
  $(".vehicle-info-box").fadeOut(200);
  $(".vehicle-categories").fadeOut(200);
}

$(document).ready(function () {
  // Ẩn UI ban đầu
  $(".vehicle-info-box").hide();
  $(".vehicle-categories").hide();

  // ESC để đóng UI
  $(document).keyup(function (e) {
    if (e.key === "Escape") {
      console.log("[ESC] Nhấn ESC");

      if ($("#stock-manager").is(":visible")) {
        console.log("[ESC] Tắt UI: stock-manager");
        $("#stock-manager").fadeOut(200, function () {
          console.log("[ESC] Đã fadeOut stock-manager");
          $.post("https://d3x_vehicleshop/CloseMenu");
          $.post(
            "https://d3x_vehicleshop/setNuiFocus",
            JSON.stringify({ focus: false })
          );
        });
      } else if ($("#sell-manager").is(":visible")) {
        console.log("[ESC] Tắt UI: sell-manager");
        $("#sell-manager").fadeOut(200, function () {
          console.log("[ESC] Đã fadeOut sell-manager");
          $.post("https://d3x_vehicleshop/CloseMenu");
          $.post(
            "https://d3x_vehicleshop/setNuiFocus",
            JSON.stringify({ focus: false })
          );
        });
      } else {
        console.log("[ESC] Tắt UI chính");
        CloseShop();
        $.post("https://d3x_vehicleshop/closeUI", JSON.stringify({}));
        $.post(
          "https://d3x_vehicleshop/setNuiFocus",
          JSON.stringify({ focus: false })
        );
      }
    }
  });

  // Nghe message từ Lua
  window.addEventListener("message", function (event) {
    const data = event.data;

    if (data.action === "showUI") {
      $(".vehicle-info-box").fadeIn(200);
      $(".vehicle-categories").fadeIn(200);

      if (data.cars && data.cars.length > 0) {
        $(".vehicle-list").empty();
        let html = "";

        const maxCarsToShow = 9;
        const carsToDisplay = data.cars.slice(0, maxCarsToShow);

        carsToDisplay.forEach((car) => {
          const category = (
            car.categoryLabel ||
            car.category ||
            "N/A"
          ).toUpperCase();
          const stock = parseInt(car.stock) || 0;

          const outOfStock = stock <= 0;
          const stockText = outOfStock
            ? `<span class="vehicle-stock out">Hết hàng</span>`
            : `<span class="vehicle-stock">${stock} còn lại</span>`;

          html += `
  <div class="vehicle-card ${outOfStock ? "out-of-stock" : ""}" data-model="${
            car.model
          }">
    <div class="vehicle-header">
      <span class="vehicle-name">${car.name}</span>
    </div>
    ${stockText}
    <img class="vehicle-img" src="imgs/${car.model}.png" alt="${car.name}" />
    <div class="vehicle-price">$${car.price.toLocaleString()}</div>
  </div>
  `;
        });

        $(".vehicle-list").html(html).fadeIn(200); // 👉 Quan trọng!
      }
    }

    if (data.action === "resetTestDrive") {
      isTestDriving = false;
      console.log(
        "[UI DEBUG] Received resetTestDrive → isTestDriving set to false"
      );
    }

    if (data.action === "hideUI") {
      CloseShop();
    }

    if (data.action === "setVehicleInfo") {
      $(".info-vehicle-name").text(data.name);
      $(".vehicle-type").text(data.type);

      $(".speed-value").text(data.speed);
      $(".speed-bar").css("width", data.speedPercent);

      $(".accel-value").text(data.accel);
      $(".accel-bar").css("width", data.accelPercent);

      $(".brake-value").text(data.brake);
      $(".brake-bar").css("width", data.brakePercent);

      $(".btn-buy").text(`Buy – $${data.price}`);
      $(".btn-buy").data("model", data.model);
      $(".btn-buy").data("price", data.price);
      $(".btn-testdrive").data("model", data.model);
    }
  });

  // Mua xe
  $(document).on("click", ".btn-buy", function () {
    const model = $(this).data("model");
    const price = $(this).data("price");
    const color = "rgb(255, 255, 255)"; // hoặc lấy từ thanh chọn màu nếu bạn có

    $.post(
      "https://d3x_vehicleshop/BuyVehicle",
      JSON.stringify({
        model: model,
        color: color,
        price: price,
      }),
      function (data) {
        if (data.success) {
          // Thành công
          SendNUIMessage({ action: "purchaseSuccess", plate: data.plate });
          CloseShop();
        } else {
          // ❌ Không đủ tiền → đóng UI
          $.post(
            "https://d3x_vehicleshop/ForceClose",
            JSON.stringify({
              reason: data.message,
            })
          );
        }
      }
    );
  });

  // Test drive
  $(document).on("click", ".btn-testdrive", function () {
    const model = $(this).data("model");
    isTestDriving = true; // ✅ đánh dấu đang test
    $.post("https://d3x_vehicleshop/TestDrive", JSON.stringify({ model }));
    CloseShop();
  });

  // Click vào card xe để xem chi tiết
  $(document).on("click", ".vehicle-card", function (e) {
    if (
      $(e.target).hasClass("btn-buy") ||
      $(e.target).hasClass("btn-testdrive")
    )
      return;

    $(".vehicle-card").removeClass("selected-card");
    $(this).addClass("selected-card");

    const model = $(this).data("model");

    // Gửi yêu cầu hiển thị thông tin xe
    $.post(
      "https://d3x_vehicleshop/RequestVehicleInfo",
      JSON.stringify({ model })
    );

    // ✅ CHỈ preview nếu KHÔNG test drive
    if (!isTestDriving) {
      $.post(
        "https://d3x_vehicleshop/PreviewVehicle",
        JSON.stringify({ model })
      );
    }
  });
});

// Hiện bảng chỉnh stock
window.addEventListener("message", function (event) {
  const data = event.data;
  if (data.action === "showStockManager") {
    const vehicles = data.vehicles || [];

    const list = vehicles
      .map(
        (v) => `
        <div style="display:flex; justify-content:space-between; align-items:center;">
          <span>${v.name} (${v.model})</span>
          <input type="number" data-model="${v.model}" value="${v.stock}" style="width:60px; text-align:right;">
        </div>`
      )
      .join("");

    $("#stock-list").html(list);
    $("#stock-manager").fadeIn(200);
  }
});

// Nút cập nhật
$(document).on("click", "#update-stock-btn", function () {
  const inputs = $("#stock-manager input");
  const updates = [];

  inputs.each(function () {
    updates.push({
      model: $(this).data("model"),
      stock: parseInt($(this).val()),
    });
  });

  $.post(
    "https://d3x_vehicleshop/UpdateStockList",
    JSON.stringify({ updates })
  );

  $("#stock-manager").fadeOut(200);
  $.post(
    "https://d3x_vehicleshop/SetNuiFocus",
    JSON.stringify({ focus: false })
  );
});

$(document).on("click", "#close-stock-btn", function () {
  $("#stock-manager").fadeOut(200);
  $.post(
    "https://d3x_vehicleshop/SetNuiFocus",
    JSON.stringify({ focus: false })
  );
});

// Lắng nghe showSellManager
window.addEventListener("message", function (event) {
  if (event.data.action === "showSellManager") {
    const vehicles = event.data.vehicles;

    const html = vehicles
      .map(
        (v) => `
    <div style="display:flex; justify-content:space-between; align-items:center; gap: 10px; margin-bottom: 6px;">
      <label style="flex:1">${v.name} (${v.model})</label>
      <input type="checkbox" class="sell-toggle" data-model="${v.model}" ${
          v.enabled ? "checked" : ""
        }>
      <input type="number" class="price-input" data-model="${v.model}" value="${
          v.price
        }" style="width:80px; text-align:right;">
    </div>
  `
      )
      .join("");

    $("#sell-list").html(html);
    $("#sell-manager").fadeIn(200);

    $.post(
      "https://d3x_vehicleshop/setNuiFocus",
      JSON.stringify({ focus: true })
    );
  }
});

// Lưu danh sách xe được bán
$(document).on("click", "#save-sell-list", function () {
  const updates = [];

  $(".sell-toggle").each(function () {
    const model = $(this).data("model");
    const enabled = $(this).is(":checked");
    const price = parseInt($(`.price-input[data-model="${model}"]`).val()) || 0;

    updates.push({ model, enabled, price });
  });

  $.post("https://d3x_vehicleshop/UpdateSellList", JSON.stringify({ updates }));
  $("#sell-manager").fadeOut(200);
  $.post("https://d3x_vehicleshop/closeUI", JSON.stringify({}));
  $.post(
    "https://d3x_vehicleshop/SetNuiFocus",
    JSON.stringify({ focus: false })
  );
});
