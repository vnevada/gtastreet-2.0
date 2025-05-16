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

function SelectInvest(type) {
    $.post(`https://vInvestment/selected-item`, JSON.stringify({type: type}));
}

function CheckHistory() {
    $.post(`https://vInvestment/check-history`);
}

function FormatCash(number) {
    return parseInt(number).toLocaleString("en-US")
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.type == 'invest') {
            $(".header").append(`Investment Services`)
            $(".content").append(`
                <table id="customers">
                    <tr style="opacity: 100%">
                        <th>Loại</th>
                        <th>Khả dụng</th>
                        <th>Chi phí</th>
                        <th>Lợi nhuận</th>
                    </tr>
                </table>
            `)
            
            for (var key in data.invest) {
                const value = data.invest[key]
                let click = `onclick="SelectInvest('${value.title}')"`
                let available = `<i class="fa-solid fa-circle-check" style="color:#62ab57"></i>`
                if (value.status == false || data.newClass == false && value.limit == true) {
                    click = ''
                    available = `<i class="fa-solid fa-circle-xmark" style="color:#9e3d34"></i>`
                } 

                $('#customers').append(`
                    <tr ${click}>
                        <td><i class="fa-solid ${value.icon}" style="color:${value.color}"></i> ${value.title}</td>
                        <td>${available}</td>
                        <td>$${FormatCash(value.price)}</td>
                        <td>$${FormatCash(value.profit)}</td>
                    </tr>
                `)
            }
    
            $('#customers').append(`
                <tr>
                    <td style="opacity: 50%, font-weight: 500" onclick="CheckHistory('check')"><i class="fa-solid fa-clock-rotate-left"></i> Kiểm tra lịch sử</td>
                </tr>
            `)
        } else if (data.type == 'history') {
            $(".header").empty();
            $(".header").append(`Lịch sử đầu tư`)
            $(".content").empty();
            $(".content").append(`
                <table id="customers">
                    <tr>
                        <th>#</th>
                        <th>Loại</th>
                        <th>Lợi nhuận</th>
                        <th>Thời gian</th>
                        <th>Trạng thái</th>
                    </tr>
                </table>
            `)

            let history = data.history
            for (var key in history) {
                const value = history[key]
                let statusKey = '<i class="fa-solid fa-circle-xmark" style="color:#9e3d34"></i>'
                if (value.status == 'Hoàn thành') { statusKey = '<i class="fa-solid fa-circle-check" style="color:#62ab57"></i>' }
                $('#customers').append(`
                    <tr>
                        <td>${value.id}</td>
                        <td>${value.type}</td>
                        <td>$${FormatCash(value.profit)}</td>
                        <td>${value.date}</td>
                        <td>${statusKey} ${value.status}</td>
                    </tr>
                `)
            }
        }
    }
});
