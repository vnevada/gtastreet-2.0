window.addEventListener("input", function() {
    const newValue = document.getElementById("addWhitelist").value
    if (newValue !== '') {
        $("#ButtonAddWhitelist").empty()
        $('#ButtonAddWhitelist').append(`
            <button class="button buttonConfirm" onclick="AddID('${newValue}')"></button>
            <button class="button buttonCancelSel" onclick="AddID('cancel')"></button>
        `)
    } else {
        $("#ButtonAddWhitelist").empty()
    }
})

function AddID(steamId) {
    $("#ButtonAddWhitelist").empty()
    document.getElementById("addWhitelist").value = ''
    if (steamId !== 'cancel') {
        $.post('https://whitelist/AddID', JSON.stringify({steamId: steamId}));
    }
}

function RemoveID(steamId) {
    $.post('https://whitelist/RemoveID', JSON.stringify({steamId: steamId}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true & data.type === 'whitelist') {
        if (data.first == true) {
            $('.content').empty()
            $('.content').append(`
                <table id="memberList">
                    <tr>
                        <th>SteamID</th>
                        <th>Add by</th>
                        <th>      </th>
                    </tr>
                </table>
                <table id="general">
                </table>

            `)
            $(".footer").empty()
            $(".footer").append(`
                <a id="ButtonAddWhitelist" class="buttonAddWhitelist"></a>
                <input id="addWhitelist" class="AddWhitelist=" style="border: 1px solid #13131359; border-radius: 3px;" type="text" placeholder="SteamID64" required minlength="5" maxlength="25" size="25" />
                <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
            `)
        }
        if (data.SteamID !== undefined) {
            $("#general").append(`
                <tr>
                    <td>${data.SteamID}</td>
                    <td>${data.AddBy}</td>
                    <td><button class="button buttonRemove" onclick="RemoveID('${data.SteamID}')">Xóa</button></td>
                </tr>
            `)
        }
    }
});