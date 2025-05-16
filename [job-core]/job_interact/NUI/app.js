window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        setTimeout(function(){
            $(".content").empty();
            $(".header").empty();
        }, 200);
    }
    if (item.display == true) {
        $(".container").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
        setTimeout(function(){
            $(".content").empty();
            $(".header").empty();
        }, 200);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

function CloseMenu() {
    $.post('https://job_interact/escape');
    $(".container").fadeOut();
    setTimeout(function(){
        $(".content").empty();
        $(".header").empty();
    }, 200);
}

function MapToFirstUpper(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function JobInteract(type, name, index) {
    console.log(type)
    if (type == 'confirm') {
        $.post('https://job_interact/job_interact:confirm', JSON.stringify({name: name, index: index}));
    } else if (type == 'leave') {
        $.post('https://job_interact/job_interact:leave', JSON.stringify({name: name, index: index}));
    } else if (type == 'cancel') {
        $.post('https://job_interact/job-interact:cancel');
    } else if (type == 'rent') {
        $.post('https://job_interact/job_interact:rent', JSON.stringify({name: name}));
    } else if (type == 'unrent') {
        $.post('https://job_interact/job_interact:unrent', JSON.stringify({name: name}));
    }
}

window.addEventListener('message', function (event) {
    var data = event.data;
    
    if (data.display === true) {
        index = MapToFirstUpper(data.index)

        rent = ''
        if (data.rent === true) {
            rent = `<button class="button buttonEntered" onclick="JobInteract('rent', '${data.name}')">Thuê xe</button>`
        }

        unrent = ''
        if (data.unrent === true) {
            unrent = `<button class="button buttonEntered" onclick="JobInteract('unrent', '${data.name}')">Trả xe</button>`
        }

        apply = ''
        if (data.apply === true) {
            apply = `<button class="button buttonEntered" onclick="JobInteract('confirm', '${data.name}', '${data.index}')">Xin việc</button>`
        }

        leave = ''
        if (data.leave === true) {
            leave = `<button class="button buttonEntered" onclick="JobInteract('leave', '${data.name}', '${data.index}')">Nghỉ việc</button>`
        }

        $(".header").append(`
            <p>${index} Job > ${data.name}</p>
        `);
        $(".content").append(`
            <div class="banner">
                <div class="image" style="background-image: url(images/${data.name}.png)"></div>
                <div class="title">${data.name}</div>
                <div class="description">${data.description}</div>
            </div>
            <div class="label">
                <div class="label-text">${data.content}</div>
            </div>
            <div class="footer">
                <button class="button buttonCancel" onclick="JobInteract('cancel')">Hủy bỏ</button>
                ${unrent}
                ${rent}
                ${leave}
                ${apply}
            </div>
        `);
    }
    // if (data.buyed === true) {
    //     $(".header").append(`
    //         <p>${data.header}</p>
    //         <div class="close-tab" onclick="CloseMenu()">x</div>
    //     `);
    //     $(".content").append(`
    //         <div class="banner">
    //             <div class="image" style="background-image: url(images/LosSantosMap.png)"></div>
    //             <div class="title">${data.title}</div>
    //             <div class="description">${data.description}</div>
    //         </div>
    //         <div class="label">
    //             <div class="label-text">${data.content}</div>
    //         </div>
    //         <div class="footer">
    //             <button class="button buttonEntered" onclick="CloseMenu()">${data.primaryButton}</button>
    //         </div>
    //     `);
    // }
});