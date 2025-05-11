window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
        $(".header").empty();

    }
    if (item.display == true) {
        $(".container").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener("input", (event) => {
    if (event.isTrusted) {
        $.post(`https://advanced_tape/update-tape`, JSON.stringify({value: document.getElementById("tape").value}));
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function Finish() {
    $.post(`https://advanced_tape/finish-tape`);
}

function Adjust() {
    $.post(`https://advanced_tape/adjust-tape`);
}

document.addEventListener("keyup", (event) => {
    console.log(event.keyCode)
    if (event.isComposing || event.keyCode === 229) {
        return;
    }

    if (event.keyCode === 18) {
        $.post(`https://advanced_tape/hide-cursor`);
    }
});

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $(".content").empty()
        $(".content").append(`
            <div class="slider">
                <input type="range" id="tape" name="tape" value="${data.value}" step="1" min="1" max="14" />
            </div>

            <div class="footer">
                <button class="secondary" onclick="Adjust()">Move</button>
                <button class="primary" onclick="Finish()">Done</button>
            </div>
        `)
    }
});

/*

<div class="listmenu">
    <a class="active"><i class="icon fa-solid fa-phone-volume"></i>Cuộc gọi mới</a>
    <a class="inactive"><i class="icon fa-solid fa-list-ul"></i>Danh sách cuộc gọi</a>
    <a class="inactive"><i class="icon fa-solid fa-list-check"></i>Quản lý các cuộc gọi</a>
</div>

<label for="faction-select">Tên người thực hiện:</label>
<input class="user" type="text" id="name" name="name" required minlength="10" maxlength="30" size="25"></input>

<label for="faction-select">Gửi yêu cầu đến:</label>
<select name="faction-select" id="faction-select">
    <option value="police">LSPD</option>
    <option value="medic">LSFD</option>
</select>

<label class="block" for="story">Nội dung cần gửi:</label>
<textarea id="content" name="content" rows="5" cols="30">Nhập nội dung cần gửi đến...</textarea>

<div class="footer">
    <button class="secondary">Hủy bỏ</button>
    <button class="primary">Gửi đi</button>
</div>

*/

/*
<div class="list-request">
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                    <div class="request-item">
                        <a><i class="icon fa-solid fa-phone"></i>Cuộc gọi bởi Dasion Tran</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực Davis St.</a>
                        <a><i class="icon fa-solid fa-clock"></i>00:00:00</a>
                    </div>
                </div>

                <div class="content-request">
                    <textarea id="content" name="content" rows="5" cols="30" disable>Nhập nội dung cần gửi đến...</textarea>
                </div>
                
                
                <div class="footer">
                    <button class="reddary">Xóa bỏ</button>
                    <button class="greendary">Hoàn thành</button>
                    <button class="primary">Gọi</button>
                </div>

*/