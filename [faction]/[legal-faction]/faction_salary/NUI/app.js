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

window.addEventListener("input", function(e) {

    if (e.target.name == 'salaryPrice') {
        let value = e.target.value;
        value = value.replace(/[^0-9]/g, "")

        e.target.value = parseInt(value).toLocaleString("en-US");
    } else if (e.target.name == 'hourMin') {
        let value = e.target.value;
        value = value.replace(/[^0-9]/g, "")
        e.target.value = value
    }
});

document.addEventListener("keyup", (event) => {
    console.log(event.keyCode)
    if (event.isComposing) {
        return;
    }

    if (event.key === 'Escape') {
        $.post(`https://faction_salary/exit-panel`);
    }
});

function SelectMenu(type) {
    $.post('https://faction_salary/select-menu', JSON.stringify({type: type}));
}

function UpdateSalary() {
    let salary = {
        faction: document.getElementById('faction').value,
        nextpay: document.getElementById('nextPayday').value,
        hour   : document.getElementById('hourMin').value,
        salary : document.getElementById('salaryPrice').value,
    }

    $.post('https://faction_salary/update-salary', JSON.stringify({salary: salary}));
}

function TakeSalary() {
    $.post('https://faction_salary/take-salary');
}

function UpdateListMenu(type, data, permission) {
    let item = {
        personal:   `class="inactive" onclick="SelectMenu('personal')"`,
        adjust:     `class="inactive" onclick="SelectMenu('adjust')"`,
        list:       `class="inactive" onclick="SelectMenu('list')"`,
    }

    if (type == 'personal')     { item.personal = `class="active"`}
    if (type == 'adjust')       { item.adjust = `class="active"`}
    if (type == 'list')         { item.list = `class="active"`}

    $(".content").empty()
    if (permission == true) {
        $(".content").append(`
            <div class="listmenu">
                <a ${item.personal}>    <i class="icon fa-solid fa-user"></i>Cá nhân</a>
                <a ${item.list}>        <i class="icon fa-solid fa-list"></i>Danh sách</a>
                <a ${item.adjust}>      <i class="icon fa-solid fa-user-tie"></i>Điều chỉnh</a>
            </div>
        `)
    } else {
        $(".content").append(`
            <div class="listmenu">
                <a ${item.personal}>    <i class="icon fa-solid fa-user"></i>Cá nhân</a>
                <a ${item.list}>        <i class="icon fa-solid fa-list"></i>Danh sách</a>
            </div>
        `)
    }
}

function SelectListMenu(type, data, permission) {
    if (type == 'list' && data.loadnav == true) {
        UpdateListMenu(type, data, permission)
    } else if (type == 'adjust' || type == 'personal') {
        UpdateListMenu(type, data, permission)
    }

    if (type == 'adjust') {
        $(".content").append(`
            <label for="faction-select">Tổ chức:
                <input class="user" type="text" id="faction" name="name" placeholder="LSPD, LSFD" required minlength="10" maxlength="30" size="10"></input>
            </label>

            <label for="faction-select">Ngày nhận lương cố định:
            <select name="faction-select" id="nextPayday">
                <option value="2">Thứ 2</option>
                <option value="3">Thứ 3</option>
                <option value="4">Thứ 4</option>
                <option value="5">Thứ 5</option>
                <option value="6">Thứ 6</option>
                <option value="7">Thứ 7</option>
                <option value="8">Chủ nhật</option>

            </select>
            </label>

            <div class="block">
                <label for="hourMin">Giờ tối thiểu:
                    <input type="text" id="hourMin" name="hourMin" required placeholder="1 = 1 giờ" minlength="10" maxlength="30" size="10"></input>
                </label>

                <label for="salaryPrice">Tiền lương/5 giờ:
                    <input type="text" id="salaryPrice" name="salaryPrice" required placeholder="500 = $500/giờ tối thiểu" minlength="10" maxlength="30" size="20"></input>
                </label>
            </div>

            <div class="footer">
                <button class="primary" onclick="UpdateSalary()">Thiết lập</button>
            </div>
        `)
    } else if (type == 'list') {

        if (data.loadnav == true) {
            $(".content").append(`
                <table class="salaryList" id="customers">
                    <tr>
                        <th>Faction</th>
                        <th>Ngày nhận</th>
                        <th>Giờ tối đa</th>
                        <th>Lương</th>
                    </tr>
                    <tr>
                        <td>${data.list.name}</td>
                        <td>${data.list.nextPay}</td>
                        <td>${data.list.hour} giờ</td>
                        <td>$${data.list.salary}</td>
                    </tr>
                </table>
            `)
        } else if (data.loadnav == false) {
            $("#customers").append(`
                <tr>
                    <td>${data.list.name}</td>
                    <td>${data.list.nextPay}</td>
                    <td>${data.list.hour} giờ</td>
                    <td>$${data.list.salary}</td>
                </tr>
            `)
        }
    } else if (type == 'personal') {

        console.log(data.personal.CanTake)
        let TakeSalary = `Thời gian nhận lương tiếp theo sẽ được nhận vào ngày ${data.personal.NextPayday}.`
        if (data.personal.CanTake == 'Đã nhận') {
            TakeSalary = `Bạn đã nhận lương của tuần này, have a nice day!`
            data.personal.CanTake = `<button class="primary DisableHover" style="opacity: 50%">Đã nhận</button>`
        }
        if (data.personal.CanTake == 'Chưa thể nhận') {data.personal.CanTake = `<button class="secondary DisableHover" >Chưa thể nhận</button>`}
        if (data.personal.CanTake == 'Nhận lương') {
            TakeSalary = `Bạn có thể nhận lương ngay bây giờ.`
            data.personal.CanTake = `<button class="primary" onclick="TakeSalary()">Nhận lương</button>`
        }
        
        $(".content").append(`
            <table id="customers">
                <tr>
                    <th>Họ & tên</th>
                    <th>Thời gian đã làm</th>
                    <th>Quy đổi thành lương</th>
                </tr>
                <tr>
                    <td>${data.personal.PlayerName}</td>
                    <td>${data.personal.DutyTime}</td>
                    <td>${data.personal.TotalSalary}</td>
                </tr>
            </table>
            <hr>
            <div style="text-align:center; font-size: 80%; padding-bottom: 0.5em;">${TakeSalary}</div>
            <div class="footer">
                ${data.personal.CanTake}
            </div>
        `)
    }
}

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

window.addEventListener('message', function (event) {
    var data = event.data;
    if (data.display === true) {
        SelectListMenu(data.type, data, data.permission)
    }
});