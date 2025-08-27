// js/main.js
import { createOptions } from "./createOptions.js";

const optionsWrapper = document.getElementById("options-wrapper");
const optionsBox = document.getElementById("options-box");
const body = document.body;
// const eye = document.getElementById("eyeSvg"); // <-- gây null
const eye = document.getElementById("eye"); // <-- đúng với index.html

function hideOptions() {
  if (optionsBox) optionsBox.classList.add("hidden");
}

function showOptions() {
  if (optionsBox) optionsBox.classList.remove("hidden");
}

window.addEventListener("message", (event) => {
  // dọn options cũ
  if (optionsWrapper) optionsWrapper.innerHTML = "";

  switch (event.data.event) {
    case "visible": {
      // Alt đang giữ (true) => hiện UI; bỏ Alt (false) => ẩn toàn bộ
      const on = !!event.data.state;
      body.style.visibility = on ? "visible" : "hidden";

      if (eye) {
        if (on) eye.classList.remove("hidden"); // cho phép hiện eye khi giữ Alt
        else {
          eye.classList.add("hidden"); // ẩn eye khi thả Alt
          eye.classList.remove("active"); // tắt trạng thái highlight
        }
      }

      hideOptions(); // mất focus thì ẩn menu
      return;
    }

    case "leftTarget": {
      if (eye) eye.classList.remove("eye-hover");
      hideOptions(); // rời target thì ẩn menu
      return;
    }

    case "setTarget": {
      if (eye) eye.classList.add("eye-hover");

      let hasOptions = false;

      // render options từ targets
      if (event.data.options) {
        for (const type in event.data.options) {
          event.data.options[type].forEach((data, id) => {
            createOptions(type, data, id + 1);
            hasOptions = true;
          });
        }
      }

      // render options từ zones
      if (event.data.zones) {
        for (let i = 0; i < event.data.zones.length; i++) {
          event.data.zones[i].forEach((data, id) => {
            createOptions("zones", data, id + 1, i + 1);
            hasOptions = true;
          });
        }
      }

      // chỉ hiện #options-box nếu thực sự có option
      if (hasOptions) showOptions();
      else hideOptions();
      return;
    }
  }
});
