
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
    $.post('https://medical_emslist/close-menu');
    $(".container").fadeOut();
}

function AcceptEMS(id) {
    $.post(`https://medical_emslist/accept`, JSON.stringify({id: id}));
}

function FindEMS(id) {
    $.post(`https://medical_emslist/find`, JSON.stringify({id: id}));
}

function DoneEMS(id) {
    $.post(`https://medical_emslist/done`, JSON.stringify({id: id}));
}


window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display === true) {
        if (data.nav == true) {
            $('.header').empty(``)
            $('.header').append(`<p>EMS List</p>`)
            $('.content').empty()
            $('.content').append(`
                <table id="nav">
                    <tr>
                        <th>Yêu cầu</th>
                        <th>Số điện thoại</th>
                        <th>Thời gian</th>
                        <th>Vị trí</th>
                        <th></th>
                    </tr>
                </table>
            `)
        } else {
            $("#nav").append(`
                <tr>
                    <td>#${data.id}</td>
                    <td>${data.number}</td>
                    <td>${data.time}</td>
                    <td>${data.street}</td>
                    <td>
                        <button class="button buttonEntered" onclick="AcceptEMS(${data.id})">Nhận</button>
                        <button class="button buttonSeconds" onclick="FindEMS(${data.id})">Đánh dấu</button>
                        <button class="button buttonGreen" onclick="DoneEMS(${data.id})">Xong</button>
                    </td>
                </tr>
            `)
        }
    }
});