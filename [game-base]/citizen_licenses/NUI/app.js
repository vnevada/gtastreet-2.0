window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".identity").empty();
        $(".hint").empty();
    }
    if (item.display == true) {
        $(".container").show();
        $(".hint").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
        $(".hint").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function EscapeIdentity() {
    $.post('https://citizen_licenses/escape');
}

window.addEventListener('message', function (event) {
    var data = event.data;
    
    if (data.display === true) {

        let ExpireCar = ''
        let ExpireBoat = ''
        let ExpirePlane = ''
        let ExpirePF = ''

        if (data.car == "Y") { ExpireCar = `<br><a class="expire">Hết hạn: ${data.eCar}</a>` }
        if (data.boat == "Y") { ExpireBoat = `<br><a class="expire">Hết hạn: ${data.eBoat}</a>` }
        if (data.plane == "Y") { ExpirePlane = `<br><a class="expire">Hết hạn: ${data.ePlane}</a>` }
        if (data.PF == "Y") { ExpirePF = `<br><a class="expire">Hết hạn: ${data.ePF}</a>` }

        $('.license').empty()
        $('.license').append(`
            <img class='license mugshot' style='display:block; width:120px;height:120px;' id='base64image'
        src='${data.mugshot}'/>
            <p class="license firstname">Tên<a class="data">${data.firstname}</a></p>
            <p class="license lastname">Họ<a class="data">${data.lastname}</a></p>
            <p class="license dataofbirth">Ngày sinh<a class="data">${data.dob}</a></p>
            <p class="license sex">Giới tính<a class="data">${data.sex}</a></p>

            <p class="license dateofreg">Ngày được cấp<a class="data">${data.dor}</a></p>
            <p class="license regat">Được cấp bởi <a class="data">Los Santos Government</a></p>

            <p class="license licenses">
                <a>Car<span class="data">${data.car}</span></a>
                ${ExpireCar}
                <br>
                <a>boat<span class="data">${data.boat}</span></a>
                ${ExpireBoat}
                <br>
                <a>Plane<span class="data">${data.plane}</span></a>
                ${ExpirePlane}
                <br>
                <a>PF<span class="data">${data.PF}</span></a>
                ${ExpirePF}
            </p>
            <p class="license signature">${data.firstname} ${data.lastname}</p>

            <img src="images/license-card.png">
        `)
        $(".hint").empty();
        $('.hint').append(`Gợi ý: Bấm phím [Backspace] hoặc [Enter] để tắt.`)
    }
});