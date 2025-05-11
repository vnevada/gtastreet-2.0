window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
        $(".header").empty();

    }
    if (item.display == true) {
        $(".container").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function SelectInvest(key) {
    $.post(`https://vChopshop/selected-item`, JSON.stringify({key: key}));
}

function CheckHistory() {
    $.post(`https://vChopshop/check-history`);
}

function FormatCash(number) {
    return parseInt(number).toLocaleString("en-US")
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $(".header").append(`Chopshop Mission`)
        $(".content").append(`
            <table id="customers">
                <tr style="opacity: 100%">
                    <th>ID</th>
                    <th>Thông tin</th>
                    <th>Phần thưởng</th>
                    <th>Trạng thái</th>
                </tr>
            </table>
        `)
        
        for (var key in data.data) {
            const value = data.data[key]
            let click = ``
            let status = `Đã có người nhận`
            if (value.Status == true) {
                click = `onclick="SelectInvest('${key}')"`
                status = `Chưa có ai nhận`
            }

            $('#customers').append(`
                <tr ${click}>
                    <td>${key}</td>
                    <td>Mission (${value.Class})</td>
                    <td>G-Coin: ${value.Rewards.GCoin} - EXP: ${value.Rewards.GCoin} & Dirty Money</td>
                    <td>${status}</td>
                </tr>
            `)
        }
    }
});
