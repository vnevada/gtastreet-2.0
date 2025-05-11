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
    $.post('https://vBlackMarket/exit-from-menu');
    $(".container").fadeOut(100);
}

function SelectMenu(type) {
    $.post(`https://vBlackMarket/select-menu`, JSON.stringify({type: type}));
}

function AddToCart(type, item, required) {
    $.post(`https://vBlackMarket/add-to-cart`, JSON.stringify({type: type, item: item, required: required}));
}

function RemoveFromCart(item, type) {
    $.post(`https://vBlackMarket/remove-from-cart`, JSON.stringify({item: item, type: type}));
}

function PayFromCart() {
    $.post(`https://vBlackMarket/pay-from-cart`);
}

function SelectListMenu(type) {
    let item = {
        purchase:     `class="inactive" onclick="SelectMenu('purchase')"`,
        trade:     `class="inactive" onclick="SelectMenu('trade')"`,
        cart:           `class="inactive" onclick="SelectMenu('cart')"`,
    }

    if (type == 'purchase') { item.purchase = `class="active"`}
    if (type == 'trade') { item.trade = `class="active"`}
    if (type == 'cart')       { item.cart = `class="active"`}

    $(".content").empty()
    $(".content").append(`
        <div class="listmenu">
            <a ${item.purchase}>      <i class="icon fa-solid fa-store"></i>Mua hàng</a>
            <a ${item.trade}>      <i class="icon fa-solid fa-hand-holding-hand"></i>Giao dịch</a>
            <a ${item.cart}>            <i class="icon fa-solid fa-cart-plus"></i>Giỏ hàng</a>
        </div>
    `)
}

function SelectRequest(type, item, required) {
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
            <button class="primary" onclick="AddToCart('${type}', '${item}', '${required}')">Thêm vào giỏ</button>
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

        if (data.type == 'purchase') {
            $(".content").append(`
                <div class="list-request"></div>
            
                <div class="footer">
                    <button class="secondary">Hãy lựa chọn vật phẩm</button>
                </div>
            `)
            for( var key in data.item ) {
                const value = data.item[key]
                if (value.stock > 0 && value.required.count > 0) {
                    $(".list-request").append(`
                        <div class="request-item" id="${value.item}" onclick="SelectRequest('buy', '${value.item}', '${value.required}')">
                            <a><i class="icon fa-solid fa-tags"></i>${value.label}</a>
                            <a><i class="icon fa-solid fa-hand-holding-dollar"></i>x${Intl.NumberFormat().format(value.required.count)} ${value.required.item}</a>
                            <a><i class="icon fa-solid fa-hashtag"></i>Stock: ${Intl.NumberFormat().format(value.stock)}</a>
                            <img class="preview" src="img/${value.item}.png">
                        </div>
                    `);
                }
            }
        }  else if (data.type == 'trade') {
            $(".content").append(`
                <div class="list-request"></div>
            
                <div class="footer">
                    <button class="secondary">Hãy lựa chọn vật phẩm</button>
                </div>
            `)
            for( var key in data.item ) {
                const value = data.item[key]
                if (value.stock > 0 && value.required.count > 0) {
                    $(".list-request").append(`
                        <div class="request-item" id="${value.item}" onclick="SelectRequest('trade', '${value.item}', '${value.required}')">
                            <a><i class="icon fa-solid fa-tags"></i>${value.label}</a>
                            <a><i class="icon fa-solid fa-asterisk"></i>x${Intl.NumberFormat().format(value.required.count)} ${value.required.item}</a>
                            <a><i class="icon fa-solid fa-hashtag"></i>Stock: ${Intl.NumberFormat().format(value.stock)}</a>
                            <img class="preview" src="img/${value.item}.png">
                        </div>
                    `);
                }
            }
        } else if (data.type == 'cart') {
            let pay_button = '<button class="secondary">'
            if (Object.keys(data.item).length > 0) {
                pay_button = '<button class="primary" onclick="PayFromCart()">'
            }
            $(".content").append(`
                <div class="list-request"></div>
            
                <div class="footer">
                    ${pay_button}Thanh toán</button>
                </div>
            `)

            for( var key in data.item ) {
                const value = data.item[key]
                $(".list-request").append(`
                    <div class="request-item" id="${value.item}_${value.type}" onclick="RemoveItem('${value.item}_${value.type}', '${value.item}', '${value.type}')">
                        <a><i class="icon fa-solid fa-tags"></i>${value.label}</a>
                            <a><i class="icon fa-solid fa-asterisk"></i>x${Intl.NumberFormat().format(value.required.count*value.count)} ${value.required.item}</a>
                        <a><i class="icon fa-solid fa-hashtag"></i>Số lượng: ${value.count}</a>
                        <img class="preview" src="img/${value.item}.png">
                    </div>
                `);
            }
        }
    }
});