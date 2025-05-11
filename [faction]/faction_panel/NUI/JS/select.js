var createType = ''
var SelectFaction = false


window.addEventListener("input", function() {
    if (SelectFaction == true) {
        if (document.getElementById("createFaction").value !== '') {
            if (SelectFaction == true) {
                $("#ButtonCreateFaction").empty()
                $("#ButtonCreateFaction").append(`
                    <button class="button buttonConfirm" onclick="CreateFaction('${createType}','${document.getElementById("createFaction").value}')"></button>
                    <button class="button buttonCancelSel" onclick="CreateFaction('cancelSelect')"></button>
                `)
            }
        } else {
            $("#ButtonCreateFaction").empty()
        }
    }
})

function CreateFaction(type, name) {
    document.getElementById('createFaction').value = ''
    if (type == 'cancelSelect') {
        $("#ButtonCreateFaction").empty()
    } else {
        $.post('https://faction_panel/CreateFaction', JSON.stringify({type: type, name: name}));
    }
}

function SelectItem(logo, id) {
    var elements = document.getElementsByClassName("label");
    for(var i = 0; i < elements.length; i++) {
        if (elements[i].id !== id) {
            document.getElementById(elements[i].id).style.backgroundImage = "linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url('"+document.getElementById(elements[i].id).logo+"')";
            document.getElementById(elements[i].id).style.backgroundSize = "cover";

            document.getElementById(elements[i].id).style.filter = 'grayscale(100%)'
            document.getElementById(elements[i].id).style.opacity = "0.5"
        }
    }

    document.getElementById(id).style.opacity = "1.0"
    document.getElementById(id).style.filter = 'none'
    document.getElementById(id).style.backgroundSize = "cover";
    document.getElementById(id).style.backgroundImage = 'linear-gradient(to bottom, rgba(245, 246, 252, 0.253), rgba(33, 163, 238, 0.534)), url(' + logo + ')'
    $('.footer').empty()
    $('.footer').append(`
        <button class="button buttonEntered" onclick="Select('${id}')">Chọn</button>
    `)
}

function Select(id) {
    SelectFaction = false
    $.post('https://faction_panel/SelectFaction', JSON.stringify({id: id}));
}

function SelectGroupType(type) {
    $.post('https://faction_panel/SelectGroupType', JSON.stringify({type: type}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true & data.edit === 'select') {
        createType = data.type
        SelectFaction = true
        if (data.type === 'gov') {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="active">Government</a>
                <a class="unactive" onclick="SelectGroupType('gang')">Gang</a>
                <a class="unactive" onclick="SelectGroupType('business')">Business</a>
            `)
        } else if (data.type === 'gang') {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="unactive" onclick="SelectGroupType('gov')">Government</a>
                <a class="active">Gang</a>
                <a class="unactive" onclick="SelectGroupType('business')">Business</a>
            `)
        } else if (data.type === 'business') {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="unactive" onclick="SelectGroupType('gov')">Government</a>
                <a class="unactive" onclick="SelectGroupType('gang')">Gang</a>
                <a class="active">Business</a>
            `)
        } else {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="unactive" onclick="SelectGroupType('gov')">Government</a>
                <a class="unactive" onclick="SelectGroupType('gang')">Gang</a>
                <a class="unactive" onclick="SelectGroupType('business')">Business</a>
            `)
        }
        if (data.nonFaction == undefined) {
            // $(".main-bg").empty()
            $(".content").append(`
                    <div class="label" id='${data.id}' value='${data.logo}' onclick="SelectItem('${data.logo}', '${data.id}')" style="background-size: cover; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(${data.logo});">
                        <p class="label-name">${data.name}</p>
                    </div>
            `)
            document.getElementById(data.id).logo = data.logo
        } else {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="content">
                </div>
            `)
        }
        $(".footer").empty()
        $(".footer").append(`
            <a id="ButtonCreateFaction" class="buttonCreateFaction"></a>
            <input class="CreateFaction=" style="border: 1px solid #13131359; border-radius: 3px;" type="text" id="createFaction" placeholder="Tạo thêm group" required minlength="5" maxlength="32" size="15" />
            <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
        `)
        document.getElementById("createFaction").value = ''

    }
});