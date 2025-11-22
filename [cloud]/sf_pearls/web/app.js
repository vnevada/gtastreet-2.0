var uiLang = [];
var audioPlayer = null;

function updateTimer(timer, color) {
    if ($(".delivery-container").is(":visible")) {
        $('#timer').css({'color': color});
        $('#timer').text(timer);
    }        
}

function buildOrders(orders, timer, position) {
    if (!$(".delivery-container").is(":visible")) {
        if (position === 'right-center') {
            $('.delivery-container').css({
                'left': '98%',
                'transform': 'translate(-98%, -45%)'
            });
        } else if (position === 'left-center') {
            $('.delivery-container').css({
                'left': '2%',
                'transform': 'translate(-2%, -45%)'
            });
        }

        Object.entries(orders).forEach(([key, value]) => {
            $('.order-list').append(`<div class="order">
                <img class="order-image" src="../images/upscale/${value.item}.webp" alt="">
                <div class="order-label">${value.label}</div>
                <div class="order-quantity">${value.amount}</div>
            </div>`);
        });
        $('#timer').text(timer);
        $('.delivery-container').fadeIn(400)
    }    
}

/* SHOP SYSTEM */

function openShop(title, items, typePayment, money, isReload) {
    $('.payment-methods').empty();
    $('.shop-container-bottom-items-list').empty();
    $('.shop-container-bottom-items-list').scrollTop(0);
    $('.basket-list').empty();       
    $('.shop-container-society').fadeOut(0);
    $('.amount-basket-amount').text('X0');
    $('.total-price-amount').text('0$');

    $('.shop-container-title').text(title);
    $('#shop-cash').text(money.cash);
    $('#shop-bank').text(money.bank);

    if (typePayment.cash) {
        $('.payment-methods').append(`<div class="payment-methods-buttons" onclick="payBusinessBasket('cash')">${uiLang.pay_via_cash}</div>`)
    }

    if (typePayment.bank) {
        $('.payment-methods').append(`<div class="payment-methods-buttons" onclick="payBusinessBasket('bank')">${uiLang.pay_via_bank}</div>`)
    }

    if (typePayment.society) {
        $('#shop-society').text(money.society);
        $('.shop-container-society').fadeIn(0)
        $('.payment-methods').append(`<div class="payment-methods-buttons" onclick="payBusinessBasket('society')">${uiLang.pay_via_society}</div>`)
    }

    Object.entries(items).forEach(([key, v]) => {
        if (v.quantity > 0) {
            $('.shop-container-bottom-items-list').append(`
                <div id="item-shop-acceptable" class="shop-container-bottom-item">
                    <div class="item-quantity-price">                   
                        <div class="shop-container-item-price">
                            <div class="shop-container-item-price-money">${v.price}</div>
                            <span class="shop-container-item-price-dollar">$</span>
                        </div>
                        <div class="shop-container-item-quantity">X${v.quantity}</div>
                    </div>                     
                    <img class="shop-container-item-logo" src="../images/upscale/${v.item}.webp" alt="">
                    <div class="shop-container-bottom-item-bottom">
                        <div class="shop-container-bottom-item-bottom-label">${v.label}</div>
                        <div class="shop-container-bottom-item-line"></div>
                        <div class="add-item-to-holder">
                            <input class="add-item-to-basket-value" type="number" min="0" max="500" placeholder="${uiLang.quantity__}">
                            <i id="add-item-to-basket" class="fa-solid fa-cart-plus shop-container-bottom-item-bottom-addtobasket-icon" data-item="${v.item}" data-price="${v.price}"></i>
                        </div>
                    </div>
                </div>
            `);
        } else {
            $('.shop-container-bottom-items-list').append(`
                <div id="item-shop-not-acceptable" class="shop-container-bottom-item" style="background: rgba(223, 98, 98, 0.5);">
                    <div class="item-quantity-price">                   
                        <div class="shop-container-item-price">
                            <div class="shop-container-item-price-money">${v.price}</div>
                            <span class="shop-container-item-price-dollar">$</span>
                        </div>
                    </div>                     
                    <img class="shop-container-item-logo" src="../images/upscale/${v.item}.webp" alt="">
                    <div class="shop-container-bottom-item-bottom" 
                        style="border-bottom: 0.16vw solid rgba(165, 25, 25, 0.8);">
                        <div class="shop-container-bottom-item-bottom-label">${v.label}</div>
                        <div class="shop-container-bottom-item-line-block">${uiLang.out_of_stock}</div>
                    </div>
                </div>
            `);
        }          
    });

    $('.add-item-to-basket-value').on('input', function() {
        var $this = $(this);
        var value = $this.val();
        value = value.replace(/[^\d]/g, '');
        if (value.startsWith('0')) {
            value = value.slice(1);
        }
        if (parseInt(value, 10) > 500) {
            value = value.slice(0, -1);
        }
        $this.val(value);
    });

    $(".shop-container-bottom-item-bottom-addtobasket-icon").click(function () {
        const parent = $(this).closest('.shop-container-bottom-item');
        const input = parent.find('.add-item-to-basket-value');
        let quantity = input.val();

        if (!quantity || quantity <= 0) {
            quantity = 1;
            //input.val(1);
        }

        const item = $(this).data('item');
        const price = $(this).data('price');

        addToBasket(item, price, quantity);
    });

    /* $(document).on('click', '#add-item-to-basket', function() {
        const parent = $(this).closest('.shop-container-bottom-item');
        const input = parent.find('.add-item-to-basket-value');
        let quantity = input.val();

        if (!quantity || quantity <= 0) {
            quantity = 1;
            //input.val(1);
        }

        const item = $(this).data('item');
        const price = $(this).data('price');

        addToBasket(item, price, quantity);
    }); */

    $.post('https://sf_pearls/getBusinessShopBasket', JSON.stringify({}), function(data) {
        if (data) {
            reloadBasket(data, 'true')
        }       
    });

    if (!isReload) {
        setTimeout(function() {$('.shop-container-bottom-items-list').scrollTop(0);}, 10);
        $('.shop-container').hide().fadeIn(300);
    }    
}

function payBusinessBasket(paymentType) {
    $('.shop-container-loading').css('display', 'flex').hide().fadeIn(100);
    $.post('https://sf_pearls/payBusinessBasket', JSON.stringify({
        typePayment: paymentType
    }), function(data) {   
        if (data.buyed) {
            closeShop()
        } else {
            reloadBasket(data.basket, 'true')
        }
        $('.shop-container-loading').fadeOut(100);
    });
}

function reloadBasket(data, goBottomList) {
    var basketList = $('.basket-list');

    $('.basket-list').empty();

    if (data) {
        var totalProduct = 0;
        var totalPrice = 0;
        Object.entries(data).forEach(([key, v]) => { 
            totalProduct += 1;
            totalPrice += v.price;
            basketList.append(`
                <div class="basket-item">
                    <div class="basket-item-quantity">X${v.quantity}</div>
                        <img class="basket-item-image" src="../images/upscale/${v.item}.webp" alt="">
                        <div class="basket-item-info">
                            <div class="basket-item-info-label">${v.label}</div>
                        <div class="basket-item-quantity-price">                   
                            <div class="basket-item-price">
                                <div class="basket-item-price-money">${v.price}</div>
                                <span class="basket-item-price-dollar">$</span>
                            </div>
                        </div> 
                    </div>
                    <div class="basket-item-buttons">
                        <i class="fa-solid fa-minus basket-item-button-minus" onclick="removeFromBasket('${v.item}', ${v.itemPrice})"></i>
                        <i class="fa-solid fa-plus basket-item-button-plus" onclick="addToBasket('${v.item}', ${v.itemPrice})"></i>
                        <i class="fa-solid fa-trash-can basket-item-button-delete" onclick="deleteFromBasket('${v.item}')"></i>
                    </div>
                </div>           
            `);                
        });

        $('.amount-basket-amount').text('X'+totalProduct);
        $('.total-price-amount').text(totalPrice+'$');
    }
    
    if (goBottomList) {
        basketList.stop().animate({ scrollTop: basketList.prop("scrollHeight") }, 300); 
    }       
}

function addToBasket(item, price, quantity) { 
    $.post('https://sf_pearls/addToBusinessShopBasket', JSON.stringify({
        item: item, price: price, quantity: quantity
    }), function(data) {
        reloadBasket(data.basket, data.goBottomList) 
    });  
}

function removeFromBasket(item, price) {
    $.post('https://sf_pearls/removeFromBusinessShopBasket', JSON.stringify({
        item: item, price: price
    }), function(data) {
        reloadBasket(data.basket, data.goBottomList) 
    });  
}

function deleteFromBasket(item) {
    $.post('https://sf_pearls/deleteFromBusinessShopBasket', JSON.stringify({item: item}), function(data) {
        reloadBasket(data.basket, data.goBottomList) 
    });  
}

function closeShop() {
    var element = $('.shop-container');
    if (element.is(":visible")) {      
        $.post('https://sf_pearls/closeShop', JSON.stringify({}));
        element.fadeOut(300)            
    } 
}

function closeShopSelect() {
    if ($(".container-openshop-editshop").is(":visible")) {
        $('.container-openshop-editshop').fadeOut(300, function() {
            $.post('https://sf_pearls/closeShopSelect', JSON.stringify({}));
        })
    } 
}

function initializeDropdowns() {
    // Mini Drop Menu
    $('.dropdown-button').off('click').on('click', function (event) {
        const dropdownContainer = $(this).closest('.dropdown-container');
        const dropdownList = dropdownContainer.find('.dropdown-list');
        const dropdownArrow = dropdownContainer.find('.dropdown-arrow');
    
        $('.dropdown-list').not(dropdownList).removeClass('dropdown-active');
        $('.dropdown-arrow').not(dropdownArrow).css('transform', 'rotate(0deg)');
    
        dropdownList.toggleClass('dropdown-active');
        if (dropdownList.hasClass('dropdown-active')) {
            dropdownArrow.css('transform', 'rotate(180deg)');
        } else {
            dropdownArrow.css('transform', 'rotate(0deg)');
        }
    });
    
    $('.dropdown-list div').off('click').on('click', function () {
        const selectedItem = $(this).text();
        const dropdownContainer = $(this).closest('.dropdown-container');
        const dropdownButton = dropdownContainer.find('.dropdown-button');
        const dropdownList = dropdownContainer.find('.dropdown-list');
        const dropdownArrow = dropdownContainer.find('.dropdown-arrow');
        
        dropdownButton.find('.dropdown-select-text').text(selectedItem);
    
        dropdownList.removeClass('dropdown-active');
        dropdownArrow.css('transform', 'rotate(0deg)');
    });

    $(document).on('click', function (event) {
        if (!$(event.target).closest('.dropdown-container').length) {
            $('.dropdown-list').removeClass('dropdown-active');
            $('.dropdown-arrow').css('transform', 'rotate(0deg)');
        }
    });
}

$(document).ready(function () {
    $(".shop-container-exit").click(function () {
        if (!$(".shop-container-loading").is(":visible")) {
            closeShop() 
        } 
    });

    $("#open-shop").click(function () {
        $('.container-openshop-editshop').fadeOut(300, function() {
            $.post('https://sf_pearls/openCustomerShop', JSON.stringify({}));
        })
    });

    $("#open-management").click(function () {
        $('.container-openshop-editshop').fadeOut(300, function() {
            $.post('https://sf_pearls/openManagementCustomerShop', JSON.stringify({}));
        })
    });

    $("#close-select-menu").click(function () {
        closeShopSelect()
    });

    window.addEventListener("keydown", (event) => {
        const key = event.key;
        if (key === "Escape") {
            if (!$(".shop-container-loading").is(":visible")) {
                closeShop() 
            } 
            closeShopSelect()    
        }
    });
    
    window.addEventListener("message", (evt) => {
        const { data } = evt;
    
        if (!data) return false;
    
        if (data.type === "show") {
            buildOrders(data.orders, data.timer, data.position)
        } else if (data.type === "hide") {
            if ($(".delivery-container").is(":visible")) {
                $('.delivery-container').fadeOut(350, function() {
                    $('.order-list').empty();
                    $('#timer').text('00:00');
                });
            }  
        } else if (data.type === "updateTimer") {
            updateTimer(data.timer, data.timerColor)

        } else if (data.type === "SHOP_OPENSHOP") {
            openShop(data.title, data.items, data.typePayment, data.money)   
        } else if (data.type === "SHOP_SELECTSHOPMENU") {
            $('.container-openshop-editshop').css('display', 'flex').hide().fadeIn(300);
        } else if (data.type === "SHOP_RELOADSHOP") {
            openShop(data.title, data.items, data.typePayment, data.money, true)
        } else if (data.type === "SHOP_CLOSESHOP") {
            closeShop();
        } else if (data.type === "PLAYSOUND") {
            if (audioPlayer != null) {
                audioPlayer.pause();
            }

            audioPlayer = new Howl({src: ["./sounds/" + data.audio + ".wav"]});
            audioPlayer.volume(data.volume);
            audioPlayer.play();
        }
    });

    // load lang
    $.post('https://sf_pearls/getNUILang', JSON.stringify({}), function(lang) {
        uiLang.pay_via_cash = lang.pay_via_cash
        uiLang.pay_via_bank = lang.pay_via_bank
        uiLang.pay_via_society = lang.pay_via_society
        uiLang.out_of_stock = lang.out_of_stock
        uiLang.quantity__ = lang.quantity__

        $('.title-basket').text(lang.shopping_cart);
        $('.amount-basket-title').text(lang.total_product);
        $('.total-price-text').text(lang.total_price);
        $('.shop-container-buttons-escape').text(lang.exit);
        $('.shop-container-buttons-exit').text(lang.escape);
        $('.order-title').text(lang.order_list);
        $('#open-shop-label-icon').text(lang.open_shop);
        $('#manage-shop-label-icon').text(lang.manage_shop);
    }); 

    initializeDropdowns()
});