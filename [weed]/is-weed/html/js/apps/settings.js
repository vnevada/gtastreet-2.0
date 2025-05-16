function changePasswordSettings() {
    var password = $('#settings-app-change-password').val();

    $.post(`https://${GetParentResourceName()}/checkLaptopPermission`, JSON.stringify({ labName: labName, password: password }), function(isCorrect) {
        if (isCorrect) {
            $("#laptop-content").css("display", "none");
            createPasswordContainer("createPassword");

            activeWindow = null;
            $(".app-window").removeClass("app-active");
            // NAVIGATION ICON
            $("#laptop-navigation-active-window").css("display", "none");
        } else {
            showAlert(translate("laptop_settings_notify_1"), 1500, "error");
        }
    });
}

$("#settings-app-sell-laboratory-button-city, #settings-app-sell-laboratory-button-player").click(function() {
    audioElement.play();

    if(this.id === "settings-app-sell-laboratory-button-player") {
        var playerId = $("#settings-app-sell-player-id").val();
        var price = $("#settings-app-sell-price").val();

        if($.isNumeric(playerId) && $.isNumeric(price) && Number.isInteger(parseFloat(playerId)) && Number.isInteger(parseFloat(price)) && parseFloat(playerId) >= 0 && parseFloat(price) >= 0) {
            $.post(`https://${GetParentResourceName()}/sellLaboratory`, JSON.stringify({ type: "toPlayer", playerId: playerId, price: price }));
        } else {
            showAlert(translate("laptop_settings_notify_2"), 1500, "error");
        }
    } else {
        $.post(`https://${GetParentResourceName()}/sellLaboratory`, JSON.stringify({ type: "toCity" }));
    }
});