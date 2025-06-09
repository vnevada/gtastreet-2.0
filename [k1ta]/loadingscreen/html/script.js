// Music control
const music = document.getElementById('bg-music');
const muteBtn = document.getElementById('mute-btn');
music.play().catch(()=>{});

muteBtn.addEventListener('click', () => {
  music.muted = !music.muted;
  // Chỉ đổi text của span.icon, không chạm tới button.textContent
  const icon = muteBtn.querySelector('.icon');
  if (icon) {
    icon.textContent = music.muted ? '🔇' : '🔊';
  }
});
// Progress bar sync
let progress = 0;
const bar       = document.getElementById('bar');
const assetBar  = document.getElementById('asset-bar');
const assetPct  = document.getElementById('asset-percent');

function updateProgress(p) {
  const pct = Math.min(100, Math.floor(p));
  bar.style.width    = pct + '%';
  assetBar.style.width = pct + '%';
  assetPct.textContent = pct + '%';
}

function simulateProgress() {
  progress += Math.random() * 10;
  if (progress >= 100) {
    updateProgress(100);
    return;
  }
  updateProgress(progress);
  setTimeout(simulateProgress, 200);
}

window.onload = () => {
  setTimeout(simulateProgress, 500);
};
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