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

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $(".header").append(`${data.targetName}'s Bodydamages`)
        $(".content").append(`
            <table id="customers">
                <tr>
                    <th>#</th>
                    <th>Gây ra bởi</th>
                    <th>Vị trí ảnh hưởng</th>
                    <th>Tỉ lệ sát thương</th>
                    <th>Thời gian</th>
                </tr>
            </table>
        `)
        
        for (var key in data.damages) {
            const value = data.damages[key]
            let time = data.timestamp - value.timestamp
            let warning = ``
            if (value.warning == true) { warning = `<i class="fa-solid fa-warning" style="color:#880808"></i> `}
            $('#customers').append(`
                <tr>
                    <td>${key}</td>
                    <td>${value.caused}</td>
                    <td>${warning}${value.bone}</td>
                    <td>${value.damage}</td>
                    <td>${time} giây trước</td>
                </tr>
            `)
        }
    }
});
