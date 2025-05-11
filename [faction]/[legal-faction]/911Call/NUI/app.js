window.addEventListener('message', function (event) {
    var item = event.data;

    if (item.display == true) {
        $(".container").fadeIn(500);
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function CloseMenu() {
    $.post('https://911Call/close-menu');
    $(".container").fadeOut(100);
}

function SelectListMenu(type, data) {
    let item = {
        newRequest:     `class="inactive" onclick="SelectMenu('newRequest')"`,
        viewRequest:    `class="inactive" onclick="SelectMenu('viewRequest')"`,
        archiveRequest: `class="inactive" onclick="SelectMenu('archiveRequest')"`,
    }

    if (type == 'newRequest') { item.newRequest = `class="active"`}
    if (type == 'viewRequest') { item.viewRequest = `class="active"`}
    if (type == 'archiveRequest') { item.archiveRequest = `class="active"`}

    $(".content").empty()
    if (data == 'gov') {
        $(".content").append(`
            <div class="listmenu">
                <a ${item.newRequest}>      <i class="icon fa-solid fa-phone-volume"></i>Yêu cầu mới</a>
                <a ${item.viewRequest}>     <i class="icon fa-solid fa-list-ul"></i>Quản lý các yêu cầu</a>
                <a ${item.archiveRequest}>  <i class="icon fa-solid fa-list-check"></i>Yêu cầu đã xử lý</a>
            </div>
        `)
    } else {
        $(".content").append(`
            <div class="listmenu">
                <a ${item.newRequest}>      <i class="icon fa-solid fa-phone-volume"></i>Yêu cầu mới</a>
            </div>
        `)
    }
}

function NewRequest() {
    let data = {
        citizen:    document.getElementById('citizen-name').value,
        toFaction:  document.getElementById('faction-select').value,
        content:    document.getElementById('content').value,
    }
    $.post(`https://911Call/new-request`, JSON.stringify({request: data}));
    CloseMenu()
}

function SelectMenu(type) {
    $.post(`https://911Call/select-menu`, JSON.stringify({type: type}));
}

function InteractRequest(type, value) {
    let data = {
        type: type,
        value: value,
    }
    $.post(`https://911Call/update-request`, JSON.stringify({property: data}));
    CloseMenu()
}

function SelectRequest(id, type) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== id) {
            document.getElementById(elements[i].id).style.color = "rgba(87, 87, 87, 0.651)"
            document.getElementById(elements[i].id).style.border = '1px solid rgba(87, 87, 87, 0.651)'
            document.getElementById(elements[i].id).style.backgroundColor = '#ffffff00'
        }
    }

    document.getElementById(id).style.color = "#b3b3b3"
    document.getElementById(id).style.border = '1px solid #424242'
    document.getElementById(id).style.backgroundColor = '#424242'

    $('.content-request').empty()
    $('.content-request').append(`
        <textarea id="content" name="content" rows="5" cols="30" disabled>${document.getElementById(id).content}\n\nPhone Number: ${document.getElementById(id).phoneNum}</textarea>
    `)

    if (type == 'view') {
        $('.footer').empty()
        $('.footer').append(`
            <div class="footer">
                <button class="reddary"   onclick="InteractRequest('remove', ${id})">Xóa bỏ</button>
                <button class="secondary" onclick="InteractRequest('find', ${id})">Định vị</button>
                <button class="yellowdary"onclick="InteractRequest('accept', ${id})">Tiếp nhận</button>
                <button class="greendary" onclick="InteractRequest('success', ${id})">Hoàn thành</button>
                <button class="secondary" onclick="InteractRequest('copyNum', ${document.getElementById(id).phoneNum})">Copy Number</button>
                <button class="primary"   onclick="InteractRequest('call', '${document.getElementById(id).phoneNum}')">Gọi ${document.getElementById(id).phoneNum}</button>
            </div>
        `)
    }
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.loadRequest !== true) {
            SelectListMenu(data.type, data.listMenu)
        }

        if (data.type == 'newRequest') {
            $(".content").append(`
                <label for="faction-select">Tên người thực hiện:</label>
                <input class="user" type="text" id="citizen-name" name="name" required minlength="10" maxlength="30" size="25"></input>
    
                <label for="faction-select">Gửi yêu cầu đến:</label>
                <select name="faction-select" id="faction-select">
                    <option value="LSPD">LSPD</option>
                    <option value="LSFD">LSFD</option>
                </select>
    
                <label class="block" for="story">Nội dung cần gửi:</label>
                <textarea id="content" name="content" rows="5" cols="30">Nhập nội dung cần gửi đến...</textarea>
    
                <div class="footer">
                    <button class="secondary" onclick="CloseMenu()">Hủy bỏ</button>
                    <button class="primary" onclick="NewRequest()">Gửi đi</button>
                </div>
            `)
        } else if (data.type == 'viewRequest') {

            if (data.loadRequest == true) {
                $(".list-request").append(`
                    <div class="request-item" id="${data.id}" onclick="SelectRequest(${data.id}, 'view')">
                        <a><i class="icon fa-solid fa-phone"></i>${data.caller} #${data.id}</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực ${data.location}</a>
                        <a><i class="icon fa-solid fa-clock"></i>${data.date} (UTC +7)</a>
                        <a><i class="icon fa-solid fa-walkie-talkie"></i>${data.handler}</a>
                    </div>
                `)
                document.getElementById(data.id).content  = data.content
                document.getElementById(data.id).phoneNum = data.phoneNum
                document.getElementById(data.id).coords   = data.coords
                
            } else {
                $(".content").append(`
                    <div class="list-request">                
                    </div>
        
                    <div class="content-request">
                        <textarea id="content" name="content" rows="5" cols="30" disabled>Không có dữ liệu...</textarea>
                    </div>
                    
                    <div class="footer">
                    </div>
                `)
            }
        } else if (data.type == 'archiveRequest') {

            if (data.loadRequest == true) {
                $(".list-request").append(`
                    <div class="request-item" id="${data.id}" onclick="SelectRequest(${data.id}, 'archive')">
                        <a><i class="icon fa-solid fa-phone"></i>${data.caller} #${data.id}</a>
                        <a><i class="icon fa-solid fa-street-view"></i>Khu vực ${data.location}</a>
                        <a><i class="icon fa-solid fa-clock"></i>${data.date} (+7:00 UTC) </a>
                        <a><i class="icon fa-solid fa-walkie-talkie"></i>${data.handler}</a>
                    </div>
                `)
                document.getElementById(data.id).content  = data.content
                document.getElementById(data.id).phoneNum = data.phoneNum
                document.getElementById(data.id).coords   = data.coords
                
            } else {
                $(".content").append(`
                    <div class="list-request">                
                    </div>
        
                    <div class="content-request">
                        <textarea id="content" name="content" rows="5" cols="30" disabled>Không có dữ liệu...</textarea>
                    </div>
                    
                    <div class="footer">
                    </div>
                `)
            }
        }
    }
});