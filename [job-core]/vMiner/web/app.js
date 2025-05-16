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
    $.post('https://vMiner/close-menu');
    $(".container").fadeOut();
    $('.header').empty()
    $('.content').empty()
}

function SelectItem(name) {
    $.post(`https://vMiner/selected-item`, JSON.stringify({item: name}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.nav == true) {
            $('.header').empty(``)
            $('.header').append(`<p>Lò nung khoáng sản</p>`)
            $('.content').empty()
            $('.content').append(`
                <table id="nav">
                    <tr>
                        <th>Khoáng sản</th>
                        <th>Yêu cầu</th>
                        <th>Chi phí</th>
                        <th>Thao tác</th>
                    </tr>
                </table>
            `)
        } else {
            $("#nav").append(`
                <tr>
                    <td>${data.label}</td>
                    <td>${data.required}</td>
                    <td>$${data.price}</td>
                    <td><button class="button buttonEntered" onclick="SelectItem('${data.item}')">Tiến hành</button></td>
                </tr>
            `)
        }
    }
});