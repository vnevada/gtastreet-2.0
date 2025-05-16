function renderKeysApp() {
    $('#keys-app-content-items').empty();

    apps["keys"].sort(function(a, b) {
        return (b.owner === true) - (a.owner === true);
    });

    apps["keys"].forEach(function(item) {
        var $item = $('<div/>', {
            id: 'keys-app-item'
        });

        var $img = $('<img/>', {
            src: 'img/person.png'
        });

        $img.attr('draggable', false);

        var $itemBg = $('<div/>', {
            id: 'keys-app-item-bg'
        }).append($img);

        var $itemTexts = $('<div/>', {
            id: 'keys-app-item-texts'
        }).append($('<p/>', {
            id: 'keys-app-item-name',
            text: item.Name
        })).append($('<p/>', {
            id: 'keys-app-item-id',
            text: item.CID
        }));

        $item.append($itemBg, $itemTexts);
        
        if (!item.owner) {
            var $itemButtonDelete = $('<div/>', {
                class: 'keys-app-item-button-delete',
                'data-id': item.CID,
                'data-name': item.Name
            }).append($('<img/>', { draggable: false, src: 'img/apps/key.png' }))
              .append($('<p/>', { id: 'keys-app-item-button-delete-text', text: translate("laptop_keys_delete_key") }));

            $item.append($itemButtonDelete);
        }

        $('#keys-app-content-items').append($item);
    });
}

$(document).on('click', ".keys-app-item-button-delete", function(){
    var playerCID = $(this).data("id");
    var playerName = $(this).data("name");
    var playerData = {CID: playerCID, Name: playerName}

    audioElement.play();

    $.post(`https://${GetParentResourceName()}/removeKey`, JSON.stringify(playerData), function(data) {
        if (data.status) {
            showAlert(data.message, 1500, "success");
        } else {
            showAlert(data.message, 1500, "error");
        }
    });
});

$(document).on('click', "#keys-app-button-add-keys", function(){
    if (apps["keys"].length >= keysLimit) {
        showAlert(translate("laptop_keys_notify_1"), 1500, "error");
        return;
    }

    var inputData = $('#keys-app-add-keys').val();
    var playerID = parseInt(inputData, 10)

    audioElement.play();

    $.post(`https://${GetParentResourceName()}/addKeys`, JSON.stringify(playerID), function(data) {
        if (data.status) {
            showAlert(data.message, 1500, "success");
        } else {
            showAlert(data.message, 1500, "error");
        }
    });
});