let itemSelected = ''

let variable = {
    id: -1,
    type: null,
}

window.addEventListener("input", function() {
    if (itemSelected !== '') {

        if (document.getElementById("inputAmount").value !== '') {
            let value = document.getElementById("inputAmount").value
            $("#buttonBuy").empty()

            buttonString = 'Mua'
            if (variable.type == 'sell') { buttonString = 'Bán' }
            

            $("#buttonBuy").append(`
                <button class="button buttonGreen" onclick="BuyItem('${itemSelected}', ${value})">${buttonString}</button>
            `)
        } else {
            $(".footer").empty()
            $(".footer").append(`
                <div id="buttonBuy" style="display: inline"></div>
                <input class="InputAmount=" style="border: 1px solid #13131359; border-radius: 3px;" type="number" id="inputAmount" placeholder="Nhập số lượng" required minlength="5" maxlength="32" size="15" />
                <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
            `)
            document.getElementById("inputAmount").value = ''
        }
    }
})

function ClickAddItem() {
    var elements = document.getElementsByClassName("item");
    for(var i = 0; i < elements.length; i++) {
        document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(images/items/' + document.getElementById(elements[i].id).item + '.png)';
        document.getElementById(elements[i].id).style.backgroundRepeat = "no-repeat";
        document.getElementById(elements[i].id).style.backgroundPosition = "right";

        document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
        document.getElementById(elements[i].id).style.opacity = "0.5"
    }
    itemSelected = ''
}

function SelectBizItem(item) {
    var elements = document.getElementsByClassName("item");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== item) {
            document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(images/items/' + document.getElementById(elements[i].id).item + '.png)';
            document.getElementById(elements[i].id).style.backgroundRepeat = "no-repeat";
            document.getElementById(elements[i].id).style.backgroundPosition = "right";

            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
        }
    }

    document.getElementById(item).style.opacity = "1.0"
    document.getElementById(item).style.filter = 'none'
    document.getElementById(item).style.backgroundRepeat = "no-repeat";
    document.getElementById(item).style.backgroundPosition = "right";
    document.getElementById(item).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.253), rgba(33, 163, 238, 0.534)), url(images/items/' + item + '.png)'
    
    itemSelected = item

    $(".footer").empty()
    $(".footer").append(`
        <div id="buttonBuy" style="display: inline"></div>
        <input class="InputAmount=" style="border: 1px solid #13131359; border-radius: 3px;" type="number" id="inputAmount" placeholder="Nhập số lượng" required minlength="5" maxlength="32" size="15" />
        <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
    `)
    document.getElementById('inputAmount').value = ''
}

function BuyItem(item, amount) {
    if (variable.type == 'sell') {
        $.post('https://vPawnshop/SellItem', JSON.stringify({item: item, amount: amount, type: variable.type, id: variable.id}));
    } else {
        $.post('https://vPawnshop/BuyItem', JSON.stringify({item: item, amount: amount, type: variable.type, id: variable.id}));
    }
}

function SelectMenu(type, id) {
    $.post('https://vPawnshop/SelectMenu', JSON.stringify({type: type, id: id}));
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display == true & data.type == 'sell') {
        variable.type = data.type
        variable.id = data.id

        $(".listmenu").empty()
        $(".listmenu").append(`
            <a class="active">Thu mua</a>
            <a class="unactive" onclick="SelectMenu('buy', ${data.id})">Bán</a>
        `)

        if (data.reset == true) {
            itemSelected = ''
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="content">
                </div>
            `);
        }

        if (data.results == true) {
            $(".content").append(`
                <div class="item" id='${data.item}' onclick="SelectBizItem('${data.item}')" style="background-repeat: no-repeat; background-position: right; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(images/items/${data.item}.png);">
                    <p class="item-name">${data.itemName}</p>
                    <p class="item-price">${data.itemPrice}</p>
                    <p class="item-stock">Stock: ${data.itemStock}</p>
                </div>
            `);
            document.getElementById(data.item).item = data.item

        } else {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Chưa có vật phẩm</div>
                </div>
            `);
        }
        $(".footer").empty()
        $(".footer").append(`
            <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
        `)
    } 
    if (data.display == true & data.type == 'buy') {
        variable.type = data.type
        variable.id = data.id

        $(".listmenu").empty()
        $(".listmenu").append(`
            <a class="unactive" onclick="SelectMenu('sell', ${data.id})">Thu mua</a>
            <a class="active">Bán</a>

        `)

        if (data.reset == true) {
            itemSelected = ''
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="content">
                </div>
            `);
        }

        if (data.results == true) {
            $(".content").append(`
                <div class="item" id='${data.item}' onclick="SelectBizItem('${data.item}')" style="background-repeat: no-repeat; background-position: right; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(images/items/${data.item}.png);">
                    <p class="item-name">${data.itemName}</p>
                    <p class="item-price">${data.itemPrice}</p>
                    <p class="item-stock">Stock: ${data.itemStock}</p>
                </div>
            `);
            document.getElementById(data.item).item = data.item

        } else {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Chưa có vật phẩm</div>
                </div>
            `);
        }
        $(".footer").empty()
        $(".footer").append(`
            <button class="button buttonClosed" onclick="CloseMenu()">Thoát</button>
        `)
    } 
});