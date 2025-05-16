window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();

    }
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
    $.post('https://vCrosshair/exit-from-menu');
    $(".container").fadeOut(100);
}

function SelectCrosshair(name) {
    $.post(`https://vCrosshair/select-crosshair`, JSON.stringify({name: name}));
}

function SelectRequest(name) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== name) {
            document.getElementById(elements[i].id).style.color = "#fff"
            document.getElementById(elements[i].id).style.border = '1px solid #fff'
            document.getElementById(elements[i].id).style.backgroundColor = 'rgba(87, 87, 87, 0.651)'
        }
    }

    document.getElementById(name).style.color = "#fff"
    document.getElementById(name).style.border = '1px solid #424242'
    document.getElementById(name).style.backgroundColor = 'rgba(100, 161, 74, 0.651)'

    $('.footer').empty()
    $('.footer').append(`
        <div class="footer">
            <button class="primary" onclick="SelectCrosshair('${name}')">Xác nhận</button>
        </div>
    `)
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {

        if (data.type == 'select') {
            $(".content").append(`
                <div class="listmenu"></div>
                <div class="list-request"></div>
                <div class="listmenu"></div>
                <div class="footer">
                    <button class="primary" onclick="SelectCrosshair('default')">Crosshair Mặc định</button>
                </div>
            `)
            for( var key in data.item ) {
                const value = data.item[key]
                if (value.status == true) {
                    $(".list-request").append(`
                        <div class="request-item" id="${key}" onclick="SelectRequest('${key}')">
                            <img class="preview" src="crosshair/${key}.png">
                        </div>
                    `);
                }
            }
        }
    } 
});