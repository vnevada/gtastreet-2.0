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

function SelectSpawn(type, dataid, id) {
    var elements = document.getElementsByClassName("label");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== id) {
            document.getElementById(elements[i].id).style.background = 'linear-gradient(#00000000, #5a6a75)'
            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
            document.getElementById(elements[i].id).style.border = "none"
        }
    }

    document.getElementById(id).style.opacity = "1.0"
    document.getElementById(id).style.filter = 'none'
    document.getElementById(id).style.background = 'linear-gradient(#00000000, #3ba2e7)'
    document.getElementById(id).style.border = "1px solid #3ba2e7e7"

    $('.footer').empty()
    $('.footer').append(`
        <button class="button buttonEntered" onclick="SpawnCharacter('${type}', '${dataid}')">Spawn Character</button>
    `)
    $.post('https://vSelectSpawn/SelectedSpawn', JSON.stringify({type: type, dataid: dataid}));
}

function SpawnCharacter(type, dataid) {
    $.post('https://vSelectSpawn/SpawnCharacter', JSON.stringify({type: type, dataid: dataid}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.title !== undefined) {
            $(".content").append(`
                <div class="label" id='${data.id}' onclick="SelectSpawn('${data.type}', '${data.dataid}', '${data.id}')" style="background-size: cover; background: linear-gradient(#00000000, #5a6a75);">
                    <p class="label-name">${data.title}</p>
                </div>
            `);
        }
    }
});