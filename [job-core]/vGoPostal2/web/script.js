// Các element của giao diện
const panelContainer = document.getElementById('panel-container');
const createPanel = document.getElementById('create-panel');
const managePanel = document.getElementById('manage-panel');
const createGroupBtn = document.getElementById('create-group-btn');
const closeBtns = document.querySelectorAll('.close-btn');
const invitePlayerBtn = document.getElementById('invite-btn');
const membersList = document.getElementById('group-members-list');
const progressBar = document.querySelector('.progress-bar');

// Hàm để cập nhật thanh tiến trình
function updateProgressBar(progress) {
    if (progressBar) {
        // Đảm bảo giá trị nằm trong khoảng 0-100
        const clampedProgress = Math.max(0, Math.min(100, progress));
        progressBar.style.width = clampedProgress + '%';
    }
}

// Lắng nghe sự kiện click nút "Tạo Nhóm"
if (createGroupBtn) {
    createGroupBtn.addEventListener('click', () => {
        // Gửi yêu cầu tạo nhóm mà không cần tên từ input
        fetch(`https://${GetParentResourceName()}/createGroup`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json; charset=UTF-8',
            },
            body: JSON.stringify({})
        });
    });
}

// Lắng nghe sự kiện click nút "Mời Người Vào Nhóm"
if (invitePlayerBtn) {
    invitePlayerBtn.addEventListener('click', () => {
        const playerIdInput = document.getElementById('player-identifier');
        if (playerIdInput && playerIdInput.value) {
            const playerId = playerIdInput.value;
            fetch(`https://${GetParentResourceName()}/inviteToGroup`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify({ playerId: playerId })
            });
            playerIdInput.value = '';
        } else {
            console.error('Vui lòng nhập ID người chơi.');
        }
    });
}

// Lắng nghe sự kiện click nút "Xóa" trên danh sách thành viên
document.addEventListener('click', (event) => {
    if (event.target.classList.contains('kick-btn')) {
        const listItem = event.target.closest('li');
        if (listItem) {
            const memberId = listItem.querySelector('.member-id').textContent;
            fetch(`https://${GetParentResourceName()}/kickMember`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify({ memberId: memberId })
            });
        }
    }
});

// Lắng nghe sự kiện click nút "Đóng"
closeBtns.forEach(btn => {
    btn.addEventListener('click', () => {
        fetch(`https://${GetParentResourceName()}/closeGroupPanel`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json; charset=UTF-8',
            },
            body: JSON.stringify({})
        });
    });
});

// Hàm để cập nhật danh sách thành viên
function updateGroupMembers(members) {
    membersList.innerHTML = '';
    if (members && Array.isArray(members)) {
        members.forEach(member => {
            const listItem = document.createElement('li');
            listItem.classList.add('member-list-item');
            listItem.innerHTML = `
                <span class="member-name">${member.Name}</span>
                <span class="member-id">${member.Role}</span>
                <div class="member-actions">
                    <button class="btn danger-btn small-btn kick-btn">Xóa</button>
                </div>
            `;
            membersList.appendChild(listItem);
        });
    } else {
        const listItem = document.createElement('li');
        listItem.textContent = 'Chưa có thành viên nào trong nhóm.';
        membersList.appendChild(listItem);
    }
}

// Lắng nghe thông điệp từ Lua
window.addEventListener('message', (event) => {
    const data = event.data;
    if (data.type === 'showUI') {
        panelContainer.classList.remove('hidden');
    } else if (data.type === 'hideUI') {
        panelContainer.classList.add('hidden');
    } else if (data.type === 'showCreatePanel') {
        createPanel.classList.remove('hidden');
        managePanel.classList.add('hidden');
    } else if (data.type === 'showManagePanel') {
        createPanel.classList.add('hidden');
        managePanel.classList.remove('hidden');
        if (data.members) {
            updateGroupMembers(data.members);
        }
        if (data.progress) {
            updateProgressBar(data.progress);
        }
    } else if (data.type === 'updateProgress') {
        updateProgressBar(data.progress);
    }
});