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
    $.post('https://vAlarm/close-menu');
    $(".container").fadeOut(100);
}

function SelectMenu(type) {
    $.post(`https://vAlarm/select-menu`, JSON.stringify({type: type}));
}

function OrderItem(item) {
    $.post(`https://vAlarm/order-item`, JSON.stringify({item: item}));
}

function SelectListMenu(type) {
    let item = {
        information:     `class="inactive" onclick="SelectMenu('information')"`,
        order:           `class="inactive" onclick="SelectMenu('order')"`,
    }

    if (type == 'information') { item.information = `class="active"`}
    if (type == 'order')       { item.order = `class="active"`}

    $(".content").empty()
    $(".content").append(`
        <div class="listmenu">
            <a ${item.information}>      <i class="icon fa-solid fa-car"></i>Thông tin phương tiện</a>
            <a ${item.order}>            <i class="icon fa-solid fa-cart-plus"></i>Đặt hàng</a>
        </div>
    `)
}

function SelectRequest(id, item) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        console.log(elements[i].id, id)
        if (elements[i].id !== id) {
            document.getElementById(elements[i].id).style.color = "rgba(87, 87, 87, 0.651)"
            document.getElementById(elements[i].id).style.border = '1px solid rgba(87, 87, 87, 0.651)'
            document.getElementById(elements[i].id).style.backgroundColor = '#ffffff00'
        }
    }

    document.getElementById(id).style.color = "#b3b3b3"
    document.getElementById(id).style.border = '1px solid #424242'
    document.getElementById(id).style.backgroundColor = '#424242'

    $('.footer').empty()
    $('.footer').append(`
        <div class="footer">
            <button class="primary" onclick="OrderItem('${item}')">Đặt hàng</button>
        </div>
    `)
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        SelectListMenu(data.type)

        if (data.type == 'information') {

            let alarm = 'Không có'

            if (data.vehicleAlarm == 'standard') { alarm = 'Thiết bị báo động loại tiêu chuẩn' }
            if (data.vehicleAlarm == 'standardplus') { alarm = 'Thiết bị báo động loại tiêu chuẩn+' }

            $(".content").append(`
                <label for="vehicle-name">Tên phương tiện:</label>
                <input class="user" type="text" id="name" name="name" placeholder="${data.vehicleName}" minlength="10" maxlength="30" size="15" disabled></input>

                <label for="vehicle-type">Loại phương tiện:</label>
                <select name="vehicle-type" id="vehicle-type" disabled>
                    <option value="Xe 4 bánh">Xe 4 bánh</option>
                    <option value="Xe 2 bánh">Xe 4 bánh</option>
                    <option value="Thuyền">Thuyền</option>
                    <option value="Trực thăng">Trực thăng</option>
                    <option value="Máy bay">Máy bay</option>
                    <option value="Tàu ngầm">Tàu ngầm</option>
                    <option value="Trailer">Trailer</option>
                    <option value="Tàu hỏa">Tàu hỏa</option>
                </select>
    
                <label class="block" for="story">Tình trạng phương tiện:</label>
                <div class="list">
                    <div class="text">
                        <i class="icon fa-solid fa-car-burst"></i>${data.vehicleHealth.total}%
                        <span class="texthover">
                            Engine: ${data.vehicleHealth.engine}%<br>
                            Body: ${data.vehicleHealth.body}%<br>
                            Petrol Tank: ${data.vehicleHealth.tank}%
                        </span>
                    </div>
                    <div class="text">
                        <i class="icon fa-solid fa-gas-pump"></i>${data.vehicleFuel}%
                    </div>
                    <div class="text">
                        <i class="icon fa-solid fa-car-on"></i>${data.vehicleAlarm}
                        <span class="texthover">${alarm}</span>
                    </div>
                </div>
            `)
            document.getElementById('vehicle-type').value = data.vehicleType
        } else if (data.type == 'order') {

            $(".content").append(`
                <div class="list-request">
                    <div class="request-item" id="item-toolkit" onclick="SelectRequest('item-toolkit', 'toolkit')">
                        <a><i class="icon fa-solid fa-tags"></i>Toolkit</a>
                        <a><i class="icon fa-solid fa-hand-holding-dollar"></i></i>$50/1 cái</a>
                        <a><i class="icon fa-solid fa-list-ol"></i></i>Sửa chữa phương tiện</a>
                        <img class="preview" src="img/toolkit.png">
                    </div>
                    <div class="request-item" id="item-carplay" onclick="SelectRequest('item-carplay', 'carplay')">
                        <a><i class="icon fa-solid fa-tags"></i>Car Play</a>
                        <a><i class="icon fa-solid fa-hand-holding-dollar"></i></i>$1,200/1 cái</a>
                        <a><i class="icon fa-solid fa-list-ol"></i></i>Dùng để lắp lên xe</a>
                        <img class="preview" src="img/carplay.png">
                    </div>
                    <div class="request-item" id="item-carplay-installar" onclick="SelectRequest('item-carplay-installar', 'radioinstallar')">
                        <a><i class="icon fa-solid fa-tags"></i>Car Play Installar</a>
                        <a><i class="icon fa-solid fa-hand-holding-dollar"></i></i>$2,950/1 cái</a>
                        <a><i class="icon fa-solid fa-list-ol"></i></i>Bộ dụng cụ để lắp Car Play</a>
                        <img class="preview" src="img/radioinstallar.png">
                    </div>
                    <div class="request-item" id="item-standard-alarm" onclick="SelectRequest('item-standard-alarm', 'standard-alarm')">
                        <a><i class="icon fa-solid fa-tags"></i>Alarm Standard</a>
                        <a><i class="icon fa-solid fa-hand-holding-dollar"></i></i>$500/1 cái</a>
                        <a><i class="icon fa-solid fa-list-ol"></i></i>Chỉ hú còi</a>
                        <img class="preview" src="img/standard.png">
                    </div>
                    <div class="request-item" id="item-standard-alarm-plus" onclick="SelectRequest('item-standard-alarm-plus', 'standard-alarm-plus')">
                        <a><i class="icon fa-solid fa-tags"></i>Alarm Standard Plus</a>
                        <a><i class="icon fa-solid fa-hand-holding-dollar"></i></i>$750/1 cái</a>
                        <a><i class="icon fa-solid fa-list-ol"></i></i>Hú còi & thông báo</a>
                        <img class="preview" src="img/standard_plus.png">
                    </div>
                    
                </div>
            
                <div class="footer">
                    <button class="primary">Đặt hàng</button>
                </div>
            `)
        }
    }
});