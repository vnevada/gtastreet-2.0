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
    $.post('https://faction_garage/CloseMenu');
}

function SelectMenu(type, id) {
    $.post('https://faction_garage/SelectMenu', JSON.stringify({type: type, id: id}));
}


let currentType = ''

function firstUpper(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function SelectVehicle(garageId, plate, model, status) {
    var elements = document.getElementsByClassName("item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== model) {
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
    
    let textStatus = 'Lấy xe'
    let buttonStatus = 'buttonGreen'
    if (status == 1) {textStatus = 'Cất xe', buttonStatus = 'buttonSeconds'}

    let buttonSpawn = `<button class="button ${buttonStatus}" onclick="Clicked('${plate}', '${model}', '${status}')">${textStatus}</button>`

    $(".footer").empty()
    $(".footer").append(`
        ${buttonSpawn}
        <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
    `)
}

function Clicked(plate, model, status, price) {
    console.log(price)
    $.post('https://faction_garage/Clicked', JSON.stringify({plate: plate, model: model, status: status, price: price, type: currentType}));
}

function SelectVehicleMenu(type, garageId) {
    $.post('https://faction_garage/SelectVehicleMenu', JSON.stringify({type: type, garageId: garageId}));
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


        currentType = data.type

        console.log('garageId', data.garageId)
        let menu = {
            despawn: `<a class="unactive" onclick="SelectVehicleMenu(0, ${data.garageId})">Trong Garage</a>`,
            spawn: `<a class="unactive" onclick="SelectVehicleMenu(1, ${data.garageId})">Đang sử dụng</a>`
        }
        if (data.type == 0) { menu.despawn = `<a class="active">Trong Garage</a>` }
        if (data.type == 1) { menu.spawn = `<a class="active">Đang sử dụng</a>` }

        $(".listmenu").empty()
        $(".listmenu").append(`
            ${menu.despawn}
            ${menu.spawn}
        `)

        if (data.results == true) {

            let lastDriver = ``
            if (data.status == 0) {lastDriver = `<p class="item-status">${data.lastDriver}</p>`}
            if (data.status == 1) {lastDriver = `<p class="item-status">${data.lastDriver}</p>`}


            let model = firstUpper(data.model)
            $(".content").append(`
                <div class="item" id='${data.plate}' onclick="SelectVehicle(${data.garageId}, '${data.plate}', '${data.model}', ${data.status})" style="background-repeat: round; background-position-x: 4rem; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/${data.model}.png);">
                    <p class="item-name">${model} (${data.plate})</p>
                    ${lastDriver}
                </div>
            `);
            document.getElementById(data.plate).item = data.model
        }

        let nomore = 'N/A'
        if (data.type == 1) { nomore = `đang sử dụng` }
        if (data.type == 0)   { nomore = `đang trong kho` }

        if (data.nomore == true) {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Garage không có phương tiện ${nomore}</div>
                </div>
            `);
        }
        $(".footer").empty()
        $(".footer").append(`
            <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
        `)
    }
});