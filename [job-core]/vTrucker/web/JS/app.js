let ResourceName = 'trucker'

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.clear == true) {
        $(".content").empty();
    }
    if (data.display == true) {
        $(".container").show();
    }
    if (data.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function CloseMenu() {
    $.post('https://vTrucker/CloseMenu');
    $(".container").fadeOut();
    $('.header').empty()
    $('.content').empty()
}

function CheckShipment(type) {
    $.post(`https://vTrucker/check-shipment`, JSON.stringify({type: type}));
}

function FindShipment(id, type) {
    $.post(`https://vTrucker/find-shipment`, JSON.stringify({id: id, type: type}));
}


function SelectedMenu(type, id, item) {
    if (type == 'supply') {
        $.post(`https://vTrucker/trucker-selected-supply`, JSON.stringify({id: id, item: item}));
    } else if (type == 'order') {
        $.post(`https://vTrucker/trucker-selected-order`, JSON.stringify({id: id}));
    }
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true && data.check === false) {
        if (data.type == 'supply') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Start Shipment > Lựa chọn nguồn hàng</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Kho lấy hàng</th>
                            <th>Đang bán</th>
                            <th>Đang có</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`<a>Hãy lựa chọn nguồn hàng bạn muốn mua để bán cho các doanh nghiệp</a>`)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                        <td><button class="button buttonEntered" onclick="SelectedMenu('supply' ,'${data.id}', '${data.item}')">Chọn</button></td>
                    </tr>
                `)
            }
        }

        if (data.type == 'order') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Start Shipment > Lựa chọn đơn hàng</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Doanh nghiệp</th>
                            <th>Đặt hàng</th>
                            <th>Đang cần</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`<a>Hãy lựa chọn doanh nghiệp phù hợp để tiếp tục</a>`)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                        <td><button class="button buttonEntered" onclick="SelectedMenu('order', '${data.id}', '${data.item}')">Chọn</button></td>
                    </tr>
                `)
            }
        }
    }
    if (data.display === true && data.check === true) {
        if (data.type == 'supply') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Start Shipment > Kiểm tra nguồn hàng</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Kho lấy hàng</th>
                            <th>Đang bán</th>
                            <th>Đang có</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonEntered" onclick="CheckShipment('order')">Check Order</button>
                `)
            } else {
                $("#nav").append(`
                    <tr onclick="FindShipment(${data.id}, 'supply')">
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                    </tr>
                `)
            }
        }

        if (data.type == 'order') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Start Shipment > Kiểm tra đơn hàng</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Doanh nghiệp</th>
                            <th>Đặt hàng</th>
                            <th>Đang cần</th>
                            <th>Giá tiền/thùng</th>
                            <th>Vị trí</th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonEntered" onclick="CheckShipment('supply')">Check Supply</button>
                `)
            } else {
                $("#nav").append(`
                    <tr onclick="FindShipment(${data.id}, 'order')">
                        <td>${data.name}</td>
                        <td>${data.item}</td>
                        <td>${data.stock} thùng</td>
                        <td>$${data.price}/1 thùng</td>
                        <td>${data.location}</td>
                    </tr>
                `)
            }
        }
    }
});