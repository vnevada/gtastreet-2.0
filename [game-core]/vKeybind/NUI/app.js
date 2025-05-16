window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
        $(".header").empty();

    }
    if (item.display == true) {
        $(".container").fadeIn(100);
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

// display 
// RangeVehicle
// InVehicle
// VehicleLock - VehicleEngine - VehicleSeatbelt

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        // console.log(data.RangeVehicle, data.InVehicle, data.VehicleEngine, data.VehicleSeatbelt, data.VehicleLock)
        $(".container").empty()
        let lock = ``
        let engine = ``
        let seatbelt = ``

        
        if (data.RangeVehicle == true) {
            lock = `<div class="keybind M"><a>Khóa phương tiện</a></div>`
            if (data.VehicleLock == true) { lock = `<div class="keybind M"><a>Mở khóa phương tiện</a></div>` }
        }

        if (data.InVehicle == true) {
            if (data.InVehicle == true) {
                engine = `<div class="keybind ArrowUp"><a>Mở động cơ</a></div>`
                if (data.VehicleEngine == true) { engine = `<div class="keybind ArrowUp"><a>Tắt động cơ</a></div>` }

                seatbelt = `<div class="keybind B"><a>Thắt dây an toàn</a></div>`
                if (data.VehicleSeatbelt == true) { seatbelt = `<div class="keybind B"><a>Tháo dây an toàn</a></div>` }

                lock = `<div class="keybind M"><a>Khóa phương tiện</a></div>`
                if (data.VehicleLock == true) { lock = `<div class="keybind M"><a>Mở khóa phương tiện</a></div>` }
            }
        }

        $(".container").append(`
            <div class="main">
                <div class="keybind F1"><a>Mở điện thoại</a></div>
                <div class="keybind F2"><a>Mở túi đồ</a></div>
                ${lock}
                ${engine}
                ${seatbelt}
                <div class="keybind help"><a>/help để xem trợ giúp</a></div>
                <div class="keybind Hide"><a>/caidat để tắt hướng dẫn</a></div>
            </div>
        `)
    }
});


