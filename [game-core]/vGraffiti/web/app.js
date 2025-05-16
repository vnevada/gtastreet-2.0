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
    $.post('https://vGraffiti/exit-from-menu');
    $(".container").fadeOut(100);
}

function SelectGraffiti(model, hash) {
    $.post(`https://vGraffiti/select-graffiti`, JSON.stringify({model: model, hash: hash}));
}

function SelectRequest(model, hash) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== model) {
            document.getElementById(elements[i].id).style.color = "rgba(87, 87, 87, 0.651)"
            document.getElementById(elements[i].id).style.border = '1px solid rgba(87, 87, 87, 0.651)'
            document.getElementById(elements[i].id).style.backgroundColor = '#ffffff00'
        }
    }

    document.getElementById(model).style.color = "#b3b3b3"
    document.getElementById(model).style.border = '1px solid #424242'
    document.getElementById(model).style.backgroundColor = '#424242'

    $('.footer').empty()
    $('.footer').append(`
        <div class="footer">
            <button class="primary" onclick="SelectGraffiti('${model}', ${hash})">Xác nhận</button>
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
                    <button class="secondary">Hãy lựa chọn hình để sơn</button>
                </div>
            `)
            for( var key in data.item ) {
                const value = data.item[key]
                $(".list-request").append(`
                    <div class="request-item" id="${key}" onclick="SelectRequest('${key}', ${value.hash})">
                        <a>${value.name}</a>
                        <img class="preview" src="img/${value.folder}/${key}.png">
                    </div>
                `);
            }
        }
    } 
});