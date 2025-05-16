var Basket = {};

function renderPartsShop() {
    // NAVIGATION
    $('#parts-app-content-navigation').empty();

    apps["parts-shop"].forEach(function(part) {
        var newDiv = $('<div/>', {
            'class': 'parts-app-nav',
            'data-nav': part.category.name
        });

        var img = $('<img/>', {
            'src': `img/${part.category.img}`,
        }).attr('draggable', 'false');

        var p = $('<p/>').text(part.category.name);

        newDiv.append(img).append(p);

        $('#parts-app-content-navigation').append(newDiv);
    });

    // CONTENT
    $('#parts-app-browser-content').find('.parts-app-content-category').remove();
    $('#parts-app-browser-content').find('.parts-app-content-active-order').remove();

    apps["parts-shop"].forEach(function(part, categoryIndex) {
        var classValue = categoryIndex === 0 ? 'parts-app-content-category parts-app-category-active' : 'parts-app-content-category';

        var categoryDiv = $('<div/>', {
            'id': 'parts-app-content-' + part.category.name,
            'class': classValue
        });

        var categoryName = $('<p/>', {
            'class': 'parts-app-content-name',
            'text': part.category.name
        });

        var itemsDiv = $('<div/>', {
            'class': 'parts-app-content-items'
        });

        part.items.forEach(function(item) {
            var itemDiv = $('<div/>', {
                'class': 'parts-app-content-item'
            });
    
            var imgBgDiv = $('<div/>', {
                'class': 'parts-app-content-img-bg'
            });
    
            var img = $('<img/>', {
                'src': `img/${item.img}`
            }).attr('draggable', 'false');
    
            var dataDiv = $('<div/>', {
                'class': 'parts-app-content-data'
            });
    
            var dataDescDiv = $('<div/>', {
                'class': 'parts-app-content-data-desc'
            });

            var usageElement = $('<p/>');
            var usageSpan = $('<span/>');

            switch (true) {
                case !!item.usageTime:
                    usageElement.text(translate("laptop_shop_usage_time"));
                    usageSpan.text(translate("laptop_shop_hours", item.usageTime));
                    break;
                case !!item.usage:
                    usageElement.text(translate("laptop_shop_usage"));
                    usageSpan.text(`${item.usage}`);
                    break;
                case !!item.capacity:
                    usageElement.text(translate("laptop_shop_capacity"));
                    usageSpan.text(translate("laptop_shop_liters", item.capacity));
                    break;
            }

            usageElement.append(usageSpan);
    
            var dataDownDiv = $('<div/>', {
                'class': 'parts-app-content-data-down'
            });
    
            var dataTextsDiv = $('<div/>', {
                'class': 'parts-app-content-data-texts'
            });
    
            var itemName = $('<p/>', {
                'class': 'parts-app-content-data-name',
                'text': item.label
            });
    
            var itemPrice = $('<p/>', {
                'class': 'parts-app-content-data-price',
                'text': '$ ' + item.price
            });
    
            var addToCartImg = $('<img/>', {
                'src': 'img/apps/cart.png',
                'class': 'parts-app-add-item-basket',
                'data-name': item.name,
                'data-label': item.label,
                'data-price': item.price,
                'data-img': item.img
            }).attr('draggable', 'false');

            dataDescDiv.append(usageElement);
            dataTextsDiv.append(itemName).append(itemPrice);
            dataDownDiv.append(dataTextsDiv).append(addToCartImg);
            dataDiv.append(dataDescDiv).append(dataDownDiv);
            imgBgDiv.append(img);
            itemDiv.append(imgBgDiv).append(dataDiv);
            itemsDiv.append(itemDiv);
        });

        categoryDiv.append(categoryName).append(itemsDiv);
        $('#parts-app-content-container').append(categoryDiv);
    });

    createActiveOrderElement();
    renderBasket();
}

function createActiveOrderElement() {
    if (!orderData) {
        return;
    }

    let itemsString = Object.entries(orderData.items)
        .map(([item, quantity]) => `x${quantity} ${item}`)
        .join(', ');

    var activeOrderData = $('<div>')
        .attr('id', 'active-order-data')
        .attr('title', itemsString)
        .html(translate("laptop_shop_active_order", itemsString));

    var activeOrderDiv = $('<div>').addClass('parts-app-content-active-order').append(activeOrderData);

    $('#parts-app-content-container').append(activeOrderDiv);
}

function renderBasket() {
    $('#parts-app-content-basket').remove();

    var basketDiv = $('<div/>', {
        'id': 'parts-app-content-basket'
    });

    var basketName = $('<p/>', {
        'id': 'parts-app-basket-name',
        'text': translate("laptop_shop_basket_title")
    });

    var basketItemsDiv = $('<div/>', {
        'id': 'parts-app-basket-items'
    });

    var basketTotalDiv = $('<div/>', {
        'class': 'parts-app-basket-total'
    });

    var totalPrice = $('<p/>', {
        'class': 'parts-app-basket-total-price',
        'html': translate("laptop_shop_basket_total", 0.0)
    });

    var totalPayDiv = $('<div/>', {
        'class': 'parts-app-basket-total-pay'
    });

    var orderImg = $('<img/>', {
        'src': 'img/order.png'
    }).attr('draggable', 'false');

    var orderText = $('<p/>', {
        'text': translate("laptop_shop_order")
    });

    var noBasketData = $('<p/>', {
        id: 'parts-app-basket-no-data',
        text: translate("laptop_shop_basket_no_items")
    });

    totalPayDiv.append(orderImg).append(orderText);
    basketTotalDiv.append(totalPrice).append(totalPayDiv);

    if (getItemCountInBasket(Basket) > 0) {
        var total = 0;

        Object.keys(Basket).forEach(function(key) {
            var item = Basket[key];
            var itemTotal = parseFloat(item.price) * item.amount;
            total += itemTotal;
    
            var itemDiv = $('<div/>', {
                'class': 'parts-app-basket-item'
            });
    
            var itemBgDiv = $('<div/>', {
                'class': 'parts-app-basket-item-bg'
            });
    
            var img = $('<img/>', {
                'src': `img/${item.img}`
            });
    
            var itemTextsDiv = $('<div/>', {
                'class': 'parts-app-basket-item-texts'
            });
    
            var itemName = $('<p/>', {
                'class': 'parts-app-basket-item-name',
                'text': item.label
            });
    
            var itemAmountDiv = $('<div/>', {
                'class': 'parts-app-basket-item-amount'
            });
    
            var increaseAmountImg = $('<img/>', {
                'class': 'parts-app-decrease-amount',
                'src': 'img/minus.png',
                'data-name': key
            });
    
            var amountData = $('<p/>', {
                'class': 'parts-app-basket-item-amount-data',
                'text': item.amount,
                'id': 'parts-app-basket-item-amount-data-' + key
            });
    
            var decreaseAmountImg = $('<img/>', {
                'class': 'parts-app-increase-amount',
                'src': 'img/plus.png',
                'data-name': key
            });
    
            var itemPrice = $('<p/>', {
                'class': 'parts-app-basket-item-price',
                'text': '$ ' + item.price
            });
    
            itemAmountDiv.append(increaseAmountImg).append(amountData).append(decreaseAmountImg);
            itemTextsDiv.append(itemName).append(itemAmountDiv);
            itemBgDiv.append(img);
            itemDiv.append(itemBgDiv).append(itemTextsDiv).append(itemPrice);

            basketItemsDiv.append(itemDiv);
        });
    
        basketDiv.append(basketName).append(basketItemsDiv).append(basketTotalDiv);

        setTimeout(() => {
            $(".parts-app-basket-total-price").html(translate("laptop_shop_basket_total", total.toFixed(2)));
        }, 10);
    } else {
        basketDiv.append(basketName).append(basketItemsDiv).append(noBasketData);
    }

    $('#parts-app-content-container').append(basketDiv);
}

$(document).on('click', '.order-cancel', function() {
    audioElement.play();

    orderData = null;

    $.post(`https://${GetParentResourceName()}/cancelOrder`);

    showAlert(translate("laptop_shop_notify_1"), 1500, "error");
});

var partShopActiveWindow;
$(document).on('click', '.parts-app-nav', function() {
    var dataApp = $(this).data("nav");

    if (partShopActiveWindow === dataApp) {
        return;
    }

    audioElement.play();

    partShopActiveWindow = dataApp;

    $(".parts-app-content-category").removeClass("parts-app-category-active");
    $(`#parts-app-content-${dataApp}`).addClass("parts-app-category-active");
});

$(document).on('click', ".parts-app-add-item-basket", function(){
    var itemName = $(this).data("name");
    var itemLabel = $(this).data("label");
    var itemPrice = $(this).data("price");
    var itemImg = $(this).data("img");


    if (Basket[itemName]) {
        showAlert(translate("laptop_shop_notify_2"), 1500, "error");
        return
    } else {
        Basket[itemName] = {
            label: itemLabel,
            price: itemPrice,
            img: itemImg,
            amount: 1
        };
    }

    showAlert(translate("laptop_shop_notify_3", itemLabel), 1500, "success");
    renderBasket();
});

function getItemCountInBasket(basket) {
    return Object.keys(basket).length;
}

$(document).on('click', '.parts-app-increase-amount', function() {
    var itemName = $(this).data('name');
    Basket[itemName].amount += 1;
    renderBasket();
});

$(document).on('click', '.parts-app-decrease-amount', function() {
    var itemName = $(this).data('name');
    if (Basket[itemName].amount === 1) {
        delete Basket[itemName];
    } else if (Basket[itemName].amount > 1) {
        Basket[itemName].amount -= 1;
    }
    renderBasket(); 
});

$(document).on('click', '.parts-app-basket-total-pay', function() {
    if (orderData) {
        showAlert(translate("laptop_shop_notify_4"), 1500, "error");
        return
    }

    let simplifiedBasket = {
        type: "PartsShop",
        items: {}
    };
    
    var itemTotal = 0;
    for (let key in Basket) {
        if (Basket.hasOwnProperty(key)) {
            simplifiedBasket.items[key] = Basket[key].amount;

            itemTotal += 1;
        }
    }

    if (itemTotal > itemsTypeMax) {
        showAlert(translate("laptop_shop_notify_5", itemsTypeMax), 1500, "error");
        return
    }

    audioElement.play();

    $.post(`https://${GetParentResourceName()}/basketOrder`, JSON.stringify(simplifiedBasket));

    showAlert(translate("laptop_shop_notify_6"), 1500, "success");

    Basket = {};
    
    renderBasket(); 
});