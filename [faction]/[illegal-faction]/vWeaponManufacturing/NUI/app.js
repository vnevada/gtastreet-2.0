let ResourceName = 'vWeaponManufacturing'

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.clear == true) {
        $(".content").empty();
    }
    if (data.display == true) {
        $(".container").show();
    }
    if (data.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function CloseMenu() {
    $.post('https://vWeaponManufacturing/close-menu');
    $(".container").fadeOut();
    $('.header').empty()
    $('.content').empty()
}

function SelectItem(type, name) {
    console.log(type, name)
    $.post(`https://vWeaponManufacturing/selected-item`, JSON.stringify({type: type, item: name}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.type == 'CraftFrame') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Chế tạo khung vũ khí</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Loại vũ khí</th>
                            <th>Yêu cầu</th>
                            <th>Yêu cầu kỹ năng</th>
                            <th>Chi phí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.required}</td>
                        <td>${data.skill} Factory Point</td>
                        <td>$${data.price}</td>
                        <td><button class="button buttonEntered" onclick="SelectItem('CraftFrame', '${data.item}')">Chế tạo</button></td>
                    </tr>
                `)
            }
        }
        if (data.type == 'CraftWeapons') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Chế tạo vũ khí</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Loại vũ khí</th>
                            <th>Yêu cầu</th>
                            <th>Yêu cầu kỹ năng</th>
                            <th>Chi phí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.required}</td>
                        <td>${data.skill} Factory Point</td>
                        <td>$${data.price}</td>
                        <td><button class="button buttonEntered" onclick="SelectItem('CraftWeapons', '${data.item}')">Chế tạo</button></td>
                    </tr>
                `)
            }
        }
        if (data.type == 'CraftAmmo') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Chế tạo đạn</p>`)
                $('.content').empty()
                $('.content').append(`
                    <table id="nav">
                        <tr>
                            <th>Loại đạn</th>
                            <th>Yêu cầu</th>
                            <th>Yêu cầu kỹ năng</th>
                            <th>Chi phí</th>
                            <th>Thao tác</th>
                        </tr>
                    </table>
                `)
            } else {
                $("#nav").append(`
                    <tr>
                        <td>${data.name}</td>
                        <td>${data.required}</td>
                        <td>${data.skill} Factory Point</td>
                        <td>$${data.price}</td>
                        <td><button class="button buttonEntered" onclick="SelectItem('CraftAmmo', '${data.item}')">Chế tạo</button></td>
                    </tr>
                `)
            }
        }
    }
});