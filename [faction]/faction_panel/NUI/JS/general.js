var edit = false

var faction = {
    id: 0,
    name:   '',
    tag:    '',
    type:   '',
    logo:   '',
    category: '',
    color:  '',
}

window.addEventListener("input", function() {
    if (edit == 'general') {
        const newName = document.getElementById("factionName").value
        if (newName !== faction.name) {
            $(".buttonName").empty()
            $('.buttonName').append(`
                <button class="button buttonConfirm" onclick="EditFaction('name', '${newName}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('Name', '${faction.name}')"></button>
            `)
        } else {
            $(".buttonName").empty()
        }

        const newTag = document.getElementById("factionTag").value
        if (newTag !== faction.tag) {
            $(".buttonTag").empty()
            $('.buttonTag').append(`
                <button class="button buttonConfirm" onclick="EditFaction('tag', '${newTag}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('Tag', '${faction.tag}')"></button>
            `)
        } else {
            $(".buttonTag").empty()
        }

        const newType = document.getElementById("factionType").value
        if (newType !== faction.type) {
            $(".buttonType").empty()
            $('.buttonType').append(`
                <button class="button buttonConfirm" onclick="EditFaction('type', '${newType}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('Type', '${faction.type}')"></button>
            `)
        } else {
            $(".buttonType").empty()
        }

        const newLogo = document.getElementById("factionLogo").value
        if (newLogo !== faction.logo) {
            $(".buttonLogo").empty()
            $('.buttonLogo').append(`
                <button class="button buttonConfirm" onclick="EditFaction('logo', '${newLogo}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('logo', '${faction.logo}')"></button>
            `)
        } else {
            $(".buttonLogo").empty()
        }

        const newCategory = document.getElementById("factionCategory").value
        if (newCategory !== faction.category) {
            $(".buttonCategory").empty()
            $('.buttonCategory').append(`
                <button class="button buttonConfirm" onclick="EditFaction('category', '${newCategory}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('Category', '${faction.category}')"></button>
            `)
        } else {
            $(".buttonCategory").empty()
        }

        const newColour = document.getElementById("factionColour").value
        if (newColour !== faction.color) {
            $(".buttonColour").empty()
            $('.buttonColour').append(`
                <button class="button buttonConfirm" onclick="EditFaction('color', '${newColour}')"></button>
                <button class="button buttonCancelSel" onclick="CancelEdit('Colour', '${faction.color}')"></button>
            `)
        } else {
            $(".buttonColour").empty()
        }
    }
})

function EditFaction(type, value) {
    $(".buttonType").empty()
    console.log(type, value)
    $.post('https://faction_panel/EditFaction', JSON.stringify({id: faction.id, type: type, value: value}));
}

function CancelEdit(type, value) {
    document.getElementById("faction" + type).value = value
    $(".button" + type).empty()
}

window.addEventListener('message', function (event) {
    var data = event.data;
    edit = data.edit
    if (data.display === true & data.edit === 'general') {
        faction.id = data.id
        faction.name = data.name
        faction.tag = data.tag
        faction.type = data.type
        faction.logo = data.logo
        faction.category = data.category
        faction.color = data.colour

        if (data.permission.leader == true) {
            $(".listmenu").empty()
            $(".listmenu").append(`
                <a class="active">General</a>
                <a class="unactive" onclick="SelectMenu('members',      '${data.id}')">Members</a>
                <a class="unactive" onclick="SelectMenu('permission',   '${data.id}')">Permission</a>
                <a class="unactive" onclick="SelectMenu('rank',         '${data.id}')">Rank</a>
                <a class="unactive" onclick="SelectMenu('division',     '${data.id}')">Division</a>
            `)
        }
        var category = ''
        if (faction.type == 'gov') {
            category = `
                <td>Category</td>
                <td>
                    <select class="EditFactionCategory=" id="factionCategory" >
                        <option value="police">Police</option>
                        <option value="medic">Medic</option>
                    </select>
                    <div class="buttonCategory"></div>
                </td>
            `
        } else if (faction.type == 'business') {
            category = `
                <td>Category</td>
                <td>
                    <select class="EditFactionCategory=" id="factionCategory" >
                        <option value="mart">Mart</option>
                        <option value="clothing">   Clothing</option>
                        <option value="food">       Food</option>
                        <option value="electronic"> Electronic</option>
                        <option value="dealership"> Dealership</option>
                        <option value="barbershop"> Barbershop</option>
                        <option value="tattooshop">  Tattooshop</option>
                        <option value="furniture">  Furniture</option>
                        <option value="trucker">    Trucker</option>
                        <option value="mechanic">   Mechanic</option>
                        <option value="private">    Private</option>
                    </select>
                    <div class="buttonCategory"></div>
                </td>
            `
        } else {
            category = ``
        }
        $(".content").empty()
        $(".content").append(`
            <table id="general">
                <tr>
                    <td>Name</td>
                    <td>
                        <input class="EditFactionName=" type="text" id="factionName" placeholder="${faction.name}" required minlength="10" maxlength="64" size="25" />
                        <div class="buttonName"></div>
                    </td>
                </tr>
                <tr>
                    <td>Tag</td>
                    <td>
                        <input class="EditFactionTag=" type="text" id="factionTag" placeholder="${faction.tag}" required minlength="2" maxlength="8" size="10" />
                        <div class="buttonTag"></div>
                    </td>
                </tr>
                <tr>
                    <td>Logo</td>
                    <td>
                        <input class="EditFactionLogo=" type="text" id="factionLogo" placeholder="https://i.imgur.com/xxxxxxx" required minlength="10" maxlength="64" size="25" />
                        <div class="buttonLogo"></div>
                    </td>
                </tr>
                <tr>
                    <td>Type</td>
                    <td>
                        <select class="EditFactionType=" id="factionType" >
                            <option value="gov" >Government</option>
                            <option value="gang" >Gang</option>
                            <option value="business" >Business</option>
                        </select>
                        <div class="buttonType"></div>
                    </td>
                </tr>
                <tr>
                    ${category}
                </tr>
                <tr>
                    <td>Faction Colour</td>
                    <td class="EditFactionColour">
                        <a style="color: ${faction.color}">${faction.color}</a>
                        <input type="color" id="factionColour" value="${faction.color}"/>
                        <div class="buttonColour"></div>
                    </td>
                </tr>
            </table>
        `)
        document.getElementById("factionName").value = faction.name
        document.getElementById("factionTag").value = faction.tag
        document.getElementById("factionLogo").value = faction.logo
        document.getElementById("factionType").value = faction.type
        document.getElementById("factionCategory").value = faction.category
        document.getElementById("factionColour").value = faction.color

        $(".footer").empty()
        $(".footer").append(`
            <button class="button buttonClosed" onclick="CloseMenu()">Log out</button>
        `)
    }
});