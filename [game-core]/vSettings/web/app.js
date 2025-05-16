let create = false
let type = ''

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

const selectElement = document.querySelector(".toggle-input");

document.addEventListener("input", function() {
    // console.log(JSON.stringify(e))
    if (type == 'character') {
        let data = {
            vSecurity: 0
        }
        if (document.querySelector('#toggle_vSecurity').checked) {data.vSecurity = 1}
        UpdateCharacter(data)

    } else if (type == 'toggle') {
        let toggleData = {
            ooc     : 0,
            pm      : 0,
            fooc    : 0,
            hud     : 0,
            discord : 0,
            keybind : 0,
            drugsell : 0,
            newbie  : 0,
        }
        if (document.querySelector('#toggle_ooc').checked) {toggleData.ooc = 1}
        if (document.querySelector('#toggle_pm').checked) {toggleData.pm = 1}
        if (document.querySelector('#toggle_fooc').checked) {toggleData.fooc = 1}
        if (document.querySelector('#toggle_hud').checked) {toggleData.hud = 1}
        if (document.querySelector('#toggle_discord').checked) {toggleData.discord = 1}
        if (document.querySelector('#toggle_keybind').checked) {toggleData.keybind = 1}
        if (document.querySelector('#toggle_drugsell').checked) {toggleData.drugsell = 1}
        if (document.querySelector('#toggle_newbie')) {
            if (document.querySelector('#toggle_newbie').checked) {toggleData.newbie = 1}
        }

        UpdateToggle(toggleData)
    }
});

document.addEventListener("input", (event) => {
    if (type == 'namechange') {
        if (event.isTrusted) {
            let firstname = document.getElementById("namechange-firstname").value
            let lastname  = document.getElementById("namechange-lastname").value
            if (firstname !== document.getElementById("namechange-firstname").name ||
                lastname !== document.getElementById("namechange-lastname").name) {
                $(".footer").empty()
                $('.footer').append(`
                    <button class="button buttonSeconds" onclick="Namechange('${firstname}', '${lastname}')">Đổi tên thành ${firstname} ${lastname}</button>
                    <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
                `)
            }
            if (firstname == document.getElementById("namechange-firstname").name &&
                lastname === document.getElementById("namechange-lastname").name) {
                $(".footer").empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
                `)
            }
        }
    }

});

function CloseMenu() {
    $.post('https://vSettings/CloseMenu');
    $(".container").fadeOut();
    $('.header').empty()
    $('.content').empty()
}

function SelectListMenu(type) {
    $.post(`https://vSettings/select-list-menu`, JSON.stringify({type: type}));
}

function UpdateCharacter(data) {
    $.post(`https://vSettings/update-character`, JSON.stringify({vSecurity: data.vSecurity}));
}

function UpdateToggle(toggle) {
    console.log(toggle.hud)
    $.post(`https://vSettings/update-toggle`, JSON.stringify({ooc: toggle.ooc, pm: toggle.pm, fooc: toggle.fooc, hud: toggle.hud, discord: toggle.discord, keybind: toggle.keybind, drugsell: toggle.drugsell, newbie: toggle.newbie}));
}

function Linked(type) {
    $.post(`https://vSettings/linked`, JSON.stringify({type: type}));
}

function Namechange(firstname, lastname) {
    $.post(`https://vSettings/namechange`, JSON.stringify({firstname: firstname, lastname: lastname}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {

        if (data.valid == false) {
            let type = {
                toggle: `<a class="unactive" onclick="SelectListMenu('toggle')">Toggle</a>`,
                character: `<a class="unactive" onclick="SelectListMenu('character')">Character</a>`,
                trophy: `<a class="unactive" onclick="SelectListMenu('trophy')">Trophy</a>`,
                namechange: `<a class="unactive" onclick="SelectListMenu('namechange')">Namechange</a>`,
                records: `<a class="unactive" onclick="SelectListMenu('records')">Records</a>`,
            }

            if (data.type == 'toggle') {type.toggle = '<a class="active">Toggle</a>'}
            else if (data.type == 'character') {type.character = '<a class="active">Character</a>'}
            else if (data.type == 'trophy') {type.trophy = '<a class="active">Trophy</a>'}
            else if (data.type == 'namechange') {type.namechange = '<a class="active">Namechange</a>'}
            else if (data.type == 'records') {type.records = '<a class="active">Records</a>'}

            $(".listmenu").empty()
            $(".listmenu").append(`
                ${type.character}
                ${type.toggle}
                ${type.trophy}
                ${type.namechange}
                ${type.records}
            `)

            $('.header').empty(``)
            $('.header').append(`<p>Character Setting</p>`)
            $(".main-bg").empty()
            $(".main-bg").append(`
                <div class="message">
                    <div class="message-text">Tính năng ${data.type} hiện chưa được công khai</div>
                </div>
            `);
            $('.footer').empty()
            $('.footer').append(`
                <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
            `)
            
        }
        if (data.type == 'character') {
            if (data.nav == true) {
                let type = {
                    character: `<a class="unactive" onclick="SelectListMenu('character')">Character</a>`,
                    toggle: `<a class="unactive" onclick="SelectListMenu('toggle')">Toggle</a>`,
                    trophy: `<a class="unactive" onclick="SelectListMenu('trophy')">Trophy</a>`,
                    namechange: `<a class="unactive" onclick="SelectListMenu('namechange')">Namechange</a>`,
                    records: `<a class="unactive" onclick="SelectListMenu('records')">Records</a>`,
                }
    
                if (data.type == 'toggle') {type.toggle = '<a class="active">Toggle</a>'}
                else if (data.type == 'character') {type.character = '<a class="active">Character</a>'}
                else if (data.type == 'trophy') {type.trophy = '<a class="active">Trophy</a>'}
                else if (data.type == 'namechange') {type.namechange = '<a class="active">Namechange</a>'}
                else if (data.type == 'records') {type.records = '<a class="active">Records</a>'}
        
                $(".listmenu").empty()
                $(".listmenu").append(`
                    ${type.character}
                    ${type.toggle}
                    ${type.trophy}
                    ${type.namechange}
                    ${type.records}
                `)

                $('.header').empty(``)
                $('.header').append(`<p>Character Setting</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th></th>
                                <th></th>
                            </tr>
                        </table>
                    </div>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
                `)
            } else {
                let security, DiscordLinked = ``; ``
                if (data.vSecurity == 1) { security = 'checked' }

                if (data.discordId == 0) {
                    DiscordLinked = `
                    <input type="text" placeholder="Chưa liên kết" size="20" disabled />
                    <div class="button buttonLinked" onclick="Linked('discord')">
                        <span class="texthover">Bấm vào để liên kết Discord</span>
                    </div>
                    `
                } else {
                    DiscordLinked = `
                    <input type="text" placeholder="${data.discordId}" size="20" disabled />
                    <div class="button buttonConfirm">
                        <span class="texthover">Đã liên kết</span>
                    </div>
                    `
                }

                $("#nav").append(`
                    <tr>
                        <td>Tên nhân vật</td>
                        <td>
                            <input type="text" placeholder="${data.firstname}" size="10" disabled />
                            <input type="text" placeholder="${data.lastname}" size="10" disabled />
                        </td>
                    </tr>
                    <tr>
                        <td>Loại tài khoản</td>
                        <td>${data.group}</td>
                    </tr>
                    <tr>
                        <td>Rockstar License</td>
                        <td>
                            <input type="text" placeholder="${data.rockstar}" size="20" disabled />
                            <div class="button buttonConfirm">
                                <span class="texthover">Đã liên kết</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Steam Linked</td>
                        <td>
                            <input type="text" placeholder="${data.steamId}" size="20" disabled />
                            <div class="button buttonConfirm">
                                <span class="texthover">Đã liên kết</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Discord Linked</td>
                        <td>
                            ${DiscordLinked}
                        </td>
                    </tr>
                    <tr>
                        <td>Bảo mật nhân vật</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_vSecurity" type="checkbox" ${security}>
                            <label class="toggle-label" for="toggle_vSecurity"></label>
                        </td>
                    </tr>
                `)
            }
        }
        if (data.type == 'toggle') {
            if (data.nav == true) {
                let type = {
                    character: `<a class="unactive" onclick="SelectListMenu('character')">Character</a>`,
                    toggle: `<a class="unactive" onclick="SelectListMenu('toggle')">Toggle</a>`,
                    trophy: `<a class="unactive" onclick="SelectListMenu('trophy')">Trophy</a>`,
                    namechange: `<a class="unactive" onclick="SelectListMenu('namechange')">Namechange</a>`,
                    records: `<a class="unactive" onclick="SelectListMenu('records')">Records</a>`,
                }
    
                if (data.type == 'toggle') {type.toggle = '<a class="active">Toggle</a>'}
                else if (data.type == 'character') {type.character = '<a class="active">Character</a>'}
                else if (data.type == 'trophy') {type.trophy = '<a class="active">Trophy</a>'}
                else if (data.type == 'namechange') {type.namechange = '<a class="active">Namechange</a>'}
                else if (data.type == 'records') {type.records = '<a class="active">Records</a>'}
    
                console.log('debug type', data.type == 'character', data.type, type.character)
    
                $(".listmenu").empty()
                $(".listmenu").append(`
                    ${type.character}
                    ${type.toggle}
                    ${type.trophy}
                    ${type.namechange}
                    ${type.records}
                `)

                $('.header').empty(``)
                $('.header').append(`<p>Character Setting</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Lựa chọn</th>
                                <th>Lệnh</th>
                                <th>Trạng thái</th>
                            </tr>
                        </table>
                    </div>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
                `)
            } else {
                let toggleData = {
                    ooc     : ``,
                    pm      : ``,
                    fooc    : ``,
                    hud     : ``,
                    discord : ``,
                    keybind : ``,
                    drugsell : ``,
                    newbie  : ``,
                }
    
                
                if (data.toggle_ooc == 1) {toggleData.ooc = `checked`} else {toggleData.ooc = ``}
                if (data.toggle_pm == 1) {toggleData.pm = `checked`}
                if (data.toggle_fooc == 1) {toggleData.fooc = `checked`}
                if (data.toggle_hud == 1) {toggleData.hud = `checked`}
                if (data.toggle_discord == 1) {toggleData.discord = `checked`}
                if (data.toggle_keybind == 1) {toggleData.keybind = `checked`}
                if (data.toggle_drugsell == 1) {toggleData.drugsell = `checked`}

                let newbieToggle = ``
                if (data.toggle_newbie.IsNewbie == true) {
                    if (data.toggle_newbie.Status == true) {toggleData.newbie = `checked`}

                    newbieToggle = `
                    <tr>
                        <td>Toggle Newbie</td>
                        <td>Newbie Status</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_newbie" type="checkbox" ${toggleData.newbie}>
                            <label class="toggle-label" for="toggle_newbie"></label>
                        </td>
                    </tr>`
                }


                $("#nav").append(`
                    <tr>
                        <td>Toggle OOC</td>
                        <td>/b & /ooc</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_ooc" type="checkbox" ${toggleData.ooc}>
                            <label class="toggle-label" for="toggle_ooc"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle Private Message</td>
                        <td>/pm</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_pm" type="checkbox" ${toggleData.pm}>
                            <label class="toggle-label" for="toggle_pm"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle Faction OOC</td>
                        <td>/g</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_fooc" type="checkbox" ${toggleData.fooc}>
                            <label class="toggle-label" for="toggle_fooc"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle HUD v3.0</td>
                        <td>Chuyển sang Simple HUD</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_hud" type="checkbox" ${toggleData.hud}>
                            <label class="toggle-label" for="toggle_hud"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle Discord Presense</td>
                        <td>Discord Status</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_discord" type="checkbox" ${toggleData.discord}>
                            <label class="toggle-label" for="toggle_discord"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle Keybind</td>
                        <td>Trợ giúp Keybind</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_keybind" type="checkbox" ${toggleData.keybind}>
                            <label class="toggle-label" for="toggle_keybind"></label>
                        </td>
                    </tr>
                    <tr>
                        <td>Toggle Drug Sell</td>
                        <td>3D Text Bán cần sa</td>
                        <td class="toggle-switch">
                            <input class="toggle-input" id="toggle_drugsell" type="checkbox" ${toggleData.drugsell}>
                            <label class="toggle-label" for="toggle_drugsell"></label>
                        </td>
                    </tr>
                    ${newbieToggle}
                `)
            }
        }
        if (data.type == 'namechange') {
            if (data.nav == true) {
                let type = {
                    character: `<a class="unactive" onclick="SelectListMenu('character')">Character</a>`,
                    toggle: `<a class="unactive" onclick="SelectListMenu('toggle')">Toggle</a>`,
                    trophy: `<a class="unactive" onclick="SelectListMenu('trophy')">Trophy</a>`,
                    namechange: `<a class="unactive" onclick="SelectListMenu('namechange')">Namechange</a>`,
                    records: `<a class="unactive" onclick="SelectListMenu('records')">Records</a>`,
                }
    
                if (data.type == 'toggle') {type.toggle = '<a class="active">Toggle</a>'}
                else if (data.type == 'character') {type.character = '<a class="active">Character</a>'}
                else if (data.type == 'trophy') {type.trophy = '<a class="active">Trophy</a>'}
                else if (data.type == 'namechange') {type.namechange = '<a class="active">Namechange</a>'}
                else if (data.type == 'records') {type.records = '<a class="active">Records</a>'}
        
                $(".listmenu").empty()
                $(".listmenu").append(`
                    ${type.character}
                    ${type.toggle}
                    ${type.trophy}
                    ${type.namechange}
                    ${type.records}
                `)

                $('.header').empty(``)
                $('.header').append(`<p>Character Setting</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th></th>
                                <th></th>
                            </tr>
                        </table>
                    </div>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <button class="button buttonClosed" onclick="CloseMenu()">Đóng</button>
                `)
            } else {
                
                let ck = ``
                if (data.characterkill == false || data.namechanges < 1 || data.namechanges == undefined) { ck = `disabled`}
                $("#nav").append(`
                    <tr>
                        <td>Tên nhân vật</td>
                        <td>
                            <input id="namechange-firstname" type="text" placeholder="${data.firstname}" size="10" ${ck} />
                            <input id="namechange-lastname" type="text" placeholder="${data.lastname}" size="10" ${ck} />
                        </td>
                    </tr>
                    <tr>
                        <td>Namechange</td>
                        <td>${data.namechanges} lần</td>
                    </tr>
                `)
                document.getElementById("namechange-firstname").name = data.firstname
                document.getElementById("namechange-lastname").name = data.lastname
                document.getElementById("namechange-firstname").value = data.firstname
                document.getElementById("namechange-lastname").value = data.lastname
            }
        }
        type = data.type
    }
});