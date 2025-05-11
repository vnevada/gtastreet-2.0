var edit
var playerName = ''
var factionId
var playerRank = {}
var playerDivision = {}

function GetPlayerName(name) {
    playerName = name
}

window.addEventListener("input", function() {
    if (edit == 'members') {
        const newRank = document.getElementById("editRank" + playerName.replace(/\s/g, '')).value
        if (Number(newRank) !== Number(playerRank[playerName])) {
            $("#rankof" + playerName.replace(/\s/g, '')).empty()
            $("#rankof" + playerName.replace(/\s/g, '')).append(`
                <button class="button buttonConfirm" onclick="EditMembers('rank', '${playerName}', '${newRank}')"></button>
            `)
        } else {
            $("#rankof" + playerName.replace(/\s/g, '')).empty()
        }

        const newDivision = document.getElementById("editDivision" + playerName.replace(/\s/g, '')).value
        if (Number(newDivision) !== Number(playerDivision[playerName])) {
            $("#divisionof" + playerName.replace(/\s/g, '')).empty()
            $("#divisionof" + playerName.replace(/\s/g, '')).append(`
                <button class="button buttonConfirm" onclick="EditMembers('division', '${playerName}', '${newDivision}')"></button>
            `)
        } else {
            $("#divisionof" + playerName.replace(/\s/g, '')).empty()
        }
    }
})

function EditMembers(type, playerName, value) {
    $.post('https://faction_panel/EditMembers', JSON.stringify({id: factionId, type: type, playerName: playerName, value: value}));
}

function KickPlayer(playerName) {
    console.log(playerName, playerName.replace(/\s/g, ''))
    $('#kick' + playerName.replace(/\s/g, '')).empty()
    $("#kick" + playerName.replace(/\s/g, '')).append(`
        <button class="button buttonConfirm" onclick="EditMembers('kick', '${playerName}', '0')"></button>
        <button class="button buttonCancelSel" onclick="CancelKick('${playerName}')"></button>
    `)
}

function CancelKick(playerName) {
    $('#kick' + playerName.replace(/\s/g, '')).empty()
}

window.addEventListener('message', function (event) {
    var data = event.data;
    edit = data.edit

    if (data.display === true & data.edit === 'members' & data.reupdate === true) {
        playerRank = {}
        $("#memberList").empty()
    }
    if (data.display === true & data.edit === 'members' & data.update === false) {

        factionId = data.id

        if (data.permission.leader == true) {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="unactive" onclick="SelectMenu('general',      '${data.id}')">General</a>
                <a class="active">Members</a>
                <a class="unactive" onclick="SelectMenu('permission',   '${data.id}')">Permission</a>
                <a class="unactive" onclick="SelectMenu('rank',         '${data.id}')">Rank</a>
                <a class="unactive" onclick="SelectMenu('division',     '${data.id}')">Division</a>
            `)
        } else {
            $(".listmenu").empty()
            if (data.permission.members == true & data.permission.role == false) {
                $(".listmenu").append(`
                    <a class="active">Members</a>
                `)
            }
            if (data.permission.role == true & data.permission.members == true) {
                $(".listmenu").append(`
                    <a class="active">Members</a>
                    <a class="unactive" onclick="SelectMenu('rank',         '${data.id}')">Rank</a>
                    <a class="unactive" onclick="SelectMenu('division',     '${data.id}')">Division</a>
                `)
            }    
        }
        $('.content').empty()
        $('.content').append(`
            <table id="memberList">
                <tr>
                    <th>Name</th>
                    <th>Rank</th>
                    <th>Division</th>
                </tr>
            </table>
        `)

        $(".footer").empty()
        $(".footer").append(`
            <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
        `)
    }
    if (data.display == true & data.edit == 'members' & data.update == true) {
            $("#memberList").append(`
                <tr>
                    <td>
                        ${data.name}
                        <span onclick="KickPlayer('${data.name}')"></span>
                        <div id="kick${data.name.replace(/\s/g, '')}" class="buttonKick"></div>
                    </td>
                    <td>
                        <select name="EditRank" id="editRank${data.name.replace(/\s/g, '')}" onclick="GetPlayerName('${data.name}')"/>
                        <div id="rankof${data.name.replace(/\s/g, '')}" class="buttonRank"></div>
                    </td>
                    <td>
                        <select name="EditDivision" id="editDivision${data.name.replace(/\s/g, '')}" onclick="GetPlayerName('${data.name}')"/>
                        <div id="divisionof${data.name.replace(/\s/g, '')}" class="buttonDivision"></div>
                    </td>
                </tr>
            `)
    }

    if (data.updateRank == true) {
        $("#editRank" + data.name.replace(/\s/g, '')).append(`
            <option value="${data.rankId}" >${data.rankName}</option>
        `)
    }
    if (data.updateDivision == true) {
        $("#editDivision" + data.name.replace(/\s/g, '')).append(`
            <option value="${data.divisionId}" >${data.divisionName}</option>
        `)
    }

    if (data.display == true & data.edit == 'members' & data.updateValue == true) {
        document.getElementById("editRank" + data.name.replace(/\s/g, '')).value = data.rank
        playerRank[data.name] = data.rank
        document.getElementById("editDivision" + data.name.replace(/\s/g, '')).value = data.division
        playerDivision[data.name] = data.division
        console.log(data.name, data.rank)
        console.log(document.getElementById("editRank" + data.name.replace(/\s/g, '')).value)
        console.log(document.getElementById("editDivision" + data.name.replace(/\s/g, '')).value)

    }
});