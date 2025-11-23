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

    $("#search").on("keyup", function() {
        var searchTerm = $(this).val().toLowerCase();
        $(".item").each(function() {
            var modelName = $(this).data("model").toLowerCase();
            if (modelName.includes(searchTerm)) {
                $(this).show();
            } else {
                $(this).hide();
            }
        });
    });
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
    // Remove 'selected' class from all items
    $(".item").removeClass("selected");
    // Add 'selected' class to the clicked item
    $("#" + plate).addClass("selected");
    
    let textStatus = 'Lấy xe';
    let buttonStatus = 'buttonGreen';
    if (status == 1) {
        textStatus = 'Cất xe';
        buttonStatus = 'buttonSeconds';
    }

    let buttonSpawn = `<button class="button ${buttonStatus}" onclick="Clicked('${plate}', '${model}', '${status}')">${textStatus}</button>`;

    $(".footer").empty().append(`
        ${buttonSpawn}
        <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
    `);
}

function Clicked(plate, model, status, price) {
    $.post('https://faction_garage/Clicked', JSON.stringify({plate: plate, model: model, status: status, price: price, type: currentType}));
}

function SelectVehicleMenu(type, garageId) {
    $.post('https://faction_garage/SelectVehicleMenu', JSON.stringify({type: type, garageId: garageId}));
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display == true) {
        if (data.reset == true) {
            $(".content").empty();
            $(".footer").empty().append(`<button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>`);
        }

        currentType = data.type;

        let menu = {
            despawn: `<a href="#" class="unactive" onclick="SelectVehicleMenu(0, ${data.garageId})">Trong Garage</a>`,
            spawn: `<a href="#" class="unactive" onclick="SelectVehicleMenu(1, ${data.garageId})">Đang sử dụng</a>`
        }
        if (data.type == 0) { menu.despawn = `<a href="#" class="active">Trong Garage</a>`; }
        if (data.type == 1) { menu.spawn = `<a href="#" class="active">Đang sử dụng</a>`; }

        $(".listmenu").empty().append(`${menu.despawn}${menu.spawn}`);

        if (data.results == true) {
            let modelName = firstUpper(data.model);
            $(".content").append(`
                <div class="item" id='${data.plate}' data-model='${data.model}' onclick="SelectVehicle(${data.garageId}, '${data.plate}', '${data.model}', ${data.status})">
                    <div class="item-icon"><i class="fas fa-car-side"></i></div>
                    <div class="item-details">
                        <p class="item-name">${modelName} (${data.plate})</p>
                        <p class="item-status">${data.lastDriver}</p>
                    </div>
                </div>
            `);
        }

        let nomore = 'N/A';
        if (data.type == 1) { nomore = `đang sử dụng`; }
        if (data.type == 0)   { nomore = `đang trong kho`; }

        if (data.nomore == true) {
            $(".content").empty().append(`
                <div class="message">
                    <div class="message-text">Không có phương tiện ${nomore}</div>
                </div>
            `);
        }
    }
});