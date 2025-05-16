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
    $.post('https://vTruckCrates/close-menu');
}

function SelectMenu(type, id) {
    $.post('https://vTruckCrates/SelectMenu', JSON.stringify({type: type, id: id}));
}

let currentType = ''
let canPlace = false

function firstUpper(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function SelectVehicle(entity, plate, name, code) {
    var elements = document.getElementsByClassName("item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== code) {
            document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/' + document.getElementById(elements[i].id).name + '.png)';
            document.getElementById(elements[i].id).style.backgroundRepeat = "round";
            document.getElementById(elements[i].id).style.backgroundPositionX = "4rem";

            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
            document.getElementById(elements[i].id).style.border = "none"

        }
    }
    document.getElementById(code).style.opacity = "1.0"
    document.getElementById(code).style.filter = 'none'
    document.getElementById(code).style.backgroundRepeat = "round";
    document.getElementById(code).style.backgroundPositionX = "4rem";
    document.getElementById(code).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.1), rgba(33, 163, 238, 255)), url(imgs/' + name + '.png)'
    document.getElementById(code).style.border = "1px solid #3ba2e7e7"
    

    let place = ``
    if (canPlace == true) {
        place = `<button class="button buttonLightGreen" onclick="PlaceCrate('${entity}', '${plate}')"><i class="fa-solid fa-people-carry-box"></i> Chất hàng</button>`
    }

    $(".footer").empty()
    $(".footer").append(`
        <button class="button buttonEntered" onclick="TakeCrate('${entity}', '${plate}', '${name}', '${code}')"><i class="fa-solid fa-dolly"></i> Lấy hàng</button>
        ${place}
    `)
}

function TakeCrate(entity, plate, name, code) {
    $.post('https://vTruckCrates/take-crate', JSON.stringify({entity: entity, plate: plate, name: name, code: code}));
}

function PlaceCrate(entity, plate) {
    $.post('https://vTruckCrates/place-crate', JSON.stringify({entity: entity, plate: plate}));
}

function SelectVehicleMenu(type) {
    $.post('https://vTruckCrates/SelectVehicleMenu', JSON.stringify({type: type}));
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.reset == true) {
        itemSelected = ''
        $(".main-bg").empty()
        $(".main-bg").append(`
            <div class="content">
            </div>
        `);
    }

    if (data.display == true) {
        currentType = data.type
        let menu = {
            crates: `<a class="unactive" onclick="SelectVehicleMenu('personal')">Thùng hàng</a>`,
        }
        if (data.type == 'crates') { menu.crates = `<a class="active">Thùng hàng</a>` }

        $(".listmenu").empty()
        $(".listmenu").append(`
            ${menu.crates}
        `)


        $(".header").empty()
        $(".header").append(`
            <p>${data.model} Trunk (Plate: ${data.plate})</p>
        `)

        if (data.crateCount > 0) {
            for( var key in data.data ) {
                const value = data.data[key]
                $(".content").append(`
                    <div class="item" id='${value.code}' onclick="SelectVehicle('${data.entity}', '${data.plate}', '${value.name}', '${value.code}')" style="background-repeat: round; background-position-x: 4rem; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(imgs/${data.model}.png);">
                        <p class="item-name">Thùng hàng #${value.code}</p>
                        <p class="item-type">Loại hàng hóa: ${value.name}</p>
                    </div>
                `);
                document.getElementById(value.code).name = value.name
                document.getElementById(value.code).code = value.code
            }
        } else {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Không có bất kỳ thùng hàng nào trên phương tiện này.</div>
                </div>
            `);
        }

        canPlace = false
        $(".footer").empty()
        if (data.place !== undefined && data.canplace == true) {
            canPlace = true
            $(".footer").append(`
                <button class="button buttonLightGreen" onclick="PlaceCrate('${data.entity}', '${data.plate}')"><i class="fa-solid fa-people-carry-box"></i> Chất hàng</button>
            `)
        }

    }
});