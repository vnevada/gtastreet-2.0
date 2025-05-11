let ticket = {
    target: -1,
    type: '',
    create: false,
    done: false,
}

document.addEventListener('DOMContentLoaded', function () {
    $(".container").hide();
});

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

function numberWithCommas(x) {
    var parts = x.toString().split(".");
    parts[0] = parts[0].replace(/\B(?=(\d{3})+(?!\d))/g, ",");
    return parts.join(".");
}

window.addEventListener("input", function() {
    let value = document.getElementById("price").value
    if (value.indexOf("$") == -1 && value.length == 1) {
        document.getElementById("price").value = '$' + value
    } else {
        // document.getElementById("price").value = value
    }
})

document.onkeydown = function (e) {
    if (e.key == 'Enter') {
        console.log(ticket.done)
        if (ticket.done == true) {
            DoneTicket()
        } else {
            if (ticket.create == true) {
                SendTicket()
            } else {
                ComfirmTicket()
            }
        }

    
    } else if (e.key == 'Escape') {
        if (ticket.done == true) {
            CloseMenu()
        } else {
            if (ticket.create == true) {
                CloseMenu()
            } else {
                CancelTicket()
            }
        }
    }
}

function DoneTicket() {
    let data = {}
    data.attime = document.getElementById("attime").value 
    data.officer = document.getElementById("officer").value 
    data.badgenum = document.getElementById("badgenum").value 
    data.zone = document.getElementById("zone").value 
    data.divisionNum = document.getElementById("divisionNum").value 
    data.city = document.getElementById("city").value 

    data.violator = document.getElementById('violator').value
    data.eyesColor = document.getElementById('eyesColor').value
    data.height = document.getElementById('height').value
    data.dateofbirth = document.getElementById('dateofbirth').value
    data.age = document.getElementById('age').value
    data.sex = document.getElementById('sex').value
    data.content = document.getElementById('content').value
    data.price = document.getElementById('price').value
    data.signature = document.getElementById('signature').value
    data.violatorSignature = document.getElementById('violatorSignature').value
    $.post('https://advanced_ticket/done-ticket', JSON.stringify({type: ticket.type, target: ticket.target, data: data}));
}

function ComfirmTicket() {
    let data = {}
    data.attime = document.getElementById("attime").value 
    data.officer = document.getElementById("officer").value 
    data.badgenum = document.getElementById("badgenum").value 
    data.zone = document.getElementById("zone").value 
    data.divisionNum = document.getElementById("divisionNum").value 
    data.city = document.getElementById("city").value 

    data.violator = document.getElementById('violator').value
    data.eyesColor = document.getElementById('eyesColor').value
    data.height = document.getElementById('height').value
    data.dateofbirth = document.getElementById('dateofbirth').value
    data.age = document.getElementById('age').value
    data.sex = document.getElementById('sex').value
    data.content = document.getElementById('content').value
    data.price = document.getElementById('price').value
    data.signature = document.getElementById('signature').value
    data.violatorSignature = document.getElementById('violatorSignature').value
    $.post('https://advanced_ticket/confirm-ticket', JSON.stringify({type: ticket.type, target: ticket.target, data: data}));
}

function SendTicket() {
    if (ticket.type == 'vehicle') {
        let data = {}
        data.attime = document.getElementById("attime").value 
        data.officer = document.getElementById("officer").value 
        data.badgenum = document.getElementById("badgenum").value 
        data.zone = document.getElementById("zone").value 
        data.divisionNum = document.getElementById("divisionNum").value 
        data.city = document.getElementById("city").value 

        data.plate = document.getElementById("plate").value
        data.vcolor = document.getElementById("vcolor").value
        data.vstatus = document.getElementById("vstatus").value
        data.vcontent = document.getElementById("vcontent").value
        data.price = document.getElementById("price").value
        data.signature = document.getElementById("signature").value
        $.post('https://advanced_ticket/complete-ticket', JSON.stringify({type: ticket.type, target: ticket.target, data: data}));

    } else if (ticket.type == 'ped') {
        let data = {}
        data.attime = document.getElementById("attime").value 
        data.officer = document.getElementById("officer").value 
        data.badgenum = document.getElementById("badgenum").value 
        data.zone = document.getElementById("zone").value 
        data.divisionNum = document.getElementById("divisionNum").value 
        data.city = document.getElementById("city").value 

        data.violator = document.getElementById('violator').value
        data.eyesColor = document.getElementById('eyesColor').value
        data.height = document.getElementById('height').value
        data.dateofbirth = document.getElementById('dateofbirth').value
        data.age = document.getElementById('age').value
        data.sex = document.getElementById('sex').value
        data.content = document.getElementById('content').value
        data.price = document.getElementById('price').value
        data.signature = document.getElementById('signature').value
        $.post('https://advanced_ticket/complete-ticket', JSON.stringify({type: ticket.type, target: ticket.target, data: data}));
    }
}

function CloseMenu() {
    $.post('https://advanced_ticket/close-menu');
}

function CancelTicket() {
    $.post('https://advanced_ticket/cancel-ticket');
}

window.addEventListener('message', function (event) {
    var data = event.data;

    if (data.display == true) {

        if (data.create == true) {
            ticket.type = data.type
            ticket.create = data.create
            ticket.target = data.target

            let content = ``
            if (data.type == 'vehicle') { content = `
                <input class="ticket plate" type="text" id="plate" name="name" maxlength="30" placeholder="${data.vehicle.plate}"/>
                <input class="ticket vcolor" type="text" id="vcolor" name="name" maxlength="9" placeholder="Đỏ, trắng..."/>
                <input class="ticket vstatus" type="text" id="vstatus" name="name" maxlength="18" placeholder="Hư hại, bình th..."/>
                <textarea class="ticket vcontent" name="textarea" id='vcontent' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm"></textarea>
                <input class="ticket price" type="text" id="price" name="name" maxlength="10" placeholder="$999"/>

                <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature"></textarea>`
            } else if (data.type == 'ped') { content = `
                <input class="ticket violator" type="text" id="violator" name="name" maxlength="64" placeholder="Adrian Houston"/>
                <input class="ticket eyesColor" type="text" id="eyesColor" name="name" maxlength="8" placeholder="Nâu, đen..."/>
                <input class="ticket height" type="text" id="height" name="name" maxlength="5" placeholder="160cm"/>
                <input class="ticket dateofbirth" type="text" id="dateofbirth" name="name" maxlength="10" placeholder="27/10/1998"/>
                <input class="ticket age" type="number" id="age" name="name" maxlength="3" placeholder="29"/>
                <input class="ticket sex" type="text" id="sex" name="name" maxlength="2" placeholder="M/F"/>
                <textarea class="ticket content" name="textarea" id='content' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm"></textarea>
                <input class="ticket price" type="text" id="price" name="name" maxlength="100" placeholder="$999"/>

                <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature"></textarea>

                <textarea class="ticket violatorSignature" name="textarea" id='violatorSignature' rows="1" cols="1" maxlength="295" placeholder="Signature" disabled></textarea>`
            }

            $(".ticket").empty()
            $(".ticket").append(`
                <input class="ticket attime" type="text" id="attime" name="name" maxlength="21" value="${data.attime}" disabled/>

                <input class="ticket officer" type="text" id="officer" name="name" maxlength="21" placeholder="Ghi tên Officer"/>
                <input class="ticket badgenum" type="text" id="badgenum" name="name" maxlength="6" placeholder="000000"/>
                <textarea class="ticket zone" name="textarea" id='zone' rows="3" cols="1" maxlength="53" placeholder="Ghi tên khu vực xử lý"></textarea>
                <input class="ticket divisionNum" type="text" id="divisionNum" name="name" maxlength="8" placeholder="00000000"/>
                <input class="ticket city" type="text" id="city" name="name" maxlength="10" placeholder="Los Santos"/>
                ${content}
                <img src="${data.type}.png">
            `)
        } else {
            if (data.done == true) {
                ticket.type = data.type
                ticket.target = data.target
                ticket.violatorName = data.violator
                ticket.done = data.done

                $(".ticket").empty()
                $(".ticket").append(`
                    <input class="ticket attime" type="text" id="attime" name="name" maxlength="21" value="${data.attime}" disabled/>

                    <input class="ticket officer" type="text" id="officer" name="name" maxlength="21" placeholder="Ghi tên Officer" disabled/>
                    <input class="ticket badgenum" type="text" id="badgenum" name="name" maxlength="6" placeholder="000000" disabled/>
                    <textarea class="ticket zone" name="textarea" id='zone' rows="3" cols="1" maxlength="53" placeholder="Ghi tên khu vực xử lý" disabled></textarea>
                    <input class="ticket divisionNum" type="text" id="divisionNum" name="name" maxlength="8" placeholder="00000000" disabled/>
                    <input class="ticket city" type="text" id="city" name="name" maxlength="10" placeholder="Los Santos" disabled/>
                    
                    <input class="ticket violator" type="text" id="violator" name="name" maxlength="64" placeholder="Adrian Houston" disabled/>
                    <input class="ticket eyesColor" type="text" id="eyesColor" name="name" maxlength="8" placeholder="Nâu, đen..." disabled/>
                    <input class="ticket height" type="text" id="height" name="name" maxlength="5" placeholder="160cm" disabled/>
                    <input class="ticket dateofbirth" type="text" id="dateofbirth" name="name" maxlength="10" placeholder="27/10/1998" disabled/>
                    <input class="ticket age" type="number" id="age" name="name" maxlength="3" placeholder="29" disabled/>
                    <input class="ticket sex" type="text" id="sex" name="name" maxlength="2" placeholder="M/F" disabled/>
                    <textarea class="ticket content" name="textarea" id='content' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm" disabled></textarea>
                    <input class="ticket price" type="text" id="price" name="name" maxlength="100" placeholder="$999" disabled/>

                    <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature" disabled></textarea>

                    <textarea class="ticket violatorSignature" name="textarea" id='violatorSignature' rows="1" cols="1" maxlength="295" placeholder="Signature" disabled></textarea>

                    <img src="ped.png">
                `)
                document.getElementById("officer").value = data.data.officer 
                document.getElementById("badgenum").value = data.data.badgenum 
                document.getElementById("zone").value = data.data.zone 
                document.getElementById("divisionNum").value = data.data.divisionNum 
                document.getElementById("city").value = data.data.city 

                document.getElementById('violator').value = data.data.violator
                document.getElementById('eyesColor').value = data.data.eyesColor
                document.getElementById('height').value = data.data.height
                document.getElementById('dateofbirth').value = data.data.dateofbirth
                document.getElementById('age').value = data.data.age
                document.getElementById('sex').value = data.data.sex
                document.getElementById('content').value = data.data.content
                document.getElementById('price').value = data.data.price
                document.getElementById('signature').value = data.data.signature
                document.getElementById('violatorSignature').value = data.data.violatorSignature

            } else {
                ticket.type = data.type
                ticket.target = data.target

                $(".ticket").empty()
                $(".ticket").append(`
                    <input class="ticket attime" type="text" id="attime" name="name" maxlength="21" value="${data.attime}" disabled/>

                    <input class="ticket officer" type="text" id="officer" name="name" maxlength="21" placeholder="Ghi tên Officer" disabled/>
                    <input class="ticket badgenum" type="text" id="badgenum" name="name" maxlength="6" placeholder="000000" disabled/>
                    <textarea class="ticket zone" name="textarea" id='zone' rows="3" cols="1" maxlength="53" placeholder="Ghi tên khu vực xử lý" disabled></textarea>
                    <input class="ticket divisionNum" type="text" id="divisionNum" name="name" maxlength="8" placeholder="00000000" disabled/>
                    <input class="ticket city" type="text" id="city" name="name" maxlength="10" placeholder="Los Santos" disabled/>
                    
                    <input class="ticket violator" type="text" id="violator" name="name" maxlength="64" placeholder="Adrian Houston" disabled/>
                    <input class="ticket eyesColor" type="text" id="eyesColor" name="name" maxlength="8" placeholder="Nâu, đen..." disabled/>
                    <input class="ticket height" type="text" id="height" name="name" maxlength="5" placeholder="160cm" disabled/>
                    <input class="ticket dateofbirth" type="text" id="dateofbirth" name="name" maxlength="10" placeholder="27/10/1998" disabled/>
                    <input class="ticket age" type="number" id="age" name="name" maxlength="3" placeholder="29" disabled/>
                    <input class="ticket sex" type="text" id="sex" name="name" maxlength="2" placeholder="M/F" disabled/>
                    <textarea class="ticket content" name="textarea" id='content' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm" disabled></textarea>
                    <input class="ticket price" type="text" id="price" name="name" maxlength="100" placeholder="$999" disabled/>

                    <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature" disabled></textarea>

                    <textarea class="ticket violatorSignature" name="textarea" id='violatorSignature' rows="1" cols="1" maxlength="295" placeholder="Signature"></textarea>

                    <img src="ped.png">
                `)
                document.getElementById("officer").value = data.data.officer 
                document.getElementById("badgenum").value = data.data.badgenum 
                document.getElementById("zone").value = data.data.zone 
                document.getElementById("divisionNum").value = data.data.divisionNum 
                document.getElementById("city").value = data.data.city 

                document.getElementById('violator').value = data.data.violator
                document.getElementById('eyesColor').value = data.data.eyesColor
                document.getElementById('height').value = data.data.height
                document.getElementById('dateofbirth').value = data.data.dateofbirth
                document.getElementById('age').value = data.data.age
                document.getElementById('sex').value = data.data.sex
                document.getElementById('content').value = data.data.content
                document.getElementById('price').value = data.data.price
                document.getElementById('signature').value = data.data.signature
            }
        }
    }

    if (data.view == true) {

        let content = ``
        if (data.type == 'vehicle') { console.log(data.plate)
            content = `
            <input class="ticket plate" type="text" id="plate" name="name" maxlength="30" placeholder="${data.plate}"/>
            <input class="ticket vcolor" type="text" id="vcolor" name="name" maxlength="9" placeholder="Đỏ, trắng..."/>
            <input class="ticket vstatus" type="text" id="vstatus" name="name" maxlength="18" placeholder="Hư hại, bình th..."/>
            <textarea class="ticket vcontent" name="textarea" id='vcontent' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm"></textarea>
            <input class="ticket price" type="text" id="price" name="name" maxlength="10" placeholder="$999"/>

            <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature"></textarea>`
        } else if (data.type == 'ped') { content = `
            <input class="ticket violator" type="text" id="violator" name="name" maxlength="64" placeholder="Adrian Houston"/>
            <input class="ticket eyesColor" type="text" id="eyesColor" name="name" maxlength="8" placeholder="Nâu, đen..."/>
            <input class="ticket height" type="text" id="height" name="name" maxlength="5" placeholder="160cm"/>
            <input class="ticket dateofbirth" type="text" id="dateofbirth" name="name" maxlength="10" placeholder="27/10/1998"/>
            <input class="ticket age" type="number" id="age" name="name" maxlength="3" placeholder="29"/>
            <input class="ticket sex" type="text" id="sex" name="name" maxlength="2" placeholder="M/F"/>
            <textarea class="ticket content" name="textarea" id='content' rows="3" cols="1" maxlength="295" placeholder="Nội dung vi phạm"></textarea>
            <input class="ticket price" type="text" id="price" name="name" maxlength="100" placeholder="$999"/>

            <textarea class="ticket signature" name="textarea" id='signature' rows="3" cols="1" maxlength="295" placeholder="Signature"></textarea>

            <textarea class="ticket violatorSignature" name="textarea" id='violatorSignature' rows="1" cols="1" maxlength="295" placeholder="Signature" disabled></textarea>`
        }
        
        $(".ticket").empty()
        $(".ticket").append(`
            <input class="ticket attime" type="text" id="attime" name="name" maxlength="21" value="${data.attime}" disabled/>

            <input class="ticket officer" type="text" id="officer" name="name" maxlength="21" placeholder="Ghi tên Officer" disabled/>
            <input class="ticket badgenum" type="text" id="badgenum" name="name" maxlength="6" placeholder="000000" disabled/>
            <textarea class="ticket zone" name="textarea" id='zone' rows="3" cols="1" maxlength="53" placeholder="Ghi tên khu vực xử lý" disabled></textarea>
            <input class="ticket divisionNum" type="text" id="divisionNum" name="name" maxlength="8" placeholder="00000000" disabled/>
            <input class="ticket city" type="text" id="city" name="name" maxlength="10" placeholder="Los Santos" disabled/>
            
            ${content}
            <img src="${data.type}.png">
        `)

        if (data.type == 'vehicle') {
            document.getElementById("officer").value = data.data.data.officer 
            document.getElementById("badgenum").value = data.data.data.badgenum 
            document.getElementById("zone").value = data.data.data.zone 
            document.getElementById("divisionNum").value = data.data.data.divisionNum 
            document.getElementById("city").value = data.data.data.city 

            document.getElementById('plate').value = data.data.data.plate
            document.getElementById('vcolor').value = data.data.data.vcolor
            document.getElementById('vstatus').value = data.data.data.vstatus
            document.getElementById('vcontent').value = data.data.data.vcontent
            document.getElementById('price').value = data.data.data.price
            document.getElementById('signature').value = data.data.data.signature
        } else if (data.type == 'ped') {
            document.getElementById("officer").value = data.data.officer 
            document.getElementById("badgenum").value = data.data.badgenum 
            document.getElementById("zone").value = data.data.zone 
            document.getElementById("divisionNum").value = data.data.divisionNum 
            document.getElementById("city").value = data.data.city 
            
            document.getElementById('violator').value = data.data.violator
            document.getElementById('eyesColor').value = data.data.eyesColor
            document.getElementById('height').value = data.data.height
            document.getElementById('dateofbirth').value = data.data.dateofbirth
            document.getElementById('age').value = data.data.age
            document.getElementById('sex').value = data.data.sex
            document.getElementById('content').value = data.data.content
            document.getElementById('price').value = data.data.price
            document.getElementById('signature').value = data.data.signature
            document.getElementById('violatorSignature').value = data.data.violatorSignature
        }
    }
});