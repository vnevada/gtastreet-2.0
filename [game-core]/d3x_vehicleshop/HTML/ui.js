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
      $.post("https://d3x_vehicleshop/closeUI", JSON.stringify({}));
      CloseShop();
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
          html += `
  <div class="vehicle-card" data-model="${car.model}">
    <div class="vehicle-header">
      <span class="vehicle-name">${car.name}</span>
    </div>
    <span class="vehicle-stock">${car.stock || 0} left</span>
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
