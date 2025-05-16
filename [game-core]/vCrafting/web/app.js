window.addEventListener('message', function (event) {
    var item = event.data;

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
    $.post('https://vCrafting/exit-from-menu');
    $(".container").fadeOut(100);
}

function SelectMenu(type) {
    $.post(`https://vCrafting/select-menu`, JSON.stringify({type: type}));
}

function CraftItem(type, item) {
    $.post(`https://vCrafting/craft-item`, JSON.stringify({type: type, item: item}));
}

function SelectListMenu(type) {
    let item = {
        silver:   `class="inactive" onclick="SelectMenu('Silver')"`,
        gold:     `class="inactive" onclick="SelectMenu('Gold')"`,
        sapphire: `class="inactive" onclick="SelectMenu('Sapphire')"`,
        emerald:  `class="inactive" onclick="SelectMenu('Emerald')"`,
        diamond:  `class="inactive" onclick="SelectMenu('Diamond')"`,
        ruby:     `class="inactive" onclick="SelectMenu('Ruby')"`,
    }

    if (type == 'Silver')   { item.silver   = `class="active"` }
    if (type == 'Gold')     { item.gold     = `class="active"` }
    if (type == 'Sapphire') { item.sapphire = `class="active"` }
    if (type == 'Emerald')  { item.emerald  = `class="active"` }
    if (type == 'Diamond')  { item.diamond  = `class="active"` }
    if (type == 'Ruby')     { item.ruby     = `class="active"` }

    //  <i class="icon fa-solid fa-store"></i>
    $(".content").empty()
    $(".content").append(`
        <div class="listmenu">
            <a ${item.silver}>Bạc</a>
            <a ${item.gold}>Vàng</a>
            <a ${item.sapphire}>Sapphire</a>
            <a ${item.emerald}>Lục bảo</a>
            <a ${item.diamond}>Kim Cương</a>
            <a ${item.ruby}>Ruby</a>
        </div>
    `)
}

function SelectRequest(type, item) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== item) {
            document.getElementById(elements[i].id).style.color = "rgba(87, 87, 87, 0.651)"
            document.getElementById(elements[i].id).style.border = '1px solid rgba(87, 87, 87, 0.651)'
            document.getElementById(elements[i].id).style.backgroundColor = '#ffffff00'
        }
    }

    document.getElementById(item).style.color = "#b3b3b3"
    document.getElementById(item).style.border = '1px solid #424242'
    document.getElementById(item).style.backgroundColor = '#424242'

    $('.footer').empty()
    $('.footer').append(`
        <div class="footer">
            <button class="primary" onclick="CraftItem('${type}', '${item}')">Tiến hành chế tạo</button>
        </div>
    `)
}

function RemoveItem(id, item, type) {
    var elements = document.getElementsByClassName("request-item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== id) {
            document.getElementById(elements[i].id).style.color = "rgba(87, 87, 87, 0.651)"
            document.getElementById(elements[i].id).style.border = '1px solid rgba(87, 87, 87, 0.651)'
            document.getElementById(elements[i].id).style.backgroundColor = '#ffffff00'
        }
    }

    document.getElementById(id).style.color = "#b3b3b3"
    document.getElementById(id).style.border = '1px solid #424242'
    document.getElementById(id).style.backgroundColor = '#424242'

    $('.footer').empty()
    $('.footer').append(`
        <div class="footer">
            <button class="reddary" onclick="RemoveFromCart('${item}', '${type}')">Xóa bỏ</button>
            <button class="primary" onclick="PayFromCart()">Thanh toán</button>
        </div>
    `)
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        SelectListMenu(data.type)

        $(".content").append(`
            <div class="list-request"></div>
        
            <div class="footer">
                <button class="secondary">Kỹ năng chế tạo: ${data.skill}</button>
            </div>
        `)
        for( var key in data.item ) {
            const value = data.item[key]
            $(".list-request").append(`
                <div class="request-item" id="${value.item}" onclick="SelectRequest('${data.type}', '${value.item}')">
                    <a><i class="icon fa-solid fa-tags"></i>${value.label}</a>
                    <a><i class="icon fa-solid fa-hand-holding"></i>${value.required}</a>
                    <img class="preview" src="nui://ox_inventory/web/images/${value.item}.png">
                </div>
            `);
        }
    }
});