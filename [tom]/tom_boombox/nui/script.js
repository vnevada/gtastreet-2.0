// script.js

// ← Dán API key của bạn ở đây:
const YT_API_KEY = "AIzaSyCNTLy7jJ4XulbpwJWTc5n5yDDe-aBateA";

// ==== DOM ELEMENTS ====
const btnToggle = document.getElementById("toggle-playlist");
const playlist = document.querySelector(".playlist");
const innerBox = document.querySelector(".inner-black-box");
const controlSection = document.querySelector(".control-section");
const addSongIcon = document.getElementById("add-song-icon");
const deleteSongIcon = document.getElementById("delete-song-icon");
const addSongInputContainer = document.querySelector(
  ".add-song-input-container"
);
const addSongButton = document.getElementById("add-song-button");
const playPauseBtn = document.getElementById("play-pause-btn");
const progressBar = document.querySelector(".progress-bar");
console.log("🔍 progressBar element:", progressBar);
const songTitle = document.querySelector(".song-title");

let isPlaying = false;
let isDeleteMode = false;
let player;
let progressInterval;
let currentIndex = -1;
const songElements = [];

//FIVEM

window.addEventListener("message", (event) => {
  const data = event.data;

  if (data.type === "show") {
    document.body.style.display = "flex";

    // Nếu player đã sẵn sàng → lấy trạng thái thật
    if (player && typeof player.getPlayerState === "function") {
      const state = player.getPlayerState(); // số: 1 = playing, 2 = paused, 0 = ended

      if (
        state === YT.PlayerState.PLAYING &&
        currentIndex >= 0 &&
        songElements[currentIndex]
      ) {
        const { videoId, title } = songElements[currentIndex];
        innerBox.style.backgroundImage = `url('https://img.youtube.com/vi/${videoId}/hqdefault.jpg')`;
        songTitle.innerHTML = `<span>${title}</span>`;
        songTitle.classList.add("playing");

        playPauseBtn
          .querySelector("i")
          .classList.replace("fa-play", "fa-pause");
        innerBox.classList.add("rotating");
        innerBox.style.animationPlayState = "running";
      } else {
        playPauseBtn
          .querySelector("i")
          .classList.replace("fa-pause", "fa-play");
        innerBox.classList.remove("rotating");
        innerBox.style.animationPlayState = "paused";
        songTitle.innerHTML = "Chưa phát bài nào";
        songTitle.classList.remove("playing");
      }
    }
  }

  if (data.type === "hide") {
    document.body.style.display = "none";
    // player?.stopVideo?.();
    innerBox.classList.remove("rotating");
    songTitle.innerHTML = "Chưa phát bài nào";
    songTitle.classList.remove("playing");
    progressBar.value = 0;
    isPlaying = false;
    playPauseBtn.querySelector("i").classList.replace("fa-pause", "fa-play");
  }
});

document.addEventListener("keydown", (e) => {
  if (e.key === "Escape") {
    fetch(`https://${GetParentResourceName()}/hideUI`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: "{}",
    });
  }
});

// ==== PLAY / PAUSE HANDLER ====
// Kết hợp điều khiển animation và YouTube player
playPauseBtn.addEventListener("click", () => {
  const icon = playPauseBtn.querySelector("i");

  if (!isPlaying) {
    // Play → Pause
    icon.classList.replace("fa-play", "fa-pause");
    if (!innerBox.classList.contains("rotating")) {
      innerBox.classList.add("rotating");
    }
    innerBox.style.animationPlayState = "running";
    if (player && typeof player.playVideo === "function") {
      player.playVideo();
      player.setVolume(0);

      fetch(`https://${GetParentResourceName()}/resume_music`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({}),
      });
    }
    songTitle.classList.add("playing");
    syncVolumeFillWithPlayer();
  } else {
    // Pause → Play
    icon.classList.replace("fa-pause", "fa-play");
    innerBox.style.animationPlayState = "paused";
    if (player && typeof player.pauseVideo === "function") {
      player.pauseVideo();

      const currentTime = player.getCurrentTime();

      fetch(`https://${GetParentResourceName()}/stop_music`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ seekTime: currentTime }),
      });
    }
    songTitle.classList.remove("playing");
  }

  isPlaying = !isPlaying;
});

// ==== HELPERS ====
// Lấy video ID từ URL YouTube
function extractVideoID(url) {
  const reg = /(?:youtube\.com\/.*v=|youtu\.be\/)([^&?/]+)/;
  const m = url.match(reg);
  return m ? m[1] : null;
}

// Chuyển ISO 8601 duration (PT4M41S) → "m:ss"
function parseDuration(iso) {
  const m = parseInt(iso.match(/(\d+)M/)?.[1] || 0, 10);
  const s = parseInt(iso.match(/(\d+)S/)?.[1] || 0, 10);
  return `${m}:${String(s).padStart(2, "0")}`;
}

// Chuyển ISO 8601 duration → tổng số giây
function isoToSeconds(iso) {
  const m = parseInt(iso.match(/(\d+)M/)?.[1] || 0, 10);
  const s = parseInt(iso.match(/(\d+)S/)?.[1] || 0, 10);
  return m * 60 + s;
}

// ==== TOGGLE PLAYLIST UI ====
btnToggle.addEventListener("click", () => {
  const isVisible = playlist.classList.toggle("visible");
  if (isVisible) {
    controlSection.classList.add("slide-up");
    innerBox.classList.add("hidden");
    const h = controlSection.getBoundingClientRect().height;
    playlist.style.marginTop = `${h}px`;
  } else {
    controlSection.classList.remove("slide-up");
    innerBox.classList.remove("hidden");
    playlist.style.marginTop = "";
    addSongInputContainer.classList.remove("active");
  }
});

// ==== SHOW / HIDE INPUT ADD SONG ====
addSongIcon.addEventListener("click", () => {
  addSongInputContainer.classList.toggle("active");
  if (addSongInputContainer.classList.contains("active")) {
    document.getElementById("youtube-link-input").focus();
  }
});

// ==== ADD SONG TO PLAYLIST ====
addSongButton.addEventListener("click", async () => {
  const url = document.getElementById("youtube-link-input").value.trim();
  const videoId = extractVideoID(url);
  if (!videoId) {
    return alert("Link YouTube không hợp lệ!");
  }

  try {
    // Lấy thông tin video từ YouTube Data API
    const apiURL =
      `https://www.googleapis.com/youtube/v3/videos` +
      `?part=snippet,contentDetails&id=${videoId}&key=${YT_API_KEY}`;
    const res = await fetch(apiURL);
    const data = await res.json();
    if (!data.items?.length) {
      return alert("Không tìm thấy video!");
    }

    const item = data.items[0];
    const title = item.snippet.title;
    const isoDur = item.contentDetails.duration;
    const durationText = parseDuration(isoDur);
    const totalSec = isoToSeconds(isoDur);

    // Tạo <li> cho playlist
    const li = document.createElement("li");
    li.dataset.videoId = videoId;
    li.dataset.duration = totalSec;
    li.innerHTML = `
      <strong>${title}</strong>
      <span>${durationText}</span>
    `;

    // Thêm vào mảng songElements
    const songIndex = songElements.length;
    songElements.push({ li, videoId, title, totalSec });

    // Nếu đây là bài đầu tiên → auto-play
    if (songElements.length === 1) {
      playSongAtIndex(0);

      fetch(`https://${GetParentResourceName()}/play_music`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ url }),
      });
    }

    // Khi click vào bài hát này
    li.addEventListener("click", () => {
      if (isDeleteMode) {
        // Nếu đang ở chế độ xóa → xóa bài
        li.remove();
        songElements.splice(songIndex, 1);

        // Nếu xóa bài đang phát → reset toàn bộ UI
        if (currentIndex === songIndex) {
          player.stopVideo();
          innerBox.style.backgroundImage = ""; // Xoá ảnh thumbnail
          innerBox.classList.remove("rotating");
          innerBox.style.animationPlayState = "paused";
          songTitle.innerHTML = "Chưa phát bài nào";
          songTitle.classList.remove("playing");
          progressBar.value = 0;
          isPlaying = false;
          currentIndex = -1;

          const icon = playPauseBtn.querySelector("i");
          icon.classList.replace("fa-pause", "fa-play");
        }

        // Cập nhật lại index của các bài
        songElements.forEach((item, i) => {
          item.li.dataset.index = i;
        });
      } else {
        playSongAtIndex(songIndex);
      }
    });

    // Thêm vào danh sách hiển thị
    document.querySelector(".song-list").appendChild(li);

    // Reset input
    document.getElementById("youtube-link-input").value = "";
    addSongInputContainer.classList.remove("active");
  } catch (err) {
    console.error(err);
    alert("Lấy thông tin video thất bại!");
  }
});

deleteSongIcon.addEventListener("click", () => {
  isDeleteMode = !isDeleteMode;
  deleteSongIcon.classList.toggle("active");

  // Toggle class cho các bài hát
  document.querySelectorAll(".song-list li").forEach((li) => {
    li.classList.toggle("select-delete", isDeleteMode);
  });
});

// ==== YouTube IFrame API & PROGRESS BAR ====
// YouTube gọi hàm này khi API đã tải xong
function onYouTubeIframeAPIReady() {
  console.log("✅ YouTube IFrame API is ready");
  player = new YT.Player("player", {
    height: "0",
    width: "0",
    videoId: "",
    playerVars: {
      controls: 0,
      disablekb: 1,
      rel: 0,
      modestbranding: 1,
    },
    events: {
      onStateChange: onPlayerStateChange,
    },
  });
}

// Cập nhật progress bar theo trạng thái player
function onPlayerStateChange(event) {
  console.log("▶️ onPlayerStateChange:", event.data);
  // Khi bắt đầu PLAYING → khởi interval cập nhật
  if (event.data === YT.PlayerState.PLAYING) {
    console.log("   → Video đang PLAY, bắt đầu interval");
    player.setVolume(0);
    clearInterval(progressInterval);
    progressInterval = setInterval(() => {
      const cur = player.getCurrentTime();
      progressBar.value = cur;
    }, 500);
    syncVolumeFillWithPlayer();
  } else if (event.data === YT.PlayerState.ENDED) {
    console.log("   → Video ENDED, xóa bài và chuyển tiếp");

    clearInterval(progressInterval);

    // ❌ Xoá bài hiện tại
    const { li } = songElements[currentIndex];
    li.remove();
    songElements.splice(currentIndex, 1);

    // ⚠️ Cập nhật lại index của các bài còn lại
    songElements.forEach((item, i) => {
      item.li.dataset.index = i;
    });

    // Nếu còn bài → phát tiếp bài kế
    if (currentIndex < songElements.length) {
      playSongAtIndex(currentIndex); // Không +1 vì splice đã dịch mảng lại
    } else {
      // Hết bài → reset UI
      console.log("   → Hết playlist");
      const icon = playPauseBtn.querySelector("i");
      icon.classList.replace("fa-pause", "fa-play");
      isPlaying = false;
      innerBox.style.animationPlayState = "paused";
      innerBox.classList.remove("rotating");
      innerBox.style.backgroundImage = "";
      songTitle.innerHTML = "Chưa phát bài nào";
      songTitle.classList.remove("playing");
      progressBar.value = 0;
      currentIndex = -1;
    }
  }
}

//playlist lưu bài hát
function playSongAtIndex(index) {
  if (index < 0 || index >= songElements.length) return;

  currentIndex = index;

  const { li, videoId, title, totalSec } = songElements[index];

  // Cập nhật UI active
  document
    .querySelectorAll(".song-list li.active")
    .forEach((el) => el.classList.remove("active"));
  li.classList.add("active");

  // Update UI
  innerBox.style.backgroundImage = `url('https://img.youtube.com/vi/${videoId}/hqdefault.jpg')`;
  songTitle.innerHTML = `<span>${title}</span>`;
  songTitle.classList.add("playing");
  progressBar.max = totalSec;
  progressBar.value = 0;

  // UI state: play
  const icon = playPauseBtn.querySelector("i");
  if (!icon.classList.contains("fa-pause")) {
    icon.classList.replace("fa-play", "fa-pause");
  }
  isPlaying = true;
  innerBox.classList.add("rotating");
  innerBox.style.animationPlayState = "running";

  // ✅ Load video đúng cách
  if (player && typeof player.loadVideoById === "function") {
    player.loadVideoById({
      videoId: videoId,
      startSeconds: 0,
    });

    setTimeout(() => {
      if (player && typeof player.setVolume === "function") {
        player.setVolume(0);
      }
    }, 500);

    // 🔄 Gửi yêu cầu phát bài mới lên Lua
    fetch(`https://${GetParentResourceName()}/play_music`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        url: `https://youtu.be/${videoId}`,
        seekTime: player?.getCurrentTime?.() ?? 0,
      }),
    });
  }
}

document.getElementById("next-song").addEventListener("click", () => {
  if (currentIndex + 1 < songElements.length) {
    playSongAtIndex(currentIndex + 1);
  }
});

document.getElementById("prev-song").addEventListener("click", () => {
  if (currentIndex - 1 >= 0) {
    playSongAtIndex(currentIndex - 1);
  }
});

// Cho phép user kéo để seek video
progressBar.addEventListener("input", () => {
  if (player && typeof player.seekTo === "function") {
    const seekTime = progressBar.value;
    player.seekTo(seekTime, true); // YouTube video

    // 🔁 Gửi về Lua để xSound cũng tua theo
    fetch(`https://${GetParentResourceName()}/seek_music`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ seekTime }),
    });
  }
});

// Nút Volume
const volumeIcon = document.getElementById("volume-icon");
const volumeWrapper = document.getElementById("volume-wrapper");
const volumeBar = document.getElementById("volume-bar");
const volumeFill = document.getElementById("volume-fill");

let isVolumeVisible = false;
let isDraggingVolume = false;

// ⏫ Hàm dùng lại để tính âm lượng từ vị trí click/kéo
function updateVolumeFromEvent(e) {
  const barRect = volumeBar.getBoundingClientRect();
  const clientX = e.clientX ?? e.touches?.[0]?.clientX;
  const clickX = clientX - barRect.left;
  const percentage = Math.max(0, Math.min(1, clickX / barRect.width));
  const volume = Math.round(percentage * 100);

  // Cập nhật thanh fill
  volumeFill.style.width = `${volume}%`;

  // 🔇 KHÔNG cập nhật YouTube volume nữa
  // player.setVolume(volume);

  // 🟢 Gửi về server để set xSound volume
  fetch(`https://${GetParentResourceName()}/set_volume`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({ volume }), // giá trị từ 0 đến 100
  });
}

// 🟢 1. Click icon → toggle thanh volume
volumeIcon.addEventListener("click", () => {
  isVolumeVisible = !isVolumeVisible;
  volumeWrapper.classList.toggle("active");

  // 🟢 Khi hiện ra thì gọi Lua lấy volume
  if (isVolumeVisible) {
    fetch(`https://${GetParentResourceName()}/get_current_volume`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    })
      .then((res) => res.json())
      .then((data) => {
        if (typeof data.volume === "number") {
          volumeFill.style.width = `${data.volume}%`;
        }
      });
  }
});

// 🟢 2. Click một điểm bất kỳ trong thanh
volumeBar.addEventListener("click", (e) => {
  updateVolumeFromEvent(e);
});

// 🟢 3. Kéo chuột (mousedown → mousemove → mouseup)
volumeBar.addEventListener("mousedown", (e) => {
  isDraggingVolume = true;
  updateVolumeFromEvent(e);
});

document.addEventListener("mousemove", (e) => {
  if (isDraggingVolume) {
    updateVolumeFromEvent(e);
  }
});

document.addEventListener("mouseup", () => {
  isDraggingVolume = false;
});

function syncVolumeFillWithPlayer() {
  if (player && typeof player.getVolume === "function") {
    const volume = player.getVolume(); // 0–100
    volumeFill.style.width = `${volume}%`;
  }
}

// Nut Distance

const distanceWrapper = document.getElementById("distance-wrapper");
const distanceBar = document.getElementById("distance-bar");
const distanceFill = document.getElementById("distance-fill");
const distanceIcon = document.getElementById("distance-icon");

let isDistanceVisible = false;

distanceIcon.addEventListener("click", () => {
  isDistanceVisible = !isDistanceVisible;
  distanceWrapper.classList.toggle("active", isDistanceVisible);
});

distanceBar.addEventListener("click", (e) => {
  const barRect = distanceBar.getBoundingClientRect();
  const clickX = e.clientX - barRect.left;
  const percentage = Math.max(0, Math.min(1, clickX / barRect.width));
  const distance = Math.round(percentage * 50); // có thể scale lại nếu muốn

  // Cập nhật fill
  distanceFill.style.width = `${(distance / 50) * 100}%`;

  // Gửi về Lua (NUI callback) để set range
  fetch(`https://${GetParentResourceName()}/set_range`, {
    method: "POST",
    headers: { "Content-Type": "application/json; charset=UTF-8" },
    body: JSON.stringify({ range: distance }),
  })
    .then((res) => res.json())
    .then((data) => {
      if (!data.success) console.error("set_range lỗi", data);
    });
});
