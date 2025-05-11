function SelectBiz(logo, id) {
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
        <button class="button buttonEntered" onclick="ConfirmBusiness('${id}')">Chọn</button>
    `)
}

function ConfirmBusiness(id) {
    $.post('https://faction_panel/SelectBusiness', JSON.stringify({id: id}));
}

function StringFirstChar(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

window.addEventListener('message', function (event) {
    var data = event.data;

    
    if (data.display === true & data.edit === 'bizSelect') {
        if (data.reset == true) {
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="content">
                </div>
            `)
            $(".listmenu").empty()
        } else {
            let name = StringFirstChar(data.name)
            let category = StringFirstChar(data.category)
            let owner = StringFirstChar(data.owner)
            $(".content").append(`
                <div class="label" id='${data.id}' onclick="SelectBiz('${data.logo}', '${data.id}')" style="background-size: cover; background-image: linear-gradient(to bottom, rgb(56 56 56 / 50%), rgb(121 121 151 / 50%)), url(${data.logo});">
                    <p class="label-biz">${name}</p>
                    <p class="label-category">${category}</p>
                    <p class="label-owner">${owner}</p>
                </div>
            `)
            document.getElementById(data.id).logo = data.logo
            $(".footer").empty()
            $(".footer").append(`
                <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
            `)
        }
    }
});