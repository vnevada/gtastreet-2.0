window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
    }
    if (item.display == true) {
        $(".container").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function CreateDescriptionMarker() {
    const date = document.getElementById("date").value
    const content =document.getElementById("content").value
    const image =document.getElementById("image").value
    $.post('https://information_marker/createDescription', JSON.stringify({date: date, content: content, image: image}));
    $(".container").fadeOut(300);
}

function RemoveDescription(id) {
    $.post('https://information_marker/removeDescription', JSON.stringify({id: id}));
    $(".container").fadeOut(300);
}

function CloseMenu() {
    $.post('https://information_marker/escape');
    $(".container").fadeOut(300);
}

window.addEventListener('message', function (event) {
    var data = event.data;

    var buttonRemove = ''

    if (data.owner) {
        buttonRemove = '<button class="button buttonCancel" onclick="RemoveDescription(' + data.id + ')">Xóa bỏ</button>'
    }

    $(".container").empty();
    if (data.create === true) {
        $(".container").append(`
            <div class="header">
                    <p>Create Information Marker</p>
                    <div class="close-tab" onclick="CloseMenu()">x</div>
            </div>
            
            <div class="main">
                <div class="content">
                    <form>
                        <label>Thời gian</label>
                        <input type="number" id="date" placeholder="1 đến 7">
                        <hint>Đây là thời gian duy trì IMarker, ít nhất là 1 ngày và nhiều nhất là 7 ngày</hint>
                        <label>Hình ảnh</label>
                        <input type="string" id="image" placeholder="Liên kết hình ảnh (https://media.discordapp.net/attachments...)">
                        <hint>Kích thước ảnh khuyến nghị: 1920x740p (Ngang: 1920 - Cao 740)</hint>
                        <label>Nội dung</label>
                        <textarea id="content" placeholder="Nhập nội dung muốn tạo..."></textarea>
                        <textfooter style="text-align:center">Việc sử dụng Information Marker cũng có quy định riêng, hãy xem trước tại wiki.gtastreet.com</textfooter>
                    </form>

                <div class="footer">
                    <button class="button buttonEntered" onclick="CreateDescriptionMarker()">Khởi tạo</button>
                </div>
                </div>
            </div>
        `);
    }
    console.log(data.image)
    if (data.check === true & data.image === 'Không có') {
        $(".container").append(`
            <div class="header" style="margin-top: 19%;">
                <p>Xem thông tin tại khu vực hiện tại</p>
                <div class="close-tab" style="top: 34.8%;" onclick="CloseMenu()">x</div>
            </div>

            <div class="main">
                <div class="content">
                    <div class="label">
                        <div class="label-text">${data.content}</div>
                    </div>
                    <div class="footer">
                        ${buttonRemove}
                        <button class="button buttonEntered" onclick="CloseMenu()">Đã xem</button>
                    </div>
                </div>
            </div>
        `);
    }
    if (data.check === true & data.image !== 'Không có') {
        $(".container").append(`
            <div class="header-check">
                <p>Xem thông tin tại khu vực hiện tại</p>
                <div class="close-tab" onclick="CloseMenu()">x</div>
            </div>
            
            <div class="main">
                <div class="content">
                    <div class="label">
                        <div class="label-text">${data.content}</div>
                    </div>
                    <div id="bannerIMG" class="banner"></div>
                    <div class="footer">
                    ${buttonRemove}
                        <button class="button buttonEntered" onclick="CloseMenu()">Đã xem</button>
                    </div>
                </div>
            </div>
        `);
        document.getElementById('bannerIMG').style.backgroundImage = 'url(' + data.image + ')'
    }
});
