window.addEventListener('message', function (event) {
    var item = event.data;
    if (item.display == true) {
        $(".root").show();
    }
    if (item.display == false) {
        $(".root").fadeOut(100);
    }
});

document.addEventListener('DOMContentLoaded', function () {
    $(".root").show();
});


function CloseMenu() {
    $.post('https://vteam_hud/escape');
    $(".root").fadeOut();
}

window.addEventListener('message', function (event) {
    var data = event.data;
    $(".root").empty();

    if (data.display === true & data.state === 'onfoot') {
        var hunger = data.status.hunger * 0.3
        var thirsty = data.status.thirsty * 0.3
        var money = data.status.money

        var voice = 'Bình thường'
        if (data.status.voice === 'Whisper')  { voice = 'Nói nhỏ' }
        if (data.status.voice === 'Shouting') { voice = 'Nói to'  }
        if (data.status.voice === 'Megaphone') { voice = 'Megaphone'  }

        var talking = '#d1d1d1ea'
        if (data.status.talking === 1) { talking = '#82c493'}
        
        $('.root').append(`
            <div class="hud-tab-1" style="padding-top: 4.2rem;">
                <div class="voice"> 
                    <bg style="background-color: rgb(51, 51, 51);"></bg>
                    <span style="color: ${talking};"></span><text>${voice}</text>
                </div>
            </div>

            <div class="hud-tab-2" style="padding-top: 6.3rem;">            
                <span class="hunger">
                    <div class="hunger-value" style="width: ${hunger}px"></div>
                    <icon></icon>
                </span>
                <span class="thirsty">
                    <div class="thirsty-value" style="width: ${thirsty}px"></div>
                    <icon></icon>
                </span>

                <div class="money"> 
                    <bg style="background-color: rgb(70, 128, 55);"></bg>
                    <span></span><text>${money}</text>
                </div>

            </div>
        `)
    }

    if (data.display === true & data.state === 'vehicle') {
        var hunger = data.status.hunger * 0.3
        var thirsty = data.status.thirsty * 0.3
        var money = data.status.money

        var vehicleFuel = data.vehicle.fuel * 0.3

        var fuelStatus = '#d1d1d1ea'

        if (data.vehicle.fuel < 50) { fuelStatus = '#d9b959' }
        if (data.vehicle.fuel < 25) { fuelStatus = '#b53e31' }

        var voice = 'Bình thường'
        if (data.status.voice === 'Whisper')  { voice = 'Nói nhỏ' }
        if (data.status.voice === 'Shouting') { voice = 'Nói to'  }
        if (data.status.voice === 'Megaphone') { voice = 'Megaphone'  }


        var talking = '#d1d1d1ea'
        if (data.status.talking === 1) { talking = '#82c493'}

        var seatbelt = '#db3d28cc'
        if (data.vehicle.seatbelt == true) { seatbelt = '#598f5f'}
        
        $('.root').append(`
            <div class="hud-tab-1">
                <div class="voice"> 
                    <bg style="background-color: rgb(51, 51, 51);"></bg>
                    <span style="color: ${talking};"></span><text>${voice}</text>
                </div>
            </div>

            <div class="hud-tab-2">            
                <span class="hunger">
                    <div class="hunger-value" style="width: ${hunger}px"></div>
                    <icon></icon>
                </span>
                <span class="thirsty">
                    <div class="thirsty-value" style="width: ${thirsty}px"></div>
                    <icon></icon>
                </span>

                <div class="money"> 
                    <bg style="background-color: rgb(70, 128, 55);"></bg>
                    <span></span><text>${money}</text>
                </div>

            </div>

            <div class="hud-tab-3">
                <div class="vehicle"> 
                    <fuel>
                        <bg></bg>
                        <div class="fuel-value", style="width: ${vehicleFuel}px"></div>
                        <icon style="color: ${fuelStatus}"></icon>
                    </fuel>
                </div>
                <div class="seatbelt"> 
                    <seatbelt>
                        <bg></bg>
                        <icon style="color: ${seatbelt}"></icon>
                    </seatbelt>
                </div>
                <div class="speedo"> 
                    <mph></mph><text>${data.vehicle.mph}</text>
                    <mileage><bg></bg></mileage><text2>${data.vehicle.mileage}</text2>
                </div>
            </div>

            <div class="hud-tab-4">
                <div class="street"> 
                    <angle></angle><text>${data.gps.direction}</text>
                    <current><bg></bg></current><text2>${data.gps.location}</text2>

                </div>
            </div>

        `)
    }
});