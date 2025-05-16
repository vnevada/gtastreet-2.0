window.addEventListener('message', function (event) {
    var item = event.data;

    if (item.clearData == true) {
        $(".content").empty();
    }

    if (item.clear == true) {
        $(".container").fadeOut(100);
        setTimeout(function(){
            $(".content").empty();
            $(".footer").empty();
        }, 200);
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

function Close() {
    $.post('https://advanced_pet/escape');
    $(".container").fadeOut();
    setTimeout(function(){
        $(".content").empty();
        $(".footer").empty();
    }, 200);
}

function SelectPet(id, value) {
    var elements = document.getElementsByClassName("label");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== value) {
            document.getElementById(elements[i].id).style.backgroundImage = 'url(images/' + elements[i].id + '.png)'
            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
        }
    }

    document.getElementById(value).style.opacity = "1.0"
    document.getElementById(value).style.filter = 'none'
    document.getElementById(value).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.253), rgba(33, 163, 238, 0.534)), url(images/' + value + '.png)'

    $('.footer').empty()
    $('.footer').append(`
        <button class="button buttonCancel" onclick="Close()">Hủy</button>
        <button class="button buttonSeconds" onclick="ChangeName('${id}')">Đổi tên</button>
        <button class="button buttonEntered" onclick="Selected('${id}')">Chọn</button>
    `)
}

function Selected(id) {
    $.post('https://advanced_pet/SpawnPet', JSON.stringify({id: id}));
    $(".container").fadeOut(300);
}

function ChangeName(id) {
    $.post('https://advanced_pet/ChangeName', JSON.stringify({id: id}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $('.footer').empty()
        $(".content").append(`
            <div class="label" id='${data.model}' onclick="SelectPet('${data.petId}', '${data.model}')" style="background-image: url(images/${data.model}.png);">
                <p class="label-name">${data.petName}</p>
            </div>
        `);
        
        $(".footer").append(`
            <button class="button buttonCancel" onclick="Close()">Hủy</button>
        `)
    }
});
