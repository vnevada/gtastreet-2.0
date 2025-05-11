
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
    $.post('https://advanced_payticket/close-menu');
    $(".container").fadeOut();
}

function ViewTicket(ticketId) {
    $.post(`https://advanced_payticket/ticket-view`, JSON.stringify({id: ticketId}));
}

function PayTicket(type, ticketId, price) {
    $.post(`https://advanced_payticket/ticket-pay`, JSON.stringify({type: type, id: ticketId, price: price}));
}

function CheckTicket(type) {
    $.post(`https://advanced_payticket/ticket-check`, JSON.stringify({type: type}));
}


window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display === true) {
        if (data.type == 'citizen') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Ticket > Citizen</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>#</th>
                            <th>Officer</th>
                            <th>Thời gian</th>
                            <th>Số tiền phạt</th>
                            <th></th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CheckTicket('vehicle')">Kiểm tra vé phạt phương tiện</button>
                `)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.ticketId}</td>
                        <td>${data.officer} (#${data.badgenum})</td>
                        <td>${data.time}</td>
                        <td>$${data.realPrice}</td>
                        <td>
                            <button class="button buttonEntered" onclick="PayTicket('citizen', ${data.ticketId}, ${data.price})">Thanh toán</button>
                            <button class="button buttonSeconds" onclick="ViewTicket(${data.ticketId})">Xem vé phạt</button>
                        </td>
                    </tr>
                `)
            }
        }

        if (data.type == 'vehicle') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Ticket > Vehicle</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>#</th>
                            <th>Officer</th>
                            <th>Thời gian</th>
                            <th>Số tiền phạt</th>
                            <th></th>
                        </tr>
                    </table>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CheckTicket('citizen')">Kiểm tra vé phạt cá nhân</button>
                `)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.ticketId}</td>
                        <td>${data.officer} (#${data.badgenum})</td>
                        <td>${data.time}</td>
                        <td>$${data.realPrice}</td>
                        <td>
                            <button class="button buttonEntered" onclick="PayTicket('vehicle', ${data.ticketId}, ${data.price})">Thanh toán</button>
                            <button class="button buttonSeconds" onclick="ViewTicket(${data.ticketId})">Xem vé phạt</button>
                        </td>
                    </tr>
                `)
            }
        }
    }
});