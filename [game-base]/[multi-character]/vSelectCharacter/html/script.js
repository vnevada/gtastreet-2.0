// Các hàm gọi NUI (FiveM)
function selectCharacter() {
  fetch("https://vSelectCharacter/selectCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

function nextCharacter() {
  fetch("https://vSelectCharacter/nextCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

function prevCharacter() {
  fetch("https://vSelectCharacter/prevCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

// Lấy tham chiếu đến các phần tử DOM ngay khi script được tải
// Điều này giúp tránh việc truy vấn lại DOM nhiều lần trong hàm message listener
const fullscreenOverlay = document.getElementById("fullscreenGradientOverlay");
const charUI = document.getElementById("charUI");
const topUi = document.querySelector(".top-ui"); // Phần tử .top-ui (nếu có trong HTML của bạn)
const charSlotCount = document.getElementById("char-slot-count"); // Phần tử #char-slot-count (nếu có trong HTML của bạn)
const charName = document.getElementById("char-name");
const charJob = document.getElementById("char-job");
const charDob = document.getElementById("char-dob");
const charGender = document.getElementById("char-gender");


// Thêm Event Listener cho sự kiện transitionend trên lớp phủ gradient
// để xử lý việc đặt display: none một cách mượt mà sau khi hiệu ứng kết thúc.
if (fullscreenOverlay) {
    fullscreenOverlay.addEventListener("transitionend", () => {
        // Kiểm tra nếu lớp phủ không còn class 'show' (tức là đang ẩn đi)
        // và opacity đã về 0, thì mới đặt display: none
        if (!fullscreenOverlay.classList.contains("show")) {
            fullscreenOverlay.style.display = "none";
        }
    });
}


// Lắng nghe các thông điệp từ NUI (FiveM)
window.addEventListener("message", (event) => {
  const data = event.data;
  console.log("📩 Nhận dữ liệu từ NUI:", JSON.stringify(data, null, 2));

  if (data.action === "openUI") {
    // 1. Đảm bảo lớp phủ có display: block/flex để nó có thể chuyển đổi opacity/visibility
    if (fullscreenOverlay) {
      fullscreenOverlay.style.display = "block"; // Hoặc "flex" tùy thuộc vào cách bạn muốn nó chiếm chỗ
      // 2. Sử dụng requestAnimationFrame để đảm bảo browser có đủ thời gian
      //    để nhận diện sự thay đổi display trước khi thêm class 'show'.
      //    Điều này giúp transition hoạt động mượt mà từ đầu.
      requestAnimationFrame(() => {
          if (fullscreenOverlay) {
              fullscreenOverlay.classList.add("show");
          }
      });
    }

    // Hiển thị UI chính (card nhân vật)
    if (charUI) {
      charUI.style.display = "flex";
    }

    // Hiển thị phần UI trên cùng (nếu chúng tồn tại trong HTML của bạn)
    if (topUi) {
        topUi.style.display = "flex";
    }
    if (charSlotCount) {
        charSlotCount.style.display = "block";
    }
  }

  if (data.action === "updateInfo") {
    // Cập nhật thông tin nhân vật trên card
    if (charName) charName.innerText = data.name || "Chưa thể tải dữ liệu";
    if (charJob) charJob.innerText = "Công việc: " + (data.job || "Chưa thể tải dữ liệu");
    if (charDob) charDob.innerText = "Ngày sinh: " + (data.dob || "Chưa thể tải dữ liệu");
    console.log(data.gender)
    if (charGender) charGender.innerText = "Giới tính: " + (data.gender || "Chưa thể tải dữ liệu");

    // Cập nhật số slot (nếu bạn có phần tử #char-slot-count và dữ liệu slot)
    if (charSlotCount && "currentIndex" in data && "total" in data) {
      charSlotCount.innerText = `${data.currentIndex}/${data.total}`;
    }
  }

  if (data.action === "closeUI") {
    // Xóa class 'show' để bắt đầu quá trình ẩn lớp phủ gradient mượt mà
    if (fullscreenOverlay) {
      fullscreenOverlay.classList.remove("show");
      // display: none sẽ được xử lý bởi event listener 'transitionend'
      // sau khi hiệu ứng mờ dần hoàn tất.
    }

    // Ẩn UI chính (card nhân vật) ngay lập tức
    if (charUI) {
      charUI.style.display = "none";
    }

    // Ẩn phần UI trên cùng (nếu chúng tồn tại trong HTML của bạn)
    if (topUi) {
        topUi.style.display = "none";
    }
    if (charSlotCount) {
        charSlotCount.style.display = "none";
    }
  }
});