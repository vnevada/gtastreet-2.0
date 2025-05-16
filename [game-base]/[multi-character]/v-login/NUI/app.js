window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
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

document.addEventListener("keyup", (event) => {
    if (event.key === "e") {
        $.post('https://v-login/RestartPanel');
    }
  });

function SelectCharacter(firstName, lastName, identifier) {
    var elements = document.getElementsByClassName("label");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== firstName + lastName) {
            document.getElementById(elements[i].id).style.background = 'linear-gradient(#00000000, #5a6a75)'
            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
            document.getElementById(elements[i].id).style.border = "none"
        }
    }

    document.getElementById(firstName+lastName).style.opacity = "1.0"
    document.getElementById(firstName+lastName).style.filter = 'none'
    document.getElementById(firstName+lastName).style.background = 'linear-gradient(#00000000, #3ba2e7)'
    document.getElementById(firstName+lastName).style.border = "1px solid #3ba2e7e7"

    $('.footer').empty()
    $('.footer').append(`
        <button class="button buttonRemove" onclick="RemoveCharacter('${firstName}', '${lastName}', '${identifier}')">Xóa nhân vật</button>
        <button class="button buttonEntered" onclick="SelectedCharacter('${firstName}', '${lastName}', '${identifier}')">Chơi thôi!</button>
    `)
    $.post('https://v-login/SelectCharacter', JSON.stringify({identifier: identifier}));
}

function SelectedCharacter(firstName, lastName, identifier) {
    $(".hint").empty()
    $.post('https://v-login/SelectedCharacter', JSON.stringify({firstName: firstName, lastName: lastName, identifier: identifier}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true & data.type === 'selectChar') {
        if (data.lastName !== undefined) {
            $(".content").append(`
                <div class="label" id='${data.firstName}${data.lastName}' onclick="SelectCharacter('${data.firstName}', '${data.lastName}', '${data.identifier}')" style="background-size: cover; background: linear-gradient(#00000000, #5a6a75);">
                    <p class="label-name">${data.firstName} ${data.lastName}</p>
                    <p class="label-status">Bình thường</p>
                </div>
            `);
        }
        $(".hint").empty()
        $(".hint").append(`
        Gợi ý: Bấm phím E để hiển bảng chọn nhân vật nếu không có
        `)
    }
    if (data.clearHint === true) {
        $(".hint").empty()
    }
});