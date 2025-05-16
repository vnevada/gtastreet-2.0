var BasketDarkWeb = {};

function renderDarkWeb() {
    var $itemsContainer = $("#darkweb-post-buttons-container");
    var $postText = $("#darkweb-post-text");

    $itemsContainer.empty();
    $postText.empty();

    var sortedItems = Object.entries(apps["darkweb"]).sort((a, b) => a[1].rep - b[1].rep);

    sortedItems.forEach(function([key, item]) {
        var item = apps["darkweb"][key];
        var containerDiv = $('<div/>', {
            'class': 'darkweb-post-button-container',
        });

        var titleP = $('<p/>', {
            'class': 'darkweb-post-button-title',
            'text': item.label
        });

        var itemButtonDiv = $('<div/>', {
            'class': 'darkweb-post-button',
            'data-rep': item.rep,
            'data-name': key, // Używamy klucza jako nazwy
            'data-label': item.label,
            'data-price': item.price
        });

        var buttonImg = $('<img/>', {
            'class': 'darkweb-post-button-img',
            'src': `img/apps/cart.png`
        }).attr('draggable', 'false');

        var buttonP = $('<p/>', {
            'class': 'darkweb-post-button-text',
            'text': translate("laptop_darkweb_button_add")
        });

        itemButtonDiv.append(buttonImg).append(buttonP);

        containerDiv.append(titleP).append(itemButtonDiv);

        $itemsContainer.append(containerDiv);
    });

    $postText.append(generateDarkWebPostText());
}

function generateDarkWebPostText() {
    var basePostText = translate("laptop_darkweb_base_post")
    
    var itemsListText = "";

    var sortedItems = Object.entries(apps["darkweb"]).sort((a, b) => a[1].rep - b[1].rep);

    sortedItems.map(function([key, item], index) {
        itemsListText += (index + 1) + ". <span>" + item.label + "</span> - " + item.description + translate("laptop_darkweb_post_req", item.rep);
    });

    var postEndText = translate("laptop_darkweb_post_end");

    var fullPostText = basePostText + itemsListText + postEndText;

    return fullPostText;
}

function setRepDarkWeb() {
    $("#darkweb-nav-user-rep").text(translate("user_rep", darkwebRep));
}

$(document).on('click', ".darkweb-post-button", function(){
    var itemRep = $(this).data("rep");
    var itemName = $(this).data("name");
    var itemLabel = $(this).data("label");
    var itemPrice = $(this).data("price");

    if (darkwebRep < itemRep) {
        showAlert(translate("laptop_darkweb_notify_1"), 1500, "error");
        return
    }

    if (BasketDarkWeb[itemName]) {
        showAlert(translate("laptop_darkweb_notify_2"), 1500, "error");
        return
    } 

    BasketDarkWeb[itemName] = {
        label: itemLabel,
        amount: 1,
        price: itemPrice
    };

    renderDarkWebBasket();
    showAlert(translate("laptop_darkweb_notify_3", itemLabel), 1500, "success");
});

function renderDarkWebBasket() {
    var $basketContainer = $("#darkweb-basket-container");

    $basketContainer.empty();

    if (getItemCountInBasket(BasketDarkWeb) > 0) {
        $basketContainer.append(`<p id="darkweb-basket-title">${translate("laptop_darkweb_basket_title")}</p>`);

        var $itemsContainer = $('<div id="darkweb-basket-items"></div>');
    
        var totalPrice = 0;
        $.each(BasketDarkWeb, function(itemName, details) {
            itemTotal = parseFloat(details.price) * details.amount;
            totalPrice += itemTotal;

            var $item = $('<div class="darkweb-basket-item"></div>');
            $item.append('<p class="darkweb-basket-item-name">' + details.label + ' $' + itemTotal +'</p>');
            $item.append('<input readonly type="number" class="darkweb-basket-item-input" value="' + details.amount + '">');
            $item.append('<div data-name="' + itemName + '" class="darkweb-basket-item-edit darkweb-basket-item-decrease"><img class="darkweb-basket-item-amount-edit-img" src="img/minus.png"></div>');
            $item.append('<div data-name="' + itemName + '" class="darkweb-basket-item-edit darkweb-basket-item-increase"><img class="darkweb-basket-item-amount-edit-img" src="img/plus.png"></div>');
            
            $itemsContainer.append($item);
        });
    
        $basketContainer.append($itemsContainer);
    
        $basketContainer.append('<div id="darkweb-basket-order-button"><img id="darkweb-basket-order-button-img" src="img/order.png"><p id="darkweb-basket-order-button-text"> $' + totalPrice + ' </p></div>');
    }
}

$(document).on('click', '.darkweb-basket-item-increase', function() {
    var itemName = $(this).data('name');
    BasketDarkWeb[itemName].amount += 1;
    renderDarkWebBasket();
});

$(document).on('click', '.darkweb-basket-item-decrease', function() {
    var itemName = $(this).data('name');
    if (BasketDarkWeb[itemName].amount === 1) {
        delete BasketDarkWeb[itemName];
    } else if (BasketDarkWeb[itemName].amount > 1) {
        BasketDarkWeb[itemName].amount -= 1;
    }
    renderDarkWebBasket(); 
});

$(document).on('click', '#darkweb-basket-order-button', function() {
    if (orderData) {
        showAlert(translate("laptop_darkweb_notify_4"), 1500, "error");
        return
    }

    let simplifiedBasket = {
        type: "DarkWeb",
        items: {}
    };
    
    for (let key in BasketDarkWeb) {
        if (BasketDarkWeb.hasOwnProperty(key)) {
            simplifiedBasket.items[key] = BasketDarkWeb[key].amount;
        }
    }

    audioElement.play();

    $.post(`https://${GetParentResourceName()}/basketOrder`, JSON.stringify(simplifiedBasket));

    showAlert(translate("laptop_darkweb_notify_5"), 1500, "success");

    BasketDarkWeb = {};
    renderDarkWebBasket(); 
});