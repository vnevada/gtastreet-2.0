let ResourceName = 'trucker'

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
    $.post('https://vFishing/CloseMenu');
    $(".container").hide();
    $('.header').empty()
    $('.content').empty()
    $('.footer').empty()
}

function FindCoords(x, y, z) {
    $.post(`https://vFishing/fishing-find-coords`, JSON.stringify({x: x, y: y, z: z}));
}

function SellAllFish(type, id, inBoat) {
    $('.footer').empty()
    $.post(`https://vFishing/fishing-sell-all-fish`, JSON.stringify({type: type, id: id, inBoat: inBoat}));
}

function SellFish(amount, type, id, name, tag, price, inBoat) {
    $('.footer').empty()
    $.post(`https://vFishing/fishing-sell-fish`, JSON.stringify({amount: amount, type: type, id: id, name: name, tag: tag, price: price, inBoat: inBoat}));
}

function SelectListMenu(type, id, inBoat) {
    $('.footer').empty()
    $.post(`https://vFishing/fishing-selected-type`, JSON.stringify({type: type, id: id, inBoat: inBoat}));
}

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        if (data.type == 'casual') {
            if (data.nav == true) {
                let menu = {
                    casual: ``,
                    mid: ``,
                    top: ``,
                    count: 0,
                }
                if (data.casual == 1) { menu.count ++, menu.casual = `<a class="active">Casual</a>` }
                if (data.mid == 1)    { menu.count ++, menu.mid = `<a class="unactive" onclick="SelectListMenu('mid', '${data.id}', ${data.inBoat})">Mid</a>` }
                if (data.top == 1)    { menu.count ++, menu.top = `<a class="unactive" onclick="SelectListMenu('top', '${data.id}', ${data.inBoat})">Top</a>` }
                
                if (menu.count > 1) {
                    $(".listmenu").empty()
                    $(".listmenu").append(`
                        ${menu.casual}
                        ${menu.mid}
                        ${menu.top}
                    `)
                }
                $('.header').empty(``)
                $('.header').append(`<p>Sell Fish #${data.id} - Casual Fish</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Tên cá</th>
                                <th>Giá</th>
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
                            <div class="message-text">Bạn không có cá mà địa điểm này cần thu mua</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    let button = `<td>Bạn có ${data.current} con</td>`
                    if (data.inBoat == false) {
                        button = `
                        <td>
                            <button class="button buttonEntered" onclick="SellFish('1', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán 1 con</button>
                            <button class="button buttonEntered" onclick="SellFish('${data.current}', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán ${data.current} con</button>
                        </td>`
                    }
                    $("#nav").append(`
                        <tr>
                            <td>${data.name}</td>
                            <td>$${data.price}/1 con</td>
                            ${button}
                        </tr>
                    `)
                }
                console.log('sell all 1', data.sellAll)
                if(data.sellAll == true) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonRemove" onclick="SellAllFish('${data.type}', '${data.id}', ${data.inBoat})">Bán tất cả Casual</button></td>
                    `)
                } else if(data.sellAll == false) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonCancel">Bán tất cả</button></td>
                    `)
                }
            }
        }

        if (data.type == 'mid') {
            if (data.nav == true) {
                let menu = {
                    casual: ``,
                    mid: ``,
                    top: ``,
                    count: 0,
                }
                if (data.casual == 1) { menu.count ++, menu.casual = `<a class="unactive" onclick="SelectListMenu('casual', '${data.id}', ${data.inBoat})">Casual</a>` }
                if (data.mid == 1)    { menu.count ++, menu.mid = `<a class="active">Mid</a>` }
                if (data.top == 1)    { menu.count ++, menu.top = `<a class="unactive" onclick="SelectListMenu('top', '${data.id}', ${data.inBoat})">Top</a>` }
                
                if (menu.count > 1) {
                    $(".listmenu").empty()
                    $(".listmenu").append(`
                        ${menu.casual}
                        ${menu.mid}
                        ${menu.top}
                    `)
                }

                $('.header').empty(``)
                $('.header').append(`<p>Sell Fish #${data.id} - Mid Fish</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Tên cá</th>
                                <th>Giá</th>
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
                            <div class="message-text">Bạn không có cá mà địa điểm này cần thu mua</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    let button = `<td>Bạn có ${data.current} con</td>`
                    if (data.inBoat == false) {
                        button = `
                        <td>
                            <button class="button buttonEntered" onclick="SellFish('1', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán 1 con</button>
                            <button class="button buttonEntered" onclick="SellFish('${data.current}', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán ${data.current} con</button>
                        </td>`
                    }
                    $("#nav").append(`
                        <tr>
                            <td>${data.name}</td>
                            <td>$${data.price}/1 con</td>
                            ${button}
                        </tr>
                    `)
                }
                console.log('sell all 2', data.sellAll)
                if(data.sellAll == true) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonRemove" onclick="SellAllFish('${data.type}', '${data.id}', ${data.inBoat})">Bán tất cả Mid</button></td>
                    `)
                } else if(data.sellAll == false) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonCancel">Bán tất cả</button></td>
                    `)
                }
            }
        }

        if (data.type == 'top') {
            if (data.nav == true) {
                let menu = {
                    casual: ``,
                    mid: ``,
                    top: ``,
                    count: 0,
                }
                if (data.casual == 1) { menu.count ++, menu.casual = `<a class="unactive" onclick="SelectListMenu('casual', '${data.id}', ${data.inBoat})">Casual</a>` }
                if (data.mid == 1)    { menu.count ++, menu.mid = `<a class="unactive" onclick="SelectListMenu('mid', '${data.id}', ${data.inBoat})">Mid</a>` }
                if (data.top == 1)    { menu.count ++, menu.top = `<a class="active">Top</a>` }
                
                if (menu.count > 1) {
                    $(".listmenu").empty()
                    $(".listmenu").append(`
                        ${menu.casual}
                        ${menu.mid}
                        ${menu.top}
                    `)
                }

                $('.header').empty(``)
                $('.header').append(`<p>Sell Fish #${data.id} - Top Fish</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Tên cá</th>
                                <th>Giá</th>
                                <th>Thao tác</th>
                            </tr>
                        </table>
                    </div>
                `)
            } else {
                console.log('debug', data.unknown)

                if (data.unknown == true) {
                    $(".main-bg").empty()
                    $(".main-bg").append(`
                        <div class="message">
                            <div class="message-text">Bạn không có cá mà địa điểm này cần thu mua</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    let button = `<td>Bạn có ${data.current} con</td>`
                    if (data.inBoat == false) {
                        button = `
                        <td>
                            <button class="button buttonEntered" onclick="SellFish('1', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán 1 con</button>
                            <button class="button buttonEntered" onclick="SellFish('${data.current}', '${data.type}', '${data.id}', '${data.name}', '${data.tag}', '${data.price}', ${data.inBoat})">Bán ${data.current} con</button>
                        </td>`
                    }
                    $("#nav").append(`
                        <tr>
                            <td>${data.name}</td>
                            <td>$${data.price}/1 con</td>
                            ${button}
                        </tr>
                    `)
                }
                console.log('sell all', data.sellAll)
                if(data.sellAll == true) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonRemove" onclick="SellAllFish('${data.type}', '${data.id}', ${data.inBoat})">Bán tất cả Top</button></td>
                    `)
                } else if(data.sellAll == false) {
                    $('.footer').empty()
                    $('.footer').append(`
                        <button class="button buttonCancel">Bán tất cả</button></td>
                    `)
                }
            }
        }

        if (data.type == 'find') {
            if (data.nav == true) {
                $('.header').empty(``)
                $('.header').append(`<p>Tìm kiếm địa điểm bán cá</p>`)
                $(".main-bg").empty()
                $(".main-bg").append(`
                    <div class="content">
                        <table id="nav">
                            <tr>
                                <th>Địa điểm</th>
                                <th>Đang thu mua loại cá</th>
                                <th>Thao tác</th>
                            </tr>
                        </table>
                    </div>
                `)
                $('.footer').empty()
                $('.footer').append(`
                    <a>Hiện tại có ${data.count} địa điểm bán cá.</a>
                `)
            } else {
                if (data.unknown == true) {
                    $(".main-bg").empty()
                    $(".main-bg").append(`
                        <div class="message">
                            <div class="message-text">Hiện tại không có địa điểm bán cá nào cả.</div>
                        </div>
                    `);
                }
                if (data.unknown == false) {
                    
                    let fish = {
                        casual: '',
                        mid: '',
                        top: ''
                    }
                    if (data.Casual == 1) {fish.casual = 'Casual'} 
                    if (data.Mid == 1) { 
                        if (fish.casual !== '') {fish.mid = ', Mid'} 
                        else {fish.mid = 'Mid'}
                    }
                    if (data.Top == 1) { 
                        if (fish.mid !== '') {fish.top = ', Top'} 
                        else {fish.top = 'Top'}
                    }

                    $("#nav").append(`
                        <tr>
                            <td>${data.streetName} #${data.id}</td>
                            <td>${fish.casual}${fish.mid}${fish.top}</td>
                            <td>
                                <button class="button buttonEntered" onclick="FindCoords(${data.x}, ${data.y}, ${data.z})">Đánh dấu vị trí</button>
                            </td>
                        </tr>
                    `)
                }
            }
        }
    }
});