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
    $.post('https://vehicleSell/CloseMenu');
}

function SelectMenu(type, id) {
    $.post('https://vehicleSell/SelectMenu', JSON.stringify({type: type, id: id}));
}

function firstUpper(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function SelectVehicle(plate, model, status, selling) {
    if (selling == true) { return }
    if (status !== true) { return }
    console.log(selling, status)
    var elements = document.getElementsByClassName("item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== plate) {
            document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/' + document.getElementById(elements[i].id).item + '.png)';
            document.getElementById(elements[i].id).style.backgroundRepeat = "round";
            document.getElementById(elements[i].id).style.backgroundPositionX = "4rem";

            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
            document.getElementById(elements[i].id).style.border = "none"
        }
    }
    document.getElementById(plate).style.opacity = "1.0"
    document.getElementById(plate).style.filter = 'none'
    document.getElementById(plate).style.backgroundRepeat = "round";
    document.getElementById(plate).style.backgroundPositionX = "4rem";
    document.getElementById(plate).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.1), rgba(33, 163, 238, 255)), url(imgs/' + model + '.png)'
    document.getElementById(plate).style.border = "1px solid #3ba2e7e7"

    $(".footer").empty()
    $(".footer").append(`
        <button class="button buttonGreen" onclick="Clicked('${plate}')"><i class="fa-solid fa-right-to-bracket"></i> Tiếp tục</button>
    `)
}

function Clicked(plate, model) {
    $.post('https://vehicleSell/SellVehicle', JSON.stringify({plate: plate, model: model}));
}

function SelectVehicleMenu(type) {
    $.post('https://vehicleSell/SelectVehicleMenu', JSON.stringify({type: type}));
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display == true) {
        if (data.reset == true) {
            itemSelected = ''
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="content">
                </div>
            `);
        }

        if (data.results == true) {
            $(".header").empty()
            $(".header").append(`
                <p>Lựa chọn phương tiện</p>
            `)
            let model = firstUpper(data.model)
            let status = 'Không thể giao dịch'
            if (data.enable == true) {status = 'Có thể giao dịch'}
            if (data.selling == true) {status = 'Đang chờ Admin xử lý giao dịch'}

            console.log(data.selling, data.enable)
            $(".content").append(`
                <div class="item" id='${data.plate}' onclick="SelectVehicle('${data.plate}', '${data.model}', ${data.enable}, ${data.selling})" style="background-repeat: round; background-position-x: 4rem; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/${data.model}.png);">
                    <p class="item-name">${model} (${data.plate})</p>
                    <p class="item-status">${status}</p>
                </div>
            `);
            document.getElementById(data.plate).item = data.model
        }

        if (data.nomore == true) {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Bạn không có phương tiện ${nomore}</div>
                </div>
            `);
        }
        $(".footer").empty()
    }
});