// Music control
const music = document.getElementById("bg-music");
const muteBtn = document.getElementById("mute-btn");

// Danh sách nhạc
const musicList = [
  "../media/music1.mp3",
  "../media/music2.mp3",
  "../media/music3.mp3",
  "../media/music4.mp3",
];

// Chọn random 1 bài
const randomIndex = Math.floor(Math.random() * musicList.length);
music.src = musicList[randomIndex];

// Đặt âm lượng và play
music.volume = 0.05;
music.play().catch(() => {});

muteBtn.addEventListener("click", () => {
  music.muted = !music.muted;
  // Chỉ đổi text của span.icon, không chạm tới button.textContent
  const icon = muteBtn.querySelector(".icon");
  if (icon) {
    icon.textContent = music.muted ? "🔇" : "🔊";
  }
});

// Popup logic
const tabBtns = document.querySelectorAll(".tab-btn");
tabBtns.forEach((btn) => {
  btn.addEventListener("click", () => {
    const targetId = btn.dataset.target;
    const panel = document.getElementById(targetId);
    // Ẩn tất cả rồi chỉ toggle đúng panel này
    document
      .querySelectorAll(".tab-wrapper")
      .forEach((w) => w.classList.remove("active"));
    panel.classList.toggle("active");
  });
});

// Đóng popup khi click ra ngoài grid
document.querySelectorAll(".tab-wrapper").forEach((wrapper) => {
  wrapper.addEventListener("click", (e) => {
    if (e.target === wrapper) {
      wrapper.classList.remove("active");
    }
  });
});

//Loading bar
window.addEventListener("message", function (e) {
  if (e.data.eventName === "loadProgress") {
    const fill = document.getElementById("loading-bar-fill");
    if (fill) {
      const percent = Math.floor(e.data.loadFraction * 100);
      fill.style.width = percent + "%";
    }

    if (e.data.loadFraction >= 1.0) {
      document.body.style.display = "none";
    }
  }
});

const backgrounds = [
  "../images/bg1.png",
  "../images/bg2.png",
  "../images/bg3.png",
  "../images/bg4.png",
  "../images/bg5.png",
];

let currentIndex = 0;
let showingFirst = true;

const bg1 = document.getElementById("bg1");
const bg2 = document.getElementById("bg2");

// Khởi tạo ảnh đầu tiên
bg1.style.backgroundImage = `url(${backgrounds[currentIndex]})`;
bg1.classList.add("active");

function updateBackground() {
  currentIndex = (currentIndex + 1) % backgrounds.length;
  const nextImage = `url(${backgrounds[currentIndex]})`;

  if (showingFirst) {
    bg2.style.backgroundImage = nextImage;
    bg2.classList.add("active");
    bg1.classList.remove("active");
  } else {
    bg1.style.backgroundImage = nextImage;
    bg1.classList.add("active");
    bg2.classList.remove("active");
  }

  showingFirst = !showingFirst;
}

// Bắt đầu chuyển ảnh mỗi 5s
setInterval(updateBackground, 5000);
