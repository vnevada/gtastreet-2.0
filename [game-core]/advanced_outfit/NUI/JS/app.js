let ResourceName = 'trucker'
let create = false

let dataId = 0
function GetOutfitId(id) {
    dataId = id
    console.log('outfitId', dataId)
}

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

window.addEventListener("input", function() {
    const newName = document.getElementById(`outfitName${dataId}`).value
    const outName = document.getElementById(`outfitName${dataId}`).outfit
    if (newName !== outName) {
        $(".footer").empty()

        let buttonCreate = ``
        if (create == true) {
            buttonCreate = `<button class="button buttonEntered" onclick="CreateOutfit()">Tạo Outfit</button>            `
        }
        $('.footer').append(`
            <button class="button buttonSeconds" onclick="ChangeName(${dataId}, '${newName}')">Đổi tên <b>${outName}</b> thành <b>${newName}</b></button>
            ${buttonCreate}
        `)
    } else {
        let buttonCreate = ``
        if (create == true) {
            buttonCreate = `<button class="button buttonEntered" onclick="CreateOutfit()">Tạo Outfit</button>            `
        }
        $(".footer").empty()
        $('.footer').append(`
            ${buttonCreate}
        `)
    }
});

function CloseMenu() {
    $.post('https://advanced_outfit/CloseMenu');
    $(".container").fadeOut();
    $('.header').empty()
    $('.content').empty()
}

function ChangeName(id, name) {
    console.log(id, name)
    $.post(`https://advanced_outfit/change-name-outfit`, JSON.stringify({id: id, name: name}));
}

function SelectListMenu(type) {
    $.post(`https://advanced_outfit/select-menu`, JSON.stringify({type: type}));
}

function CreateOutfit() {
    $.post(`https://advanced_outfit/create-outfit`);
}

function UseOutfit(id, type) {
    $.post(`https://advanced_outfit/use-outfit`, JSON.stringify({id: id, type: type}));
}

function RemoveOutfit(id, type) {
    $.post(`https://advanced_outfit/remove-outfit`, JSON.stringify({id: id, type: type}));
}

function RestoreOutfit(id, type) {
    $.post(`https://advanced_outfit/restore-outfit`, JSON.stringify({id: id, type: type}));
}

function ClearOutfit(id, type) {
    $.post(`https://advanced_outfit/clear-outfit`, JSON.stringify({id: id, type: type}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    console.log(JSON.stringify(data))
    if (data.display === true) {
        if (data.type == 'current') {
            if (data.nav == true) {
                create = data.create
                $(".listmenu").empty()
                $(".listmenu").append(`
                    <a class="active">Hiện có</a>
                    <a class="unactive" onclick="SelectListMenu('removed')">Đã xóa</a>
                `)

                $('.header').empty(``)
                $('.header').append(`<p>My Outfits (Slot: ${data.limit})</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Tên trang phục</th>
                                <th>Ngày tạo</th>
                                <th>Thao tác</th>
                            </tr>
                        </table>
                    </div>
                `)
                $('.footer').empty()
                if (data.create == true) {
                    $('.footer').append(`
                        <button class="button buttonEntered" onclick="CreateOutfit()">Tạo Outfit</button>
                    `)
                }
            } else {
                if (data.unknown == true) {
                    $(".main-bg").empty()
                    $(".main-bg").append(`
                        <div class="message">
                            <div class="message-text">Bạn không có trang phục lưu trữ</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    $("#nav").append(`
                        <tr>
                            <td>
                                <input class="EditOutfitName=" type="text" id="outfitName${data.id}" onclick="GetOutfitId(${data.id})" placeholder="${data.name}" required minlength="3" maxlength="25" size="10" />
                                <div class="buttonName"></div>
                            </td>
                            
                            <td>${data.date}</td>
                            <td>
                                <button class="button buttonGreen" onclick="UseOutfit(${data.id}, 'current')">Sử dụng</button>
                                <button class="button buttonRemove" onclick="RemoveOutfit(${data.id}, 'current')">Xóa</button>
                            </td>
                        </tr>
                    `)
                    document.getElementById(`outfitName${data.id}`).outfit = data.name
                    document.getElementById(`outfitName${data.id}`).value = data.name
                    console.log(document.getElementById(`outfitName${data.id}`).value)
                    console.log(document.getElementById(`outfitName${data.id}`).outfit)
                    

                }
            }
        }

        if (data.type == 'removed') {
            if (data.nav == true) {
                $(".listmenu").empty()
                $(".listmenu").append(`
                    <a class="unactive" onclick="SelectListMenu('current')">Hiện có</a>
                    <a class="active">Đã xóa</a>
                `)

                $('.header').empty(``)
                $('.header').append(`<p>My Outfits (Slot: ${data.limit})</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Tên trang phục</th>
                                <th>Ngày xóa</th>
                                <th>Thao tác</th>
                            </tr>
                        </table>
                    </div>
                `)
            } else {
                if (data.unknown == true) {
                    $(".main-bg").empty()
                    $(".main-bg").append(`
                        <div class="message">
                            <div class="message-text">Bạn chưa xóa Outfit nào cả.</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    $("#nav").append(`
                        <tr>
                            <td>${data.name}</td>
                            <td>${data.remove}</td>
                            <td>
                                <button class="button buttonEntered" onclick="RestoreOutfit(${data.id}, 'removed')">Khôi phục</button>
                                <button class="button buttonRemove" onclick="ClearOutfit(${data.id}, 'removed')">Xóa</button>
                            </td>
                        </tr>
                    `)
                }
            }
        }
    }
});