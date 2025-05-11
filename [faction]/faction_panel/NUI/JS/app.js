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

function CloseMenu() {
    ResetVarriable()
    $.post('https://faction_panel/CloseMenu');
}

function SelectMenu(type, id) {
    $.post('https://faction_panel/SelectMenu', JSON.stringify({type: type, id: id}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.edit === 'general' || data.edit === 'members' || data.edit === 'permission' || data.edit === 'rank' || data.edit === 'division') {
        $(".header").empty()
        $(".header").append(`
            <p>Faction Manage Panel</p>
        `)
    }
    if (data.edit === 'select') {
        $(".header").empty()
        $(".header").append(`
            <p>Select Faction</p>
        `)
    }
    if (data.edit === 'bizSelect') {
        $(".header").empty()
        $(".header").append(`
            <p>Select Business</p>
        `)
    }
    if (data.edit === 'bizEdit') {
        $(".header").empty()
        $(".header").append(`
            <p>Edit Business</p>
        `)
    }
});