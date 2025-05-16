window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.clear == true) {
        $(".content").empty();
        $(".header").empty();

    }
    if (item.display == true) {
        $(".container").show();
    }
    if (item.display == false) {
        $(".container").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        $(".header").append(`
            <p>Camera Screenshot Control</p>
        `);

        $(".content").append(`
            <form>
                <label><KeyW> <KeyS> - Di chuyển về phía trước, sau</label>
                <label><KeyA> <KeyD> - Di chuyển về bên trái, bên phải</label>
                <label><KeyE> <KeyQ> - Xoay bên trái & bên phải</label>
                <label><KeyTop> <KeyDown> <KeyLeft> <KeyRight> - Xoay lên, xuống & nghiêng</label>
                <label><Key>PgUp</Key> <Key>PgDn</Key> - Di chuyển lên & xuống</label>
                <label><Key>L-ALT</Key> - Tắt/mở bảng hướng dẫn</label>
                <br>
            </form>
        `)
    }
});


