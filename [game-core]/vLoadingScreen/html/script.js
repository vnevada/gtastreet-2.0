// Music control
const music = document.getElementById('bg-music');
const muteBtn = document.getElementById('mute-btn');
music.play().catch(()=>{});
music.muted = false;
music.play();

muteBtn.addEventListener('click', () => {
  music.muted = !music.muted;
  // Chỉ đổi text của span.icon, không chạm tới button.textContent
  const icon = muteBtn.querySelector('.icon');
  if (icon) {
    icon.textContent = music.muted ? '🔇' : '🔊';
  }
});

// Popup logic
const tabBtns = document.querySelectorAll('.tab-btn');
tabBtns.forEach(btn => {
  btn.addEventListener('click', () => {
    const targetId = btn.dataset.target;
    const panel    = document.getElementById(targetId);
    // Ẩn tất cả rồi chỉ toggle đúng panel này
    document.querySelectorAll('.tab-wrapper').forEach(w => w.classList.remove('active'));
    panel.classList.toggle('active');
  });
});

// Đóng popup khi click ra ngoài grid
document.querySelectorAll('.tab-wrapper').forEach(wrapper => {
  wrapper.addEventListener('click', e => {
    if (e.target === wrapper) {
      wrapper.classList.remove('active');
    }
  });
});

//Loading bar
window.addEventListener('message', function(e) {
    if (e.data.eventName === 'loadProgress') {
        const fill = document.getElementById('loading-bar-fill');
        if (fill) {
            const percent = Math.floor(e.data.loadFraction * 100);
            fill.style.width = percent + "%";
        }

        if (e.data.loadFraction >= 1.0) {
            document.body.style.display = "none";
        }
    }
});