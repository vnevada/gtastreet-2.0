let itemSelected = ''

let messData = {
    edit: '',
    type: ''
}

window.addEventListener("input", function() {
    if (itemSelected !== '') {

        if (document.getElementById("inputAmount").value !== '') {
            let value = document.getElementById("inputAmount").value
            $("#buttonBuy").empty()
            $("#buttonBuy").append(`
                <button class="button buttonGreen" onclick="BuyItem('${itemSelected}', '${value}')">Mua</button>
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
        document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(nui://ox_inventory/web/images/' + document.getElementById(elements[i].id).item + '.png)';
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
            document.getElementById(elements[i].id).style.backgroundImage = 'linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(nui://ox_inventory/web/images/' + document.getElementById(elements[i].id).item + '.png)';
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
    document.getElementById(item).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.253), rgba(33, 163, 238, 0.534)), url(nui://ox_inventory/web/images/' + item + '.png)'
    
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
    $.post('https://buyPoint/BuyItem', JSON.stringify({item: item, amount: amount}));
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display == true & data.edit == 'buyPoint') {
        messData.type = data.type
        messData.edit = data.edit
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
                <div class="item" id='${data.itemName}' onclick="SelectBizItem('${data.itemName}')" style="background-repeat: no-repeat; background-position: right; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(nui://ox_inventory/web/images/${data.itemName}.png);">
                    <p class="item-name">${data.itemLabel}</p>
                    <p class="item-price">${data.itemPrice}</p>
                    <p class="item-stock">Stock: ${data.itemStock}</p>
                </div>
            `);
            document.getElementById(data.itemName).item = data.itemName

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