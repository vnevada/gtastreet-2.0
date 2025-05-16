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

// document.addEventListener("keyup", (event) => {
//     if (event.key === "Escape") {
//         $.post('https://citizen_identity/escape');
//     }
// });

function EscapeIdentity() {
    $.post('https://citizen_identity/escape');
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $('.identity').empty()
        $('.identity').append(`
            <img class='identity mugshot' style='display:block; width:120px;height:120px;' id='base64image'
        src='${data.mugshot}'/>
            <p class="identity id">ID:<a class="data" >${data.identity}</a></p>
            <p class="identity firstname">Tên<a class="data">${data.firstName}</a></p>
            <p class="identity lastname">Họ<a class="data">${data.lastName}</a></p>

            <p class="identity dataofbirth">Ngày sinh<a class="data">${data.dateOfBirth}</a></p>
            <p class="identity sex">Giới tính<a class="data">${data.sex}</a></p>

            <p class="identity fullname">Tên đầy đủ<a class="data">${data.fullName}</a></p>
            <p class="identity national">Quốc tịch<a class="data">United States</a></p>
            <p class="identity dateofreg">Ngày đăng ký<a class="data">${data.dateOfReg}</a></p>
            <p class="identity signature">${data.firstName} ${data.lastName}</p>

            <img src="images/identity-card.png">
        `)
        $(".hint").empty();
        $('.hint').append(`Gợi ý: Bấm phím [Backspace] hoặc [Enter] để tắt.`)
    }
});