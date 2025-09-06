// ===== Lightweight jQuery-like helper =====
if (!window.$) {
  window.$ = function (sel, ctx = document) {
    let nodes = [];

    if (sel instanceof HTMLElement || sel === document || sel === window) {
      nodes = [sel];
    } else if (typeof sel === "string") {
      nodes = Array.from((ctx || document).querySelectorAll(sel));
    } else if (sel instanceof NodeList || Array.isArray(sel)) {
      nodes = Array.from(sel);
    }

    const api = {
      elements: nodes,
      length: nodes.length,
      get(i) {
        return nodes[i];
      },
      first() {
        return $(nodes[0] ? [nodes[0]] : []);
      },
      each(fn) {
        nodes.forEach((el, i) => fn.call(el, el, i));
        return api;
      },

      // DOM content
      empty() {
        return api.each((el) => (el.innerHTML = ""));
      },
      append(html) {
        return api.each((el) => el.insertAdjacentHTML("beforeend", html));
      },
      html(content) {
        if (content === undefined) return nodes[0]?.innerHTML;
        return api.each((el) => (el.innerHTML = content));
      },
      text(content) {
        if (content === undefined) return nodes[0]?.textContent;
        return api.each((el) => (el.textContent = content));
      },

      // Value / attributes
      val(v) {
        if (v === undefined) return nodes[0]?.value;
        return api.each((el) => {
          el.value = v;
        });
      },
      attr(name, value) {
        if (value === undefined) return nodes[0]?.getAttribute(name);
        return api.each((el) => el.setAttribute(name, value));
      },

      // Classes
      addClass(c) {
        return api.each((el) => el.classList.add(...String(c).split(/\s+/)));
      },
      removeClass(c) {
        return api.each((el) => el.classList.remove(...String(c).split(/\s+/)));
      },
      toggleClass(c) {
        return api.each((el) => el.classList.toggle(String(c)));
      },

      // Find inside current set
      find(s) {
        const found = [];
        nodes.forEach((el) => found.push(...el.querySelectorAll(s)));
        return $(found);
      },

      // Events (support delegation)
      on(evt, selOrHandler, handlerOrOptions, options) {
        // Usage:
        // 1) $(el).on('click', handler)
        // 2) $(document).on('click', '.selector', handler)  // delegated
        if (typeof selOrHandler === "function") {
          const handler = selOrHandler;
          return api.each((el) =>
            el.addEventListener(evt, handler, handlerOrOptions)
          );
        } else if (
          typeof selOrHandler === "string" &&
          typeof handlerOrOptions === "function"
        ) {
          const selector = selOrHandler;
          const handler = handlerOrOptions;
          return api.each((el) =>
            el.addEventListener(
              evt,
              (e) => {
                const target = e.target.closest(selector);
                if (target && el.contains(target)) {
                  // Gắn target khớp selector cho tiện dùng trong handler
                  e.delegateTarget = target;
                  handler.call(target, e);
                }
              },
              options
            )
          );
        }
        return api;
      },
      off(evt, handler) {
        return api.each((el) => el.removeEventListener(evt, handler));
      },
    };

    return api;
  };
}
// ===== End helper =====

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
});

function CloseMenu() {
  $.post("https://vehicleCore/CloseMenu");
}

function SelectMenu(type, id) {
  $.post(
    "https://vehicleCore/SelectMenu",
    JSON.stringify({ type: type, id: id })
  );
}

let currentType = "";

function firstUpper(string) {
  return string.charAt(0).toUpperCase() + string.slice(1);
}

function SelectVehicle(plate, model, status, parking, select, rental, price) {
  if (select !== true) {
    return;
  }
  var elements = document.getElementsByClassName("item");
  for (var i = 0; i < elements.length; i++) {
    if (elements[i].id !== model) {
      document.getElementById(elements[i].id).style.backgroundImage =
        "linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(https://docs.fivem.net/vehicles/" +
        document.getElementById(elements[i].id).item.toLowerCase() +
        ".webp)";
      document.getElementById(elements[i].id).style.backgroundRepeat = "round";
      // document.getElementById(elements[i].id).style.backgroundPositionX = "4rem";

      document.getElementById(elements[i].id).style.filter = "grayscale(100%)";
      document.getElementById(elements[i].id).style.opacity = "0.5";
      document.getElementById(elements[i].id).style.border = "none";
    }
  }
  document.getElementById(plate).style.opacity = "1.0";
  document.getElementById(plate).style.filter = "none";
  document.getElementById(plate).style.backgroundRepeat = "round";
  // document.getElementById(plate).style.backgroundPositionX = "4rem";
  document.getElementById(plate).style.backgroundImage =
    "linear-gradient(to bottom, rgba(245, 246, 252, 0.1), rgba(33, 163, 238, 255)), url(https://docs.fivem.net/vehicles/" +
    model.toLowerCase() +
    ".webp)";
  document.getElementById(plate).style.border = "1px solid #3ba2e7e7";

  let textStatus = "Lấy xe";
  let buttonStatus = "buttonGreen";
  if (status == 1) {
    (textStatus = "Cất xe"), (buttonStatus = "buttonSeconds");
  }

  let buttonSpawn = `<button class="button ${buttonStatus}" onclick="Clicked('${plate}', '${model}', '${status}')"><i class="fa-solid fa-caret-right"></i> ${textStatus}</button>`;

  if (rental == 0) {
    buttonSpawn = `<button class="button buttonHoover" onclick="Clicked('${plate}', '${model}', 'renew', '${price}')"><i class="fa-solid fa-retweet"></i> Gia hạn</button>`;
  }
  if (parking == 0) {
    buttonSpawn = `<button class="button buttonLightGreen" onclick="Clicked('${plate}', '${model}', 'find-park')"><i class="fa-solid fa-location-dot"></i> Own-parking</button>`;
  }

  $(".footer").empty();
  $(".footer").append(`
        <button class="button buttonSeconds" onclick="Clicked('${plate}', '${model}', 'cre-keys')"><i class="fa-solid fa-key"></i> Cre-Keys</button>
        <button class="button buttonEntered" onclick="Clicked('${plate}', '${model}', 'find')"><i class="fa-solid fa-magnifying-glass-location"></i> Định vị</button>
        ${buttonSpawn}
    `);
  // <button class="button buttonClosed" onclick="CloseMenu()"><i class="fa-solid fa-arrow-right-from-bracket"></i> Thoát</button>
}

function Clicked(plate, model, status, price) {
  $.post(
    "https://vehicleCore/Clicked",
    JSON.stringify({
      plate: plate,
      model: model,
      status: status,
      price: price,
      type: currentType,
    })
  );
}

function SelectVehicleMenu(type) {
  $.post(
    "https://vehicleCore/SelectVehicleMenu",
    JSON.stringify({ type: type })
  );
}

window.addEventListener("message", function (event) {
  var data = event.data;

  if (data.display == true) {
    if (data.reset == true) {
      itemSelected = "";
      $(".main-bg").empty();
      $(".main-bg").append(`
                <div class="content">
                </div>
            `);
    }

    currentType = data.type;

    let menu = {
      personal: `<a class="unactive" onclick="SelectVehicleMenu('personal')">Sở hữu</a>`,
      rental: `<a class="unactive" onclick="SelectVehicleMenu('rental')">Thuê</a>`,
    };
    if (data.type == "personal") {
      menu.personal = `<a class="active">Sở hữu</a>`;
    }
    if (data.type == "rental") {
      menu.rental = `<a class="active">Thuê</a>`;
    }

    $(".listmenu").empty();
    $(".listmenu").append(`
  <div class="menu-bar">
    <div class="menu-left">
      ${menu.personal}
      ${menu.rental}
    </div>
    <div class="menu-right">
      <div class="search-group">
        <input id="vehicleSearch" type="text" placeholder="Tìm phương tiện...">
        <button id="clearSearch" class="btn-clear" title="Xóa tìm kiếm">
          <i class="fa-solid fa-xmark"></i>
        </button>
      </div>
    </div>
  </div>
`);

    if (data.results == true && data.type == "personal") {
      $(".header").empty();
      $(".header").append(`
                <p>Phương tiện (Slot: ${data.limit})</p>
            `);

      let status = "Trong kho";
      if (data.status == 1) {
        status = "Đang sử dụng";
      }

      let model = firstUpper(data.model);

      let health = "health-normal";
      if (data.health < 700) {
        health = "health-lower";
      }
      if (data.health < 400) {
        health = "health-warn";
      }

      $(".content").append(`
                <div class="item" id='${data.plate}' onclick="SelectVehicle('${
        data.plate
      }', '${data.model}', '${data.status}', '${data.parking}', ${
        data.select
      })" style="background-repeat: round; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(https://docs.fivem.net/vehicles/${data.model.toLowerCase()}.webp);">
                    <p class="item-name">${model} (${data.plate})</p>
                    <p class="item-status">${status}</p>
                    <p class="item-garage">${data.garage}</p>
                    <p class="item-health"><progress id="${health}" value="${
        data.health
      }" max="1000"></progress></p>
                </div>
            `);
      document.getElementById(data.plate).item = data.model;
    }
    if (data.results == true && data.type == "rental") {
      let status = "Trong kho";
      if (data.status == 1) {
        status = "Đang sử dụng";
      }

      let rental = data.time;
      if (data.rental == 0) {
        rental = "Đã hết hạn";
      }

      let model = firstUpper(data.model);

      $(".content").append(`
                <div class="item" id='${data.plate}' onclick="SelectVehicle('${data.plate}', '${data.model}', '${data.status}', '${data.parking}', ${data.select}, '${data.rental}', '${data.price}')" style="background-repeat: round; background-position-x: 4rem; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/${data.model}.png);">
                    <p class="item-name">${model} (${data.plate})</p>
                    <p class="item-status">${status}</p>
                    <p class="item-time">${rental}</p>
                    <p class="item-price">${data.price} (Giá thuê)</p>
                </div>
            `);
      document.getElementById(data.plate).item = data.model;
    }

    let nomore = "N/A";
    if (data.type == "personal") {
      nomore = `sở hữu`;
    }
    if (data.type == "rental") {
      nomore = `thuê`;
    }

    if (data.nomore == true) {
      $(".main-bg").empty();
      $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Bạn không có phương tiện ${nomore}</div>
                </div>
            `);
    }
    $(".footer").empty();
    $(".footer").append(`
        `);
    // <button class="button buttonClosed" onclick="CloseMenu()"><i class="fa-solid fa-arrow-right-from-bracket"></i> Thoát</button>
    try {
      filterVehicles($("#vehicleSearch").val());
    } catch (e) {}
  }
});

// === Vehicle search filtering ===
function filterVehicles(query) {
  query = (query || "").trim().toLowerCase();
  const $items = $(".content .item");
  if ($items.length === 0) {
    $(".no-results").remove();
    return;
  }
  let visibleCount = 0;
  $items.each(function () {
    const text = ($(this).find(".item-name").text() || "").toLowerCase();
    if (!query || text.indexOf(query) !== -1) {
      $(this).show();
      visibleCount++;
    } else {
      $(this).hide();
    }
  });
  $(".no-results").remove();
  if (visibleCount === 0) {
    $(".content").append(
      '<div class="no-results">Không có phương tiện khớp tìm kiếm</div>'
    );
  }
}
$(document).on("input", "#vehicleSearch", function () {
  filterVehicles(this.value);
});
$(document).on("click", "#clearSearch", function () {
  $("#vehicleSearch").val("");
  filterVehicles("");
  $("#vehicleSearch").focus();
});
