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
    $.post('https://mechGarage/CloseMenu');
}

function SelectMenu(type, id) {
    $.post('https://mechGarage/SelectMenu', JSON.stringify({type: type, id: id}));
}

let currentType = ''

function firstUpper(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function SelectVehicle(plate, model, status, parking, rental, price) {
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

    let buttonSpawn = `<button class="button ${buttonStatus}" onclick="Clicked('${plate}', '${model}', '${status}')"><i class="fa-solid fa-caret-right"></i> ${textStatus}</button>`

    $(".footer").empty()
    $(".footer").append(`
        ${buttonSpawn}
    `)
}

function Clicked(plate, model, status, price) {
    $.post('https://mechGarage/TakeVehicle', JSON.stringify({plate: plate, model: model, status: status, price: price, type: currentType}));
}

function SelectVehicleMenu(type) {
    $.post('https://mechGarage/SelectVehicleMenu', JSON.stringify({type: type}));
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

            $(".header").empty()
            $(".header").append(`
                <p>Business Garage of ${data.mechGarage}</p>
            `)
        }
        
        
        if (data.results == true) {
            let model = firstUpper(data.model)

            let health = 'health-normal'
            if (data.health < 700) {health = 'health-lower'}
            if (data.health < 400) {health = 'health-warn'}

            $(".content").append(`
                <div class="item" id='${data.plate}' onclick="SelectVehicle('${data.plate}', '${data.model}')" style="background-repeat: round; background-position-x: 4rem; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/${data.model}.png);">
                    <p class="item-name">${model} (${data.plate})</p>
                     <p class="item-status">${data.owner} (#${data.ownerid})</p>
                    <p class="item-health"><progress id="${health}" value="${data.health}" max="1000"></progress></p>
                </div>
            `);
            document.getElementById(data.plate).item = data.model
        }

        if (data.nomore == true) {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">${data.mechGarage} không có bất kỳ phương tiện nào đang trong Garage</div>
                </div>
            `);
        }
        $(".footer").empty()
        $(".footer").append(`
        `)
        // <button class="button buttonClosed" onclick="CloseMenu()"><i class="fa-solid fa-arrow-right-from-bracket"></i> Thoát</button>
    }
});