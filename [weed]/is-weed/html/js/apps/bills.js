function RenderBillApp() {
    if (billData.dueDate && billData.dateBefore) {
        $("#bills-no-bills").css("display", "none");
        $("#bills-paper-container").fadeIn();

        $("#bill-nav-statement-data").text(billData.dateBefore);
        $("#bill-nav-due-data").text(billData.dueDate);

        $("#bill-content-player-name").text(billData.playerName);
        $("#bill-content-street-name").text(billData.streetName);

        var firstPercent = 50 + Math.random() * 50;
        var firstAmount = Math.round((firstPercent / 100) * billData.priceToPay);   
        var secondAmount = billData.priceToPay - firstAmount;

        $('#bill-charge-amount-first').text("$" + firstAmount);
        $('#bill-charge-amount-second').text("$" + secondAmount);

        $("#bill-content-total-text").html(translate("total_amount"));
        
        $("#bill-content-total-amount").text(`$${billData.priceToPay}`);
    } else {
        $("#bills-paper-container").css("display", "none");
        $("#bills-no-bills").fadeIn();
    }
}

$(document).on('click', '#bill-content-button', function() {
    
    audioElement.play();

    $.post(`https://${GetParentResourceName()}/BillPay`, JSON.stringify(), function(status) {
        if (!status) {
            showAlert(translate("laptop_bills_notify_1"), 2500, "error");
        }
    });

});