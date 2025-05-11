var edit
var playerName = ''
var factionId

function GetPlayerName(name) {
    playerName = name
}

function RemovePlayerName() {
    playerName = ''
}

window.addEventListener("input", function() {
    if (edit == 'permission') {
        if (document.getElementById("createPermission").value !== '') {
            $("#ButtonCreatePermission").empty()
            $("#ButtonCreatePermission").append(`
                <button class="button buttonConfirm" onclick="CreatePerm('${document.getElementById("createPermission").value}')"></button>
                <button class="button buttonCancelSel" onclick="CreatePerm('cancelSelect')"></button>
            `)
        } else {
            $("#ButtonCreatePermission").empty()
        }
    }
})

window.addEventListener("input", function() {
    if (edit == 'permission') {
        if (playerName !== '') {
            if (document.getElementById("editPermLeader" + playerName.replace(/\s/g, '')).checked == true ||
                document.getElementById("editPermLeader" + playerName.replace(/\s/g, '')).checked == false ||
                document.getElementById("editPermMember" + playerName.replace(/\s/g, '')).checked == true ||
                document.getElementById("editPermMember" + playerName.replace(/\s/g, '')).checked == false ||
                document.getElementById("editPermRole" + playerName.replace(/\s/g, '')).checked == true ||
                document.getElementById("editPermRole" + playerName.replace(/\s/g, '')).checked == false ||
                document.getElementById("editPermRadio" + playerName.replace(/\s/g, '')).checked == true ||
                document.getElementById("editPermRadio" + playerName.replace(/\s/g, '')).checked == false ||
                document.getElementById("editPermGun" + playerName.replace(/\s/g, '')).checked == true ||
                document.getElementById("editPermGun" + playerName.replace(/\s/g, '')).checked == false) {

                const leader    = document.getElementById("editPermLeader" + playerName.replace(/\s/g, '')).checked
                const members   = document.getElementById("editPermMember" + playerName.replace(/\s/g, '')).checked
                const role      = document.getElementById("editPermRole" + playerName.replace(/\s/g, '')).checked
                const radio     = document.getElementById("editPermRadio" + playerName.replace(/\s/g, '')).checked
                const gun       = document.getElementById("editPermGun" + playerName.replace(/\s/g, '')).checked

                EditPerm('update', playerName, leader, members, role, radio, gun)
            }
        }
    }
})

function EditPerm(type, playerName, leader, members, role, radio, gun) {
    $.post('https://faction_panel/EditPermission', JSON.stringify({id: factionId, type: type, playerName: playerName, leader: leader, members: members, role: role, radio: radio, gun: gun}));
}

function CreatePerm(name) {
    $.post('https://faction_panel/CreatePermission', JSON.stringify({id: factionId, name: name}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    edit = data.edit

    if (data.display === true & data.edit === 'permission' & data.reupdate === true) {
        playerRank = {}
        $("#memberList").empty()
    }
    if (data.display === true & data.edit === 'permission' & data.update === false) {
        factionId = data.id
        if (data.permission.leader == true) {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="unactive" onclick="SelectMenu('general',      '${data.id}')">General</a>
                <a class="unactive" onclick="SelectMenu('members',      '${data.id}')">Members</a>
                <a class="active">Permission</a>
                <a class="unactive" onclick="SelectMenu('rank',         '${data.id}')">Rank</a>
                <a class="unactive" onclick="SelectMenu('division',     '${data.id}')">Division</a>
            `)
        }
        $('.content').empty()
        $('.content').append(`
            <table id="permList">
                <tr>
                    <th>Name</th>
                    <th>Permission</th>
                    <th>Action</th>
                </tr>
            </table>
        `)

        $(".footer").empty()
        $(".footer").append(`
            <a id="ButtonCreatePermission" class="buttonCreatePermission"></a>
            <input class="CreatePermission=" onclick="RemovePlayerName()" style="border: 1px solid #13131359; border-radius: 3px;" type="text" id="createPermission" placeholder="Thêm (eg: Cartier Kentral)" required minlength="5" maxlength="32" size="20" />
            <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
        `)
    }
    if (data.display == true & data.edit == 'permission' & data.update == true) {

        var checked = {leader: '', members: '', role: '', radio: '', gun: ''}

        if (data.leader     == true)    { checked.leader    = 'checked' }
        if (data.members    == true)    { checked.members   = 'checked' }
        if (data.role       == true)    { checked.role      = 'checked' }
        if (data.radio      == true)    { checked.radio     = 'checked' }
        if (data.gun      == true)      { checked.gun       = 'checked' }

        $("#permList").append(`
            <tr>
                <td>
                    ${data.name}
                </td>
                <td>
                    <input type="checkbox" onclick="GetPlayerName('${data.name}')" id="editPermLeader${data.name.replace(' ', '')}" value='leader' name="permission"  ${checked.leader}/>
                    <a class="button">Leader</a>
                    <input type="checkbox" onclick="GetPlayerName('${data.name}')" id="editPermMember${data.name.replace(' ', '')}" value='members' name="permission" ${checked.members}/>
                    <a class="button">Members</a>
                    <input type="checkbox" onclick="GetPlayerName('${data.name}')" id="editPermRole${data.name.replace(' ', '')}"   value='role' name="permission"    ${checked.role}/>    
                    <a class="button">Rank/Div</a>
                    <input type="checkbox" onclick="GetPlayerName('${data.name}')" id="editPermRadio${data.name.replace(' ', '')}"   value='radio' name="permission"    ${checked.radio}/>    
                    <a class="button">Radio</a>

                    <input type="checkbox" onclick="GetPlayerName('${data.name}')" id="editPermGun${data.name.replace(' ', '')}"   value='gun' name="permission"    ${checked.gun}/>    
                    <a class="button">Gun</a>


                </td>
                <td>
                    <button class="button buttonRemove" onclick="EditPerm('remove', '${data.name}')">Xóa</button>
                </td>
            </tr>
        `)
    }
});