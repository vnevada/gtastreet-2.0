const alertContainer = document.getElementById('alert-container');
const alertTitle = document.getElementById('alert-title');
const alertMessage = document.getElementById('alert-message');
const yesBtn = document.getElementById('yes-btn');
const noBtn = document.getElementById('no-btn');

let currentCallback = null;
let currentDialogId = null; // Biến mới để lưu trữ dialogId

function openDialog(title, message, labelConfirm, labelCancel, dialogId, callback) {
    alertTitle.textContent = title;
    alertMessage.textContent = message;
    yesBtn.textContent = labelConfirm;
    noBtn.textContent = labelCancel;
    currentDialogId = dialogId; // Lưu dialogId vào biến
    currentCallback = callback;
    alertContainer.classList.add('show');
}

function closeDialog() {
    alertContainer.classList.remove('show');
}

yesBtn.addEventListener('click', () => {
    closeDialog();
    if (currentCallback) {
        currentCallback(true);
        currentCallback = null;
        currentDialogId = null;
    }
});

noBtn.addEventListener('click', () => {
    closeDialog();
    if (currentCallback) {
        currentCallback(false);
        currentCallback = null;
        currentDialogId = null;
    }
});

window.addEventListener('message', (event) => {
    if (event.data.type === 'showDialog') {
        // Truyền dialogId vào hàm openDialog
        openDialog(event.data.title, event.data.message, event.data.labelConfirm, event.data.labelCancel, event.data.dialogId, (result) => {
            fetch(`https://${GetParentResourceName()}/dialogCallback`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify({
                    result: result,
                    dialogId: currentDialogId // Đã thêm dialogId vào dữ liệu gửi về
                })
            });
        });
    }
});