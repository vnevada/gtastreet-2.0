var Lang = []
var Houses = []
var RealEstates = []
var Themes = []
var SelectedTheme = null;
var SelectedGarageName = 'nogarage'
var SelectedThemeName = "noselected"
var DeletedWantedHouseHCode = null;
var OpenedReal = null;
var SelectedGarageTheme = null
var EditedSelectedTheme = null
var TypeExport = 'deposit';
var CurrentHouseId = 0;
var RentDay = 1;
var SelectedPlayer = null;
var houseSatinn = false;
var loadedCategory = null;
var SelectedPlayerIdentifier = null;
var MenuType = null;
var NewHouseSelectedHouseType = 'teleport';
var playerInEditor = false;
var AllPlayers = [];
var RealJob = null;
var RecentSalesData = [];
var SelectedGarageBox = null;
var varmi = null;
var ServerLangs = [];
var cacheObje = null;
var EditType = null;
var CurrentHouseCode = null;
var TypeChooseMenu = null;
var hesap = 0;
var ManagedHouse = [];
var ManagedHCode = null;
var EditedHouseHCode = null
var ServerPerms = [];
var OdemeTuru = 'bank';
var SelectedBuyHouseTheme = null;
var houseRentable = 0;
var HouseDiscount = 0;
var sozlesmeyiKabulEttiniz = false;
var Objects = [];
var DefaultStashDollar = 0;
var DailyPrice = 0;
var hCode = null;
var EditedRealEstate = null;
var ColorsBros = [];
var GarageActive = false 
var PaymentTypeV = 'buyAll';
var CurrentHousePrice = 0;
var CurrentOriginalPrice = 0;
var DoorCount = 1
var RentTempPrice = 0;
var RentTempOrgPrice = 0;
var FeatureX = [];
var HouseVehicles = [];
var CurrentOriginalRentPrice = 0;
var HarbiciOrjinalEvFiyat = 0;
var HarbiciOrjinalKiraFiyat = 0;
var CurrentDiscountRentPrice = 0;
var FeaturePrices = [];
var SelectedCoordInput = null
var ChooseType = 'buy';
var CurrentMenu = null;
var Players = []
var GarageThemes = []
var Metadata = false;
var EditedHouseType = null;
var Real = [];
var AkifUral = [];
var Zones = [];
var isAdaySelected = null;
var RealEstateEmployees = [];
var EditAddedNewDoorPut = null;
var AvailableDoorCount = 0;
var AvailableStashCount = 0;
var AllJobs = [];
var ReceivedHouse = [];
var ReceivedTheme = [];
var RealHouses = [];
var GarageAyar = false;
var AvailableStashWardrobes = 0;

window.addEventListener('message', function (event) {
    let e = event.data;
    switch (e.type) {
        case "openAdminPanel":
            $('#root').fadeOut(150);
            Houses = event.data.houses;
            RealEstates = event.data.RealEstates;
            Zones = event.data.zoneNames;
            Framework = event.data.framework
            ServerPerms = event.data.perms;
            Themes = event.data.themes;
            ServerLangs = event.data.langs;
            GarageAyar = event.data.garageset;
            Lang = event.data.Lang;
            Realestates = event.data.emlak;
            GarageThemes = event.data.garagethemes;
            OpenAdminPanel(Houses, Realestates);
            break; 
        case "s":
            playerInEditor = false;
            break;
        case "CloseEditor":
            $('#HouseEditMenu').fadeOut(150);
            break;
        case "openRealEstate":
            $('#root').fadeOut(150);
            Real = event.data.data;
            Lang = event.data.Lang;
            OpenedReal = Real.rcode;
            AllPlayers = event.data.allPlayers;
            RecentSalesData = Real.recentsales;
            RealHouses = event.data.houses;
            Framework = event.data.framework;
            RealEstateEmployees = event.data.employees;
            if(CurrentMenu === null){
                CurrentMenu = 'OverviewV';
            }
            OpenRealEstate(event.data);
            break;
        case "clearFeatures":
            $('#root').fadeOut(150);
            FeatureX = [];
            break;
        case "houseAdmin":
            $('.newhouse-container').fadeOut(100);
            break;
        case "closeHouseEditor":
            CloseHouseEditor();
            break;
        case "selectFurniture":
            $('#hidedItem').css("display", "flex");
            $('#hidedItem2').css("display", "flex");
            $('#selectFurniture').html(event.data.data);
            $('#selectFurniture2').html(event.data.data2);
            break;
        case "hideSelect":
            $('#hidedItem').hide();
            break;
        case "hideEditor":
            $('#showCloseDuzenle').hide();
            $('#hidedItem').hide();
            break;
        case "ShowEditorInfo":
            Lang = event.data.Lang; 
            $('.HouseObjectEditor').fadeIn(250);
            $('#RotateModeStr').html(event.data.mode);
            $('#moveObjectStr').html(Lang["moveObjectStr"]);
            $('#moveObjectDesc').html(Lang["moveObjectDesc"]);
            $('#placeOnGround').html(Lang["placeOnGround"]);
            $('#placedesc').html(Lang["placedesc"]);
            $('#delObject').html(Lang["delObject"]);
            $('#deldesc').html(Lang["deldesc"]);
            $('#rotObject').html(Lang["rotObject"]);
            $('#rotdesc').html(Lang["rotdesc"]);
            $('#savall').html(Lang["savall"]);
            $('#allch').html(Lang["allch"]);
            $('#closeMenu2').html(Lang["closeMenu2"]);
            $('#closedesc').html(Lang["closedesc"]);

            if(event.data.closeMenu){
                $('#editorClox').show();
                playerInEditor = false;
            } else {
                $('#editorClox').hide();
                playerInEditor = true;
            }

            if (event.data.removeMenu){
                $('#delobmenu').show();
            } else {
                $('#delobmenu').hide();
            }
            break;
        case "openManagement":
            $('#root').fadeOut(150);
            Lang = event.data.lang; 
            DefaultStashDollar = event.data.stashprice;
            ManagedHCode = event.data.house.hcode;
            ColorsBros = event.data.colors;
            OpenHouseManagement(event.data)
            break;
        case "showHouseInfo":
            if(event.data.hide === true){
                $('#NotMetadataInfo').fadeIn(150);
                $('#imbotext').html(event.data.text);
            } else {
                $('#NotMetadataInfo').fadeOut(150);
            }
            break;
        case "BuyOrRent":
            $('#root').fadeOut(150);
            ReceivedHouse = event.data.houseData
            Lang = event.data.lang
            ReceivedTheme = event.data.Theme;
            Metadata = event.data.metadata;
            RealJob = event.data.realjob;
            OpenBuyRentScreen(event.data);
            break;
        case "openHouseGarage":
            $('#root').fadeOut(150);
            $('.HouseGarageMenu').fadeIn(250);
            Lang = event.data.Lang;
            hCode = event.data.hcode;
            HouseVehicles = event.data.vehicles;
            OpenHouseGarage(event.data);
            break;
        case "SetCoord":
            $('#root').fadeOut(150);
            $('.newhouse-createhousescreen-container').fadeIn(200);
            $('.DoorCoordValue'+event.data.door).val(event.data.coord);
            break;
        case "ObjectUpdate":
            HouseObjects = event.data.objects;
            break;
        case "hideAccess":
            $('.AccessPage').fadeOut(200);
            break;
        case "sendRequest":
            Lang = event.data.Lang;
            Framework = event.data.framework;
            $('.AccessPage').fadeIn(250);
            $('#rejectstring').html(Lang["rejectstring"]);
            $('#acceptstring').html(Lang["acceptstring"]);
            let pimg = 'pimg/'+IdentifierConverter(event.data.reqcid);
            $('#requesterImage').attr('src', pimg);
            $('#reqname').html(event.data.reqname);
            $('.baytexter').html(event.data.text);
            break;
        case "SetValue":
            $('.newhouse-createhousescreen-container').fadeIn(200);
            $('#'+event.data.door+'Input').val(event.data.data)
            break;
        case "SetCoordNUI":
            $('.newhouse-createhousescreen-container').fadeIn(200);
            $(SelectedCoordInput).val(event.data.coord);
            break;
        case "SetEditValue":
            $('#NewEditHouseMenu').fadeIn(250);
            $('#'+EditAddedNewDoorPut).val(event.data.data);
            break;
        case "SetEditValue2":
            $('#CreateRealestate').fadeIn(250);
            $('#'+EditAddedNewDoorPut).val(event.data.data);
            break;
        case "ReloadZones":
            Zones = event.data.zones;
            break;
        case "OpenPhotoMenu":
            $('.InformationPhoto').fadeIn(250);
            $('#readyString').html(event.data.ready);
            $('#textvah').html(event.data.text);
            break;
        case "showRoot":
            $('#root').show();
            break;
        case "LoadImageResource":
            $('.InformationPhoto').hide();
            $('.newhouse-createhousescreen-container').fadeIn(200);
            $('.'+event.data.input).val(event.data.link);
            break;
        case "openHouseCreator":
            Themes = event.data.themes;
            Lang = event.data.Lang;
            GarageThemes = event.data.garagethemes;
            OpenHouseCreator();
            break;
        default: break;
    }
});

$(document).on('click', '.newhouse-createhouse-screen', function(){
    var houseHasGaragex = document.getElementsByClassName("houseHasGarage");
    var houseHasGarage = $(".houseHasGarage").prop("checked");
    DoorCount = 1;
    var houseHasAlarmSystemx = document.getElementsByClassName("houseHasAlarm");
    var houseHasAlarmSystem = houseHasAlarmSystemx.checked ? 'Selected': 'NoSelected';
    
    var houseHasFurnituresx = document.getElementsByClassName("houseHasFurnitures");
    var houseHasFurnitures = houseHasFurnituresx.checked ? 'Selected': 'NoSelected';
    
    var houseIsRentablex = document.getElementsByClassName("houseHasRentable");
    var houseIsRentable = houseIsRentablex.checked ? 'Selected': 'NoSelected';

    // İçi dolu olan inputları bul
    let houseName = $('.newhousename').filter(function() {
        return $(this).val().trim() !== '';
    }).first().val() || '';

    let housePrice = $('.newhouseprice').filter(function() {
        return $(this).val().trim() !== '';
    }).first().val() || '';

    let houseImg = $('.HouseImgMlo').filter(function() {
        return $(this).val().trim() !== '';
    }).first().val() || '';

    let houseDiscount = $('.newhousediscount').filter(function() {
        return $(this).val().trim() !== '';
    }).first().val() || '';

    let houseTheme = SelectedThemeName;


    if (houseName === '' || housePrice === '' || houseImg === '' || houseDiscount === '') {
        return;
    }

    $.post('https://0r_houses/NewHouseCreateHousing', JSON.stringify({
        hasGarage: houseHasGaragex,
        hasAlarm: houseHasAlarmSystem,
        hasFurnitures: houseHasFurnitures,
        hasRentable: houseIsRentable,
        name: houseName,
        price: housePrice, 
        img: houseImg,  
        type: NewHouseSelectedHouseType,
        discount: houseDiscount, 
        theme: houseTheme, 
        garage: SelectedGarageName
    }), function(cb){
        if (cb){
            $('.newhouse-createhousescreen-container').fadeOut(200);
            $('.newhousename').val("");
            $('.newhouseprice').val("");
            $('.HouseGarageCoord').val("");
            $('.door-list-item-right-input').val("");
            $('.HouseImgMlo').val("");
            $('.newhousediscount').val("");
            DoorCount = 1
            SelectedGarageName = 'nogarage';
            SelectedTheme = null;
            if(NewHouseSelectedHouseType !== 'teleport'){
                $('.newhousedoorlistx').html(`<div class="door-list-item">
                    <div class="door-list-item-left">
                        <span class="material-symbols-outlined">tag</span>
                    </div>
                    <div class="door-list-item-right">
                        <input id="1Input" class="door-list-item-right-input" placeholder="1. Enter Door">
                        <div data-door="1" class="SagSalim door-list-item-right-copyCoord">
                            <span class="material-symbols-outlined">
                                content_copy
                            </span>
                        </div>
                    </div>
                </div>`)
            } else {
                $('.newhousedoorlistx').html(`<div class="door-list-item">
                    <div class="door-list-item-left">
                        <span class="material-symbols-outlined">tag</span>
                    </div>
                    <div class="door-list-item-right">
                        <input class="DoorCoordValue1 door-list-item-right-input" placeholder="1. Enter Door">
                        <div data-door="1" class="SagSalim door-list-item-right-copyCoord">
                            <span class="material-symbols-outlined">
                                content_copy
                            </span>
                        </div>
                    </div>
                </div>`);
            }
        }
    });
});



OpenHouseGarage = function(data){
    $('#inveh').fadeOut(250);
    $('#houxname').html(data.name);
    $('#garagest').html(Lang["garage"]);
    $('#mnggarage').html(Lang["mnggarage"]);
    $('#close1').html(Lang["close"]);
    $('#enterGarageBro').html(Lang["enterGarageBro"]);
    $('.vehicleList').html("");
    LoadHouseVehicles(data.vehicles, data.accesstyp, data.isVehicle);
}

$(document).on('click', '#enterHouseGarageOnly', function(){
    $('.HouseGarageMenu').fadeOut(250);
    $.post('https://0r_houses/EnterPlayerOnlyGarage', JSON.stringify({
        hcode: hCode,
        with: false
    }))
});

$(document).on('click', '#emptyGarage', function(){
    var checked = $(this).attr("veh");
    $('#inveh').fadeOut(250);

    if (checked === "1"){
        $('.vehicle1').removeClass('selectedAday');
        $(this).addClass('selectedAday');
        SelectedGarageBox = $(this).attr("numbe");
        $('#inveh').fadeIn(250);
    } else {
        $('#inveh').fadeOut(250);
    }
});

LoadAllPlays = function(){
    let data = '';
    AllPlayers.forEach(element => {
        let playerImg = 'pimg/'+IdentifierConverter(element.identifier);
        data += `
        <div id="VerJob" source="${element.source}" class="Staj">
            <div class="StajLeft">
                <img src="${playerImg}">
            </div>
            <div class="StajRight">
                <h4>${element.playerName}</h4>
                <h5>${element.jobName}</h5>

                <div class="AddJob"></div>
            </div>
        </div>`
    });

    $('.Empler').html(data);
}

$(document).on('click', '#VerJob', function(){
    $.post('https://0r_houses/SetRealJob', JSON.stringify({
        rcode: OpenedReal,
        source: $(this).attr("source"),
        type: 'change',
    }), function(data){
        if(data){
            $('#RealEstate').fadeOut(250);
        }
    });
});

$(document).on('click', '#DeleteJob', function(){
    $.post('https://0r_houses/DeleteJob', JSON.stringify({
        rcode: OpenedReal,
        source: $(this).attr("ident"),
        type: 'delete'
    }), function(data){
        if(data){
            $('#RealEstate').fadeOut(250);
        }
    });
});

$(document).on('click', '#inveh', function(){
    $('.HouseGarageMenu').fadeOut(250);
    $.post('https://0r_houses/EnterPlayerWithVehicleGarage', JSON.stringify({
        hcode: hCode,
        with: true,
        box: SelectedGarageBox
    }))
});

async function checkImage(url) {
    try {
        const response = await fetch(url, { method: 'HEAD' });
        const contentType = response.headers.get('Content-Type');
        return contentType && contentType.startsWith('image/');
    } catch (error) {
        console.error('Bir hata oluştu:', error);
        return false;
    }
}

const LoadHouseVehicles = async function(data, playerveh, inveh) {
    for (const element of data) {
        let cem;
        if (element.State === false) {
            cem = `
            <div id="emptyGarage" veh="${inveh}" numbe="${element.id}" class="vehicle1">
                <div class="numberGarage">
                    <span class="numbervo">${element.id}</span>
                </div>
                <div class="beterali">
                    <span class="material-symbols-outlined">block</span>
                    <h6>${Lang["parkvehicle"]}</h6>
                    <p>${playerveh}</p>
                </div>
            </div>`;
        } else {
            const model = element.Model;
            let vehicleIMG = `https://docs.fivem.net/vehicles/${model.toLowerCase()}.webp`;
            const check = await checkImage(vehicleIMG);
            if (check == false) {
                vehicleIMG = `addonvehicles/${model.toLowerCase()}.png`;
            }
            cem = `
            <div class="vehicle1">
                <div class="numberGarage">
                    <span class="numbervo">${element.id}</span>
                </div>
                <div class="vehicleImageContainer">
                    <img class="houseVehicleImg" src="${vehicleIMG}">
                </div>
                <div class="vehicleTexts">
                    <h3>${element.Model}</h3>
                    <h4>${element.Props.plate}</h4>
                    <h5>${element.Type}</h5>
                </div>
            </div>`;
        }
        $('.vehicleList').append(cem);
    }
};


function discountMachine(fiyat, indirimOrani) {
    var indirimliFiyat = fiyat - (fiyat * (indirimOrani / 100));
    return indirimliFiyat;
}

$(document).on('click', '#closeAdminPanel', function(){
    CloseWeb();
});

LoadHouseThemeler = function(data){
    let cem = '';
    $('#houxThemes').html(Lang["houxThemes"]);
    $('#houxdesc').html(Lang["houxdesc"]);
    data.forEach(element => {
        cem += `
        <div id="loadThem" data-theme="${element.ipl}" class="evc">
            <img src="./housedata/${element.img}">
        </div>`
    });

    $('#hermes').html(cem);
}

$(document).on('click', '#loadThem', function(){
    $('.evc').removeClass('selectedAday');
    $(this).addClass('selectedAday');
    SelectedBuyHouseTheme = $(this).attr("data-theme");
});

OpenBuyRentScreen = function(houseData){
    if ((ReceivedTheme !== 'noselected' || ReceivedTheme.IPLS !== undefined || ReceivedTheme.IPLS) && (ReceivedHouse.owner == null)) {
        $('#houseBuyThemeler').show();
        LoadHouseThemeler(ReceivedTheme.IPLS);
    } else {
        $('#houseBuyThemeler').hide();
    }  

    if(Metadata){
        $('#spareKey').show();
    } else {
        $('#spareKey').hide();
    }

    if(!houseData.furn){
        $('#furnicures').hide();
    } else {
        $('#furnicures').show();
    } 

    var houseOwner = null;
    var houseOname = null;

    if(ReceivedHouse.oname == undefined){
        houseOname = Lang["noOwner"]
    } else {
        houseOname = ReceivedHouse.oname
    }

    if(ReceivedHouse.owner == undefined){
        houseOwner = Lang["noOwner"]
    } else {
        houseOwner = ReceivedHouse.owner
    }

    if(ReceivedHouse.owner === undefined){
        $('#BuyNotAllah').hide();
        $('#buyAllah').show();
        $('#storen').html(houseData.area);
        varmi = houseData.realid;
        ChooseType = 'buyAll';
        $('#rentAllah').fadeOut(200);
    } else {
        $('#buyAllah').hide();
        $('#storen').html(houseOname);
        $('#BuyNotAllah').show();
        $('#sahipli').html(Lang["houseOwnerString"]);
        $('#buyRahatla').html(houseOname);
        ChooseType = 'rent'
        $('#rentAllah').fadeIn(200);
        varmi = 0;
    }

    if(ReceivedHouse.owner !== undefined){
        if (ReceivedHouse.rentable !== 0){
            $('#rentAllah').show();
        } else {
            ChooseType = 'buyAll'
            $('#rentAllah').hide();
        }
    }

    if(ChooseType == 'rent'){
        $('#forRentPart').fadeIn(200);
        PaymentTypeV = 'rentHouse';
    } else {
        $('#forRentPart').fadeOut(200);
        PaymentTypeV = 'buyAll';
    }

    if(houseData.emlak){
        if(houseData.evsatin == false){
            $('#buyRose').html(Lang["meetRealEstate"]);
            houseSatinn = false
        } else {
            if(ChooseType !== 'rent'){
                $('#buyRose').html(Lang["buyhousex"]);
                houseSatinn = true;
            } else {
                $('#buyRose').html(Lang["renthousex"]);
                houseSatinn = true;
            }
        }
    } else {
        $('#buyRose').html(Lang["buyhousex"]);
        houseSatinn = true
    }

    $('#playerCash').html(Cover(houseData.playerCash));
    $('#playerBank').html(Cover(houseData.playerBank));

    CurrentHouseId = ReceivedHouse.id
    CurrentHouseCode = ReceivedHouse.hcode;
    FeaturePrices = houseData.features;
    let DiscountIndirim = discountMachine(ReceivedHouse.price, ReceivedHouse.discount)
    CurrentHousePrice = DiscountIndirim;
    CurrentDiscountRentPrice = discountMachine(ReceivedHouse.rentprice, ReceivedHouse.discount);
    RentTempPrice = CurrentDiscountRentPrice;
    CurrentOriginalRentPrice = ReceivedHouse.rentprice;
    HarbiciOrjinalEvFiyat = ReceivedHouse.price;
    HarbiciOrjinalKiraFiyat = ReceivedHouse.rentprice;
    CurrentOriginalPrice = ReceivedHouse.price;
    $('#BuyHouseScreen').fadeIn(300);
    HouseDiscount = ReceivedHouse.discount;
    var discountMessage = Lang["discountMessage"];
    $('#discountMessage').html(discountMessage.format(ReceivedHouse.discount))
    let formattedNumber = Cover(DiscountIndirim);
    let formattedNumber2 = Cover(CurrentDiscountRentPrice);
    if(ChooseType !== 'rent'){
        $('#originalPrice').html(Cover(ReceivedHouse.price));
        $('#discountMachine').html(formattedNumber);
    } else {
        $('#originalPrice').html(Cover(HarbiciOrjinalKiraFiyat));
        $('#discountMachine').html(formattedNumber2);
    }
    $('#furnitext').html(Lang["furnitext"]);
    $('#sparkey').html(Lang["sparkey"]);
    $('#buyRahat').html(Cover(DiscountIndirim));
    $('#rentdaydayi').html(RentDay);
    $('#buyRahat2').html(formattedNumber2);
    $('#yedek').html('$'+houseData.features.SpareKey);
    $('#fromsale').html(Lang["fromsale"]);
    $('#furniprice').html('$'+houseData.features.Furnitures);
    $('#alarmV').html(Lang["alarmSystem"]);
    $('#completebro').html(Lang["completebro"]);
    $('#buyneam').html(Lang["buyneam"]);
    $('#alarmVPrice').html('$'+houseData.features.AlarmSystem);
    $('#additional').html(Lang["additional"]);
    $('#buyhousex').html(Lang["buyhousex"]);
    $('#renthousex').html(Lang["renthousex"]);
    $('.sozlesmeyiKabulEttiniz').fadeOut(200);
    $('#perday').html(Lang["perday"]);
    $('#odepic').html(Lang["odepic"]);
    $('#customizetext').html(Lang["customizetext"]);
    $('#creditCard').html(Lang["creditCard"]);
    $('#konaklama').html(Lang["konaklama"]);
    $('#dayst').html(Lang["dayst"]);
    $('#totalval').html(Lang["totalval"]);
    $('#infobuy').html(Lang["infobuy"]);
    $('#buyinfo').html(Lang["buyinfo"]);
    $('#housemodern').html(ReceivedHouse.name);
    $('#selectpayment').html(Lang["selectpayment"]);
    $('#buyTorrent').html(Lang["buyorrent"]);
    // $("body").css({
    //     "background": "url('" + ReceivedHouse.img + "'), lightgray 50% / cover no-repeat"
    // });
}

$(document).on('click', '.benson', function(){
    let dataid = $(this).attr("data-id");
    if (dataid == 'cashpayment'){
        $('#bankpayment').removeClass('selectedAday');
        $('#cashpayment').addClass('selectedAday');
        OdemeTuru = 'cash'
    } else {
        $('#cashpayment').removeClass('selectedAday');
        $('#bankpayment').addClass('selectedAday');
        OdemeTuru = 'bank'
    }
});

$(document).on('click', '.leftsoz', function(){
    sozlesmeyiKabulEttiniz = !sozlesmeyiKabulEttiniz;
    if(sozlesmeyiKabulEttiniz === true){
        $('.sozlesmeyiKabulEttiniz').fadeIn(200);
    } else {
        $('.sozlesmeyiKabulEttiniz').fadeOut(200);
    }
});

$(document).on('click', '.buyOrRentHouse', function(){
    if(houseSatinn === true){
        var furnitures = false 
        var sparekey = false 
        var alarmSystem = false
        if(FeatureX.Furnitures === true){
            furnitures = true
        } else if(FeatureX.SpareKey === true){
            spareKey = true
        } else if(FeatureX.AlarmSystem === true){
            alarmSystem = true
        }
        
        $.post('https://0r_houses/BuyOrRentHouse', JSON.stringify({
            alarm: alarmSystem,
            sparekey: sparekey,
            furnitures: furnitures,
            hcode: CurrentHouseCode,
            rentPrice: RentTempPrice,
            varmi: varmi,
            salePrice: CurrentHousePrice,
            payment: OdemeTuru,
            kiraorbuy: PaymentTypeV,
            day: RentDay,
            evIPL: SelectedBuyHouseTheme,
            sozlesme: sozlesmeyiKabulEttiniz
        }), function(cba){
            if (cba){
                $('#BuyHouseScreen').fadeOut(300);
                $('.featureV').removeClass('selectedAday');
                $('.featureX').removeClass('selectedAday');
            }
        });
    } else {
        $.post('https://0r_houses/ActiveRealEstates', JSON.stringify({
            re: RealJob,
            house: CurrentHouseId
        }), function(cb){
            if(cb == true){
                CloseWeb();
            }
        })
    }
});

$(document).on('click', '.featureV', function(){
    let hasClass = $(this).hasClass('selectedAday');
    let dataid = $(this).attr("data-id");
    
    if(FeatureX[dataid] === true){
        $(this).removeClass('selectedAday');
        FeatureX[dataid] = false;
    } else {
        $(this).addClass('selectedAday');
        FeatureX[dataid] = true;
    }

    if(PaymentTypeV == 'buyAll'){
        UpdateTotalPrice(hasClass, $(this).attr("data-id"))
    } else {
        UpdateTotalRentPrice(hasClass, $(this).attr("data-id"))
    }
});

$(document).on('click', '.buyThat', function(){
    let dataid = $(this).attr("data-id");
    PaymentTypeV = dataid
    if(dataid == 'rentHouse'){
        $('#buyAllah').removeClass('selectedAday');
        $('#rentAllah').addClass('selectedAday');
        $('.featureV').removeClass('selectedAday');
        $('#forRentPart').fadeIn(100);
        CurrentOriginalRentPrice = HarbiciOrjinalKiraFiyat;
        let hesaplandi = discountMachine(CurrentOriginalRentPrice, HouseDiscount);
        $('#originalPrice').html(Cover(CurrentOriginalRentPrice));
        $('#discountMachine').html(Cover(hesaplandi));
        $('#buyRahat2').html(Cover(hesaplandi));
        CurrentDiscountRentPrice = hesaplandi;
        FeatureX = [];
    } else {
        $('#rentAllah').removeClass('selectedAday');
        $('#buyAllah').addClass('selectedAday');
        $('.featureV').removeClass('selectedAday');
        CurrentOriginalPrice = HarbiciOrjinalEvFiyat;
        let hesaplandi = discountMachine(CurrentOriginalPrice, HouseDiscount);
        $('#originalPrice').html(Cover(CurrentOriginalPrice));
        $('#discountMachine').html(Cover(hesaplandi));
        $('#buyRahat').html(Cover(hesaplandi));
        CurrentHousePrice = hesaplandi;
        $('#forRentPart').fadeOut(100);
        FeatureX = [];
    }
});

function Cover(number) {
    return new Intl.NumberFormat('tr-TR', { style: 'currency', currency: 'USD', minimumFractionDigits: 2 }).format(number);
}

$(document).on('click', '#dayincrease', function(){
    if(RentDay >= 1){
        RentDay = RentDay + 1;
        $('#rentdaydayi').html(RentDay);
        updatePrice();
    }

});

$(document).on('click', '#dayazalt', function(){
    if(RentDay > 1){
        RentDay = RentDay - 1;
        $('#rentdaydayi').html(RentDay);
        updatePrice();
    }
});

function updatePrice() {
    RentTempPrice = CurrentDiscountRentPrice;
    RentTempOrgPrice = CurrentOriginalRentPrice;
    DailyPrice = RentTempPrice*RentDay;
    DailyPrice2 = RentTempOrgPrice*RentDay;

    let formattedTotalPrice = Cover(DailyPrice2);
    let formattedDailyPrice = Cover(DailyPrice);
    
    $('#buyRahat2').html(formattedDailyPrice);
    $('#originalPrice').html(Cover(DailyPrice2));
    $('#discountMachine').html(formattedDailyPrice);

    RentTempPrice = DailyPrice;
}

UpdateTotalRentPrice = function(bool, dataid){
    let value = FeaturePrices[dataid];
    
    if(!bool){
        CurrentOriginalRentPrice = CurrentOriginalRentPrice + value
        CurrentDiscountRentPrice = CurrentDiscountRentPrice + value
    } else {
        CurrentOriginalRentPrice = CurrentOriginalRentPrice - value
        CurrentDiscountRentPrice = CurrentDiscountRentPrice - value
    }

    let formattedNumber = Cover(CurrentDiscountRentPrice);
    $('#buyRahat2').html(formattedNumber);
    $('#originalPrice').html(Cover(CurrentOriginalRentPrice));
    $('#discountMachine').html(formattedNumber);
}

UpdateTotalPrice = function(bool, dataid){
    let value = FeaturePrices[dataid];
    
    if(!bool){
        CurrentOriginalPrice = CurrentOriginalPrice + value
        CurrentHousePrice = CurrentHousePrice + value
    } else {
        CurrentOriginalPrice = CurrentOriginalPrice - value
        CurrentHousePrice = CurrentHousePrice - value
    }
    let formattedNumber = Cover(CurrentHousePrice);
    $('#buyRahat').html(formattedNumber);
    $('#originalPrice').html('$'+CurrentOriginalPrice);
    $('#discountMachine').html(formattedNumber);
}

String.prototype.format = function() {
    var formatted = this;
    for (var i = 0; i < arguments.length; i++) {
        var regex = new RegExp("\\{" + i + "\\}", "g");
        formatted = formatted.replace(regex, arguments[i]);
    }
    return formatted;
};

$(document).on('click', '#SelectedTeleport', function(){
    $('.CanKatmanoglu').css("height", "51rem");
    $('.CanKatmanoglu2').css("height", "44.5rem");
    $('.CanKatmanoglu').hide();
    $('.Themeu').hide();
    $('.HouseGarageCoord').val("");
    $('.Garajvarsa').hide();
    $('.CanKatmanoglu2').fadeIn(250);
    $('.garajSwitch').show();
    LoadGarages();
});

$(document).on('click', '#spawnHouse', function(){
    $.post('https://0r_houses/SetHouseCoord', JSON.stringify({
        hcode: $(this).attr("hcode")
    }));
});

$(document).on('click', '#DeleteReal', function(){
    $('#AdminPanel').fadeOut(100);
    $.post('https://0r_houses/DeleteReal', JSON.stringify({
        rcode: $(this).attr("rcode")
    }))
});

LoadAllRealestates = function(realestates){
    let cumali = ''; 
    $('#newRealEstates').html("");
    for (let index = 0; index < realestates.length; index++) {
        const element = realestates[index];
        cumali += `        
        <div  class="newhouse-mainpage-list-item">
            <div class="newhouse-mainpage-list-item-center">
                <h5>${element.name}</h5>
                <h3>areas</h3>
                <div class="newhouse-mainpage-arealist">
                    <div class="newhouse-mainpage-arealist-item">
                        <p>${element.desc}</p>
                    </div>
                </div>
                <div class="newhouse-mainpage-list-item-right-buttons">
                    <div id="editRealestate" rcode="${element.rcode}" class="newhouse-mainpage-list-item-right-button"></div>
                    <div id="DeleteReal" rcode="${element.rcode}" data-id="${element.rcode}" data-name="${element.name}" style="background: #55d2d9;" class="newhouse-mainpage-list-item-right-button"></div>
                </div>
            </div>
        </div>
        `
    }
    $('#newRealEstates').html(cumali);
};

LoadAllHouses = function(houses){
    let cumali = ''; 
    $('#newHousesList').html("");
    for (let index = 0; index < houses.length; index++) {
        const element = houses[index];
        cumali += `
        <div class="newhouse-mainpage-list-item">
            <div class="newhouse-mainpage-list-item-left">
                <img src="${element.img}">
            </div>
            <div class="newhouse-mainpage-list-item-right">
                <h5>${element.name}</h5>
                <h6>${element.address} - (${index+1})</h6>
                <h3>$${element.price}</h3>
                <div class="newhouse-mainpage-list-item-right-buttons">
                    <div id="editHouse" hcode="${element.hcode}" class="newhouse-mainpage-list-item-right-button"></div>
                    <div id="spawnHouse" hcode="${element.hcode}" style="background: #55d2d9;" class="newhouse-mainpage-list-item-right-button"></div>
                </div>
                
            </div>
        </div> `
    }
    $('#newHousesList').html(cumali);
};

function filterHouses() {
    let keyword = document.getElementById('searchBoxHouse').value.toLowerCase();
    $('#newHousesList').html("");
    let matchedHouses = []; 

    for (let index = 0; index < Houses.length; index++) {
        const element = Houses[index];
        if (element.name.toLowerCase().includes(keyword) || 
            element.address.toLowerCase().includes(keyword) || 
            element.price.toString().includes(keyword) || 
            keyword === "") {
            matchedHouses.push(element); 
        }
    }

    matchedHouses.sort((a, b) => {
        const aIndex = a.name.toLowerCase().indexOf(keyword);
        const bIndex = b.name.toLowerCase().indexOf(keyword);
        // Eğer keyword bulunmazsa, indexOf -1 dönecektir, bu durumda sıralamayı bozmamak için ikinci kontrol ekliyoruz.
        if (aIndex === -1) return 1;
        if (bIndex === -1) return -1;
        return aIndex - bIndex;
    });

    for (let i = 0; i < matchedHouses.length; i++) {
        const matchedHouse = matchedHouses[i];
        var cumali = `
            <div class="newhouse-mainpage-list-item">
                <div class="newhouse-mainpage-list-item-left">
                    <img src="${matchedHouse.img}">
                </div>
                <div class="newhouse-mainpage-list-item-right">
                    <h5>${matchedHouse.name}</h5>
                    <h6>${matchedHouse.address} - (${matchedHouse.id})</h6>
                    <h3>$${matchedHouse.price}</h3>
                    <div class="newhouse-mainpage-list-item-right-buttons">
                        <div id="editHouse" hcode="${matchedHouse.hcode}" class="newhouse-mainpage-list-item-right-button"></div>
                        <div id="spawnHouse" hcode="${matchedHouse.hcode}" style="background: #55d2d9;" class="newhouse-mainpage-list-item-right-button"></div>
                    </div>
                </div>
            </div>`;
        $('#newHousesList').append(cumali);
    }
}


function filterPlayers() {
    let keyword = document.getElementById('searchBox2').value;
    $('.shirin').html(""); 
    let matchedPlayers = []; 
    for (let index = 0; index < Players.length; index++) {
        const element = Players[index];
        if (element.playerName.toLowerCase().includes(keyword) || element.jobName.toLowerCase().includes(keyword) || element.source.toString().includes(keyword) || keyword === "") {
            matchedPlayers.push(element); 
        }
    }
    matchedPlayers.sort((a, b) => {
        const aIndex = a.name.toLowerCase().indexOf(keyword);
        const bIndex = b.name.toLowerCase().indexOf(keyword);
        return aIndex - bIndex;
    });
    for (let i = 0; i < matchedPlayers.length; i++) {
        const matchedPlayer = matchedPlayers[i];
        let cem = ''
        let playerImg = 'pimg/'+IdentifierConverter(matchedPlayer.identifier);
        if(matchedPlayer.near){
            cem = `
            <div id="PlayerAday" source="${matchedPlayer.source}" class="shirinplayer">
                <div class="shirinlerx">
                    <img src="${playerImg}">
                </div>
                <div class="nazeri">
                    <h1>${matchedPlayer.playerName}</h1>
                    <p>${matchedPlayer.jobName}</p>

                    <div class="playerNear"></div>
                </div>
            </div>`
        } else {
            cem = `
            <div id="PlayerAday" source="${matchedPlayer.source}" class="shirinplayer">
                <div class="shirinlerx">
                    <img src="${playerImg}">
                </div>
                <div class="nazeri">
                    <h1>${matchedPlayer.playerName}</h1>
                    <p>${matchedPlayer.jobName}</p>
                </div>
            </div>`
        }

        $('.shirin').append(cem);
    }
}

function IdentifierConverter(ident){
    const identifier = ident
    var dosyaAdi = 'avatar.png'
    if(ident){
        if(Framework == 'ESX'){
            dosyaAdi = identifier.replace(/:/g, "_") + ".png";
        } else if(identifier.toLowerCase().includes('steam')){
            dosyaAdi = identifier.replace(/:/g, "_") + ".png";
        } else {
            dosyaAdi = identifier + ".png";
        }
    }
    
    return dosyaAdi
}

LoadHouseEditData = function(data){
    let tenantName = data.tenant;
    EditedHouseHCode = data.hcode
    $('#NewEditHouseMenu').fadeIn(250);
    $('#editHouseText').html(Lang["editHouseText"]);
    $('#managementMenuString').html(Lang["managementMenuString"]);
    $('#houseNameString').html(Lang["houseNameString"])
    $('#housePriceString').html(Lang["housePriceString"]);
    $('#houseOwnerString').html(Lang["houseOwnerString"])
    $('#houseDiscountString').html(Lang["houseDiscountString"]);
    $('#stashesString').html(Lang["stashesString"]);
    $('#wardrobesString').html(Lang["wardrobesString"]);
    $('#houseEditName').val(data.name);
    $('#houseSettingStrings').html(Lang["houseSettingStrings"]);
    $('#ResetFurnitures').html(Lang["ResetFurnitures"]);
    $('#deleteHouseString').html(Lang["deleteHouseString"]);
    $('#houseEditPrice').val(data.price);
    $('#houseDiscountValue').val(data.discount);
    EditedHouseType = data.main;
    if(data.main === 'noselected'){
        $('#ForTeleport').hide();
        $('#ForMloo').show();
        AvailableDoorCount = data.coords.doors.length;
        AvailableStashCount = data.coords.stashes.length;
        AvailableStashWardrobes = data.coords.stashes.length;
        LoadEditDoors(data.coords.doors);
        LoadEditStashes(data.coords.stashes);
        LoadEditWardrobes(data.coords.wardrobes);
    } else {
        $('#ForMloo').hide();
        $('#ForTeleport').show();
        let yar = '';
        $('.EditEvler').html("");
        for (let index = 0; index < Themes.length; index++) {
            const element = Themes[index];
            if(element.Name == data.main){
                EditedSelectedTheme = data.name;
                yar = `
                <div id="EvlerBaba" hcode="${data.hcode}" name="${element.Name}" class="EditEv ggo">
                    <img src="assets/${element.Image}">
                </div>`
            } else {
                yar = `
                <div id="EvlerBaba" hcode="${data.hcode}" name="${element.Name}" class="EditEv">
                    <img src="assets/${element.Image}">
                </div>`
            }
            $('.EditEvler').append(yar);
        }
    }

    if(tenantName === undefined){
        $('#tenantImgEdit').attr("src", "assets/avatar.png");
        tenantName = Lang.noTenants;
    } else {
        let pimg = 'pimg/'+IdentifierConverter(data.tenant)
        $('#tenantImgEdit').attr('src', pimg);
    }

    $('#houseTenantName').html(tenantName);

    if(data.owner == undefined){
        $('#ownerImgEdit').attr('src', 'assets/avatar.png');
        data.oname = Lang.noOwner;
    } else {
        let pimg = 'pimg/'+IdentifierConverter(data.owner)
        $('#ownerImgEdit').attr('src', pimg);
    }

    $('#houseOwnerName').html(data.oname);
}

$(document).on('click', '#backDeadpool', function(){
    $('#NewCreateHouseScreen').hide();
    $('#AdminPanel').fadeIn(100);
});

LoadEditDoors = function(data){
    let cem = '';
    $('#DoorsEdit').html("");
    for (let index = 0; index < data.length; index++) {
        const element = data[index];
        cem = `
        <div class="ListOfCoord">
            <div class="ListOfLeft">
                <span class="icon2 material-symbols-outlined">
                    tag
                </span>
            </div>
            <div class="KayipOrmanlar">
                <input id="doorEditInput${index+1}" type="number" class="OrospuSeda" placeholder="${index+1}.${Lang["doorCoord"]}" value="${element.hash}">
                <div id="setEditCoord" tip="obje" goor="${index+1}" data-id="doorEditInput${index+1}" class="pointbro">
                    <span class="material-symbols-outlined">
                        content_copy
                    </span>
                </div>
            </div>
        </div>`
        $('#DoorsEdit').append(cem);
    }
}

LoadEditStashes = function(datax){
    let cem = '';
    $('#StashesEdit').html("");
    for (let index = 0; index < datax.length; index++) {
        const element = datax[index];
        cem = `
        <div class="ListOfCoord">
            <div class="ListOfLeft">
                <span class="icon2 material-symbols-outlined">
                    add_location_alt
                </span>
            </div>
            <div class="KayipOrmanlar">
                <input id="stashEditInput${index+1}" type="text" class="OrospuSeda"  disabled placeholder="${index+1}.${Lang["stashCoord"]}" value="vector3(${element.coord.x}, ${element.coord.y}, ${element.coord.z}" disabled>
                <div id="setEditCoord" tip="stash" goor="${index+1}" data-id="stashEditInput${index+1}"  class="pointbro">
                    <span class="material-symbols-outlined">
                        content_copy
                    </span>
                </div>
            </div>
        </div>`
        $('#StashesEdit').append(cem);
    }
}

LoadEditWardrobes = function(data){
    let cem = '';
    $('#wardrobesEdit').html("");
    if(data.length > 0){
        for (let index = 0; index < data.length; index++) {
            const element = data[index];
            cem = `
            <div class="ListOfCoord">
                <div class="ListOfLeft">
                    <span class="icon2 material-symbols-outlined">
                        add_location_alt
                    </span>
                </div>
                <div class="KayipOrmanlar">
                    <input id="wardrobeEditInput${index+1}" type="text" class="OrospuSeda" placeholder="${index+1}.${Lang["wardrobeCoord"]}" value="vector3(${element.x}, ${element.y}, ${element.z}" disabled>
                    <div id="setEditCoord" tip="wardrobe" goor="${index+1}" data-id="wardrobeEditInput${index+1}"  class="pointbro">
                        <span class="material-symbols-outlined">
                            content_copy
                        </span>
                    </div>
                </div>
            </div>`
            $('#wardrobesEdit').append(cem);
        }
    }
}


$(document).on('click', '#AddEditDoor', function(){
    AvailableDoorCount = AvailableDoorCount + 1
    let cem = `
    <div id="door${AvailableDoorCount}" class="ListOfCoord">
        <div class="ListOfLeft">
            <span id="deleteDoorEdit" door="door${AvailableDoorCount}" class="icon2 material-symbols-outlined">
                delete
            </span>
        </div>
        <div class="KayipOrmanlar">
            <input id="doorEditInput${AvailableDoorCount}" type="number" class="OrospuSeda" placeholder="${AvailableDoorCount}.${Lang["doorCoord"]}" disabled>
            <div id="setEditCoord" tip="obje" goor="${AvailableDoorCount}" data-id="doorEditInput${AvailableDoorCount}"  class="pointbro">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`
    $('#DoorsEdit').append(cem);
});

$(document).on('click', '#AddEditStash', function(){
    AvailableStashCount = AvailableStashCount + 1
    let cem = `
    <div id="stash${AvailableStashCount}" class="ListOfCoord">
        <div class="ListOfLeft">
            <span id="deleteDoorEdit2" door="stash${AvailableStashCount}" class="icon2 material-symbols-outlined">
                delete
            </span>
        </div>
        <div class="KayipOrmanlar">
            <input id="stashEditInput${AvailableStashCount}" type="text" class="OrospuSeda" placeholder="${AvailableStashCount}.${Lang["stashCoord"]}" disabled>
            <div id="setEditCoord" tip="stash" goor="${AvailableStashCount}" data-id="stashEditInput${AvailableStashCount}"  class="pointbro">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`
    $('#StashesEdit').append(cem);
});

$(document).on('click', '#AddEditWardrobe', function(){
    AvailableStashWardrobes = AvailableStashWardrobes + 1
    let cem = `
    <div id="wardrobe${AvailableStashWardrobes}" class="ListOfCoord">
        <div class="ListOfLeft">
            <span id="deleteDoorEdit3" door="wardrobe${AvailableStashWardrobes}" class="icon2 material-symbols-outlined">
                delete
            </span>
        </div>
        <div class="KayipOrmanlar">
            <input id="wardrobeEditInput${AvailableStashWardrobes}" type="text" class="OrospuSeda" placeholder="${AvailableStashWardrobes}.${Lang["wardrobeCoord"]}">
            <div id="setEditCoord" tip="wardrobe" goor="${AvailableStashWardrobes}" data-id="wardrobeEditInput${AvailableStashWardrobes}"  class="pointbro">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`
    
    $('#wardrobesEdit').append(cem);
});

$(document).on('click', '#changeHouseOwnerEdit', function(){
    $('#NewEditHouseMenu').fadeOut(100);
    TypeChooseMenu = 'houseHost';
    MenuType = 'admin'
    $.post('https://0r_houses/GetActivePlayers', JSON.stringify({hcode: EditedHouseHCode}), function(cb){
        Players = cb.cba
        LoadActivePlayers(cb.cba, cb.name, 'admin');
    });
});

$(document).on('click', '#changeHouseTenantEdit', function(){
    $('#NewEditHouseMenu').fadeOut(100);
    TypeChooseMenu = 'houseTenant';
    MenuType = 'admin'
    $.post('https://0r_houses/GetActivePlayers', JSON.stringify({hcode: EditedHouseHCode}), function(cb){
        Players = cb.cba
        LoadActivePlayers(cb.cba, cb.name, 'admin');
    });
});

LoadActivePlayers = function(data, name, type){
    let cem = '';
    $('#ChoosePlayerScreen').fadeIn(100);
    $('#editedHouseNameV').html(name);
    if (MenuType == 'admin'){
        $('#geriAlUndo').fadeIn(100);
        if(TypeChooseMenu == 'houseTenant'){
            $('#editedHouseType').html(Lang["changeTenant"])
        } else {
            $('#editedHouseType').html(Lang["changeHost"])
        }
    } else if(MenuType == 'transfer'){
        TypeChooseMenu = 'transfer'
        $('#editedHouseType').html(Lang["transferbro"]);
        $('#geriAlUndo').fadeOut(100);
    }

    if(data.length === 0){
        $('.shirin').html(`<h5 class="nonear">${Lang["noOne"]}</h5>`);
    } else {
        $('.shirin').html(``);
    }
    data.forEach(element => {
        let playerImg = 'pimg/'+IdentifierConverter(element.identifier);
        if(element.near){
            cem = `
            <div id="PlayerAday" source="${element.source}" class="shirinplayer">
                <div class="shirinlerx">
                    <img src="${playerImg}">
                </div>
                <div class="nazeri">
                    <h1>${element.playerName}</h1>
                    <p>${element.jobName}</p>

                    <div class="playerNear"></div>
                </div>
            </div>`
        } else {
            cem = `
            <div id="PlayerAday" source="${element.source}"class="shirinplayer">
                <div class="shirinlerx">
                    <img src="${playerImg}">
                </div>
                <div class="nazeri">
                    <h1>${element.playerName}</h1>
                    <p>${element.jobName}</p>
                </div>
            </div>`
        }

        $('.shirin').append(cem);
    });
}

$(document).on('click', '.shirinplayer', function(){
    $('.shirinplayer').removeClass('selectedAday');
    $('#SecYeniAday').css("display", "flex")
    SelectedPlayer = $(this);
    SelectedHouse = SelectedPlayer.attr('houseid');
    SelectedPlayerIdentifier = $(this).attr("source")
    SelectedPlayer.addClass('selectedAday');
});

$(document).on('click', '#geriAlUndo', function(){
    if(MenuType !== 'realTransfer'){
        $('#ChoosePlayerScreen').hide();
        $('#SecYeniAday').hide();
        $('#NewEditHouseMenu').fadeIn(100);
    } else {
        $('#RealEstate').fadeIn(150);
        $('#SecYeniAday').hide();
        $('#ChoosePlayerScreen').hide();
    }
});

LoadPermissions = function(){
    let cjm = '';

    ServerPerms.reverse();
    ServerPerms.forEach(element => {
        cjm += `
        <div class="permission-list-item">
            <div class="permission-list-item-left">
                <input id="permhexvalue5" type="text" value="${element}" disabled>
            </div>
            <div id="deletePerm" data-id="${element}" class="permission-list-item-right">
                <span class="material-symbols-outlined">
                    delete
                </span>
            </div>
        </div>`
    });

    $('#hasimPasa').html(cjm);
}

$(document).on('click', '#addPerm', function(){
    let license = $('#permhexvalue').val();
    $.post('https://0r_houses/AddPerm', JSON.stringify({
        license: license,
        type: 'add'
    }), function(data){
        ServerPerms = data
        LoadPermissions();
    })
});

$(document).on('click', '#deletePerm', function(){
    let license = $('#permhexvalue5').val();
    $.post('https://0r_houses/AddPerm', JSON.stringify({
        license: license,
        type: 'delete'
    }), function(data){
        ServerPerms = data
        LoadPermissions();
    })
});

// $(document).ready(function(){
//     $('.allahSelam').click(function(){
//         if ($(this).is(':checked')) {
//             console.log('Checkbox is checked '+ $(this).attr("data-id"));
//         } else {
//             console.log('Checkbox is not checked '+ $(this).attr("data-id"));
//         }

//         $.post('https://0r_houses/SetSettingsValue', JSON.stringify({
//             type: $(this).attr("data-id"),
//             bool: $(this).is(':checked')
//         }))
//     });

//     $('#languageSelect').change(function() {
//         var selectedLanguage = $(this).val();
//         $.post('https://0r_houses/SetSettingsValue', JSON.stringify({
//             type: 'lang',
//             bool: selectedLanguage
//         }))
//     });
// });

$(document).on('click', '#addThemeBut', function(){
    $('.newhouse-createtheme').fadeIn(150);
});

$(document).on('click', '#SecYeniAday', function(){
    if(MenuType == 'transfer' || MenuType == 'admin'){
        $.post('https://0r_houses/SetHouseOwner', JSON.stringify({
            hcode: EditedHouseHCode,
            source: SelectedPlayerIdentifier,
            type: TypeChooseMenu
        }), function(cb){
            if(cb !== 'olmaz'){
                if(MenuType == 'admin'){
                    LoadHouseEditData(cb);
                }
            } else {
                $('.shirinplayer').removeClass('selectedAday');
                $('#SecYeniAday').hide();
                SelectedPlayer = null;
                SelectedPlayerIdentifier = null;
                $('#ChoosePlayerScreen').fadeIn(200);
            }
        });
    } else {
        $.post('https://0r_houses/NewRealAdmin', JSON.stringify({
            rcode: OpenedReal,
            name: SelectedPlayerIdentifier,
        }))
    }
    $('#ChoosePlayerScreen').hide();
});

$(document).on('click', '#setEditCoord', function(){
    EditAddedNewDoorPut = $(this).attr("data-id");
    $('#NewEditHouseMenu').fadeOut(100);
    $.post('https://0r_houses/SetEditCoord', JSON.stringify({
        type: $(this).attr("tip"),
        door: $(this).attr("goor"),
    }))
});

$(document).on('click', '#setEditCoord5', function(){
    EditAddedNewDoorPut = $(this).attr("data-id");
    $('.newhouse-createhousescreen-container').fadeOut(100);
    $.post('https://0r_houses/SetEditCoord5', JSON.stringify({
        type: $(this).attr("tip"),
        door: $(this).attr("goor"),
    }))
});

$(document).on('click', '#setEditCoord2', function(){
    EditAddedNewDoorPut = $(this).attr("data-id");
    $('#CreateRealestate').fadeOut(100);
    $('.newhouse-container').fadeOut(100);
    $.post('https://0r_houses/SetEditCoord', JSON.stringify({
        type: $(this).attr("tip"),
        door: $(this).attr("goor"),
    }))
});

$(document).on('click', '#deleteDoorEdit', function(){
    let id = $(this).attr("door");
    $('#'+id).remove();
    $.post('https://0r_houses/RemoveEdit', JSON.stringify({type: 'doors', door: AvailableDoorCount}))
    AvailableDoorCount = AvailableDoorCount - 1
});

$(document).on('click', '#deleteDoorEdit2', function(){
    let id = $(this).attr("door");
    $('#'+id).remove();
    $.post('https://0r_houses/RemoveEdit', JSON.stringify({type: 'stashes', door: AvailableStashCount}))
    AvailableStashCount = AvailableStashCount - 1
});

$(document).on('click', '#deleteDoorEdit3', function(){
    let id = $(this).attr("door");
    $('#'+id).remove();
    $.post('https://0r_houses/RemoveEdit', JSON.stringify({type: 'stashes', door: AvailableStashWardrobes}))
    AvailableStashWardrobes = AvailableStashWardrobes - 1
});

$(document).on('click', '#BackToHousesEdit', function(){
    if(EditType === null){
        $('#NewEditHouseMenu').hide();
        $('.newhouse-container').fadeIn(100);
    } else {
        $('#NewEditHouseMenu').hide();
        $('#RealEstate').fadeIn(250);
    }
});

$(document).on('click', '#resetFurnic', function(){
    $.post('https://0r_houses/ResetHouseFurniture', JSON.stringify({
        hcode: EditedHouseHCode
    }))
});

$(document).on('click', '#SaveEditHouse', function(){
    $.post('https://0r_houses/SaveEditHouse', JSON.stringify({
        hcode: EditedHouseHCode,
        name: $('#houseEditName').val(),
        price: $('#houseEditPrice').val(),
        discount: $('#houseDiscountValue').val()
    }))
});

$(document).on('click', '#EvlerBaba', function(){
    $('.EditEv').removeClass('ggo')
    $(this).addClass("ggo");
    EditedSelectedTheme = $(this).attr("name");
    $.post('https://0r_houses/UpdatedThemeHouse', JSON.stringify({hcode: $(this).attr("hcode"), newtheme: EditedSelectedTheme}))
});

$(document).on('click', '#editHouse', function(){
    $('#AdminPanel').fadeOut(100);
    $.post('https://0r_houses/GetHouseData', JSON.stringify({hcode: $(this).attr("hcode")}), function(dataPan){
        LoadHouseEditData(dataPan);
    });
});

$(document).on('click', '#editRealestate', function(){
    $('#AdminPanel').fadeOut(100);
    $.post('https://0r_houses/EditRealEstate', JSON.stringify({rcode: $(this).attr("rcode")}), function(data){
        LoadEditedRealEstate(data, 'real');
    })
});

LoadEditedRealEstate = function(data, typ){
    EditedRealEstate = data.rcode;
    $('#CehennemiKapat').hide();
    $('#CennetMh').show();
    $('.ContentCenter input.input').val("");
    let html = `
    <div class="BorderLand">
        <h1>${data.name}</h1>
        <h3>${Lang["managementMenuString"]}</h3>
        <div id="KapatOlusturma" class="sonlarda">
            <span class="material-symbols-outlined">
                undo
            </span>
        </div>
    </div>
    <div class="BorderBro"></div>
    <div class="ContentBro">
        <div class="Contentcik">
            <span class="ContentG">${Lang["name"]}</span>
            <div class="ContentY">
                <div class="ContentYPart">
                    <span class="material-symbols-outlined">
                        bookmark
                    </span>
                </div>
                <div class="ContentCenter">
                    <input id="emlakName1" type="text" placeholder="${Lang["enterEmlakName"]}" value="${data.name}" >
                </div>
            </div>
        </div>

        <div class="Contentcik">
            <span class="ContentG">${Lang["money"]}</span>
            <div class="ContentY">
                <div class="ContentYPart">
                    <span class="material-symbols-outlined">
                        attach_money
                    </span>
                </div>
                <div class="ContentCenter">
                    <input id="emlakMoney1" type="number" placeholder="${Lang["enterMoney"]}" value="${data.money}">
                </div>
            </div>
        </div>

        <div class="Contentcik">
            <span class="ContentG">${Lang["jobName"]}</span>
            <div class="ContentY">
                <div class="ContentYPart">
                    <span class="material-symbols-outlined">
                        work
                    </span>
                </div>
                <div class="ContentCenter">
                    <input id="emlakJobName1" type="text" placeholder="${Lang["jobName"]}" value="${data.job}">
                </div>
            </div>
        </div>

        <div class="Contentcik">
            <span class="ContentG">${Lang["accessCoordinate"]}</span>
            <div class="ContentY">
                <div class="ContentYPart">
                    <span class="material-symbols-outlined">
                        location_on
                    </span>
                </div>
                <div class="ContentCenter">
                    <input id="accesscoord1" type="text" placeholder="${Lang["accessCoordinate"]}" value="${data.text}">
                    <div id="setEditCoord2" tip="access" goor="access" data-id="accesscoord1" class="Morlar">
                        <span class="material-symbols-outlined">
                            content_copy
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <div class="ContentBig">
            <span class="ContentText">${Lang["responsibleRegion"]}</span>
            <div id="editRegion" class="ContextContentBro"></div>
        </div>

        <div id="createRealestateVV" class="saveBro">
            <p>${Lang["savesett"]}</p>
        </div>`

    $('#CreateRealestate').fadeIn(100);
    $('#CennetMh').html(html);
    $('.ContextContentBro').html("");

    Object.keys(Zones).forEach(key => {
        let element = Zones[key];
        let ist = '';
        if(!element.Using){
            ist =  `
            <div id="selectZoneV2" name="${key}" class="FloatLeft">
                <div class="FloatLeftLeft">
                    <span class="material-symbols-outlined">
                        pin_drop
                    </span>
                </div>
                <div class="FloatLeftCenter">
                    <span class="spanlar">${element.Name}</span>
                </div>
            </div>`
        } else if (element.Using == data.rcode){
            ist =  `
            <div id="selectZoneV2" name="${key}" class="FloatLeft selectedAday">
                <div class="FloatLeftLeft">
                    <span class="material-symbols-outlined">
                        pin_drop
                    </span>
                </div>
                <div class="FloatLeftCenter">
                    <span class="spanlar">${element.Name}</span>
                </div>
            </div>`
        } else {
            ist =  `
            <div class="FloatLeft selectedAdayRed">
                <div class="FloatLeftLeft">
                    <span class="material-symbols-outlined">
                        pin_drop
                    </span>
                </div>
                <div class="FloatLeftCenter">
                    <span class="spanlar">${element.Name}</span>
                </div>
            </div>`
        }
        $('.ContextContentBro').append(ist);
    });
}

$(document).on('click', '#createRealestateVV', function(){
    let money = $('#emlakMoney1').val();
    let job = $('#emlakJobName1').val();
    let name = $('#emlakName1').val();
    let access = $('#accesscoord1').val();

    $.post('https://0r_houses/EditRealEstateA', JSON.stringify({
        money: money, 
        job: job,
        name: name,
        access: access,
        rcode: EditedRealEstate
    }), function(cb){
        $('#CennetMh').hide();
        OpenAdminPanel(cb.a, cb.b);
        $('#CreateRealestate').hide();
    })
});

$(document).on('click', '#DeleteHouse', function(){
    let hcode = $(this).attr("data-id");
    let houseName = $(this).attr("data-name");
    DeletedWantedHouseHCode = hcode

    let html = `
    <div class="deleteScreen">
        <div id="deleteVazgec" class="deleteh"></div>
        <span class="deleteHouseText">${Lang["deleteHouse"]}</span>
        <span class="houselername">${houseName}</span>
        <div class="hhhcizgi"></div>
        <h3>${Lang["areYouSureDelete"]}</h3>
        <div id="DeleteAccept" class="deleteHouseButton">
            <p>${Lang["delete"]}</p>
        </div>
    </div>`

    $('#DeleteNotify').html(html);
});

$(document).on('click', '#deleteVazgec', function(){
    $('#DeleteNotify').html("");
});

$(document).on('click', '#DeleteAccept', function(){
    let hcode = DeletedWantedHouseHCode
    $('#DeleteNotify').html("");
    $.post('https://0r_houses/DeleteHouse', JSON.stringify({hcode: hcode}), function(cb){
        LoadAllHouses(cb);
    });
});

$(document).on('click', '#deleteHouseEdit', function(){
    let hcode = EditedHouseHCode
    $('#DeleteNotify').html("");
    $.post('https://0r_houses/DeleteHouse', JSON.stringify({hcode: hcode}), function(cb){
        $('#NewEditHouseMenu').hide();
        $('.newhouse-container').fadeIn(100);
        LoadAllHouses(cb);
    });
});

$(document).on('click', '#secJob', function(){
    $('.AbsoluteList').fadeOut(100);
    $('#emlakJobName').val($(this).attr("name"));
});

var uzated = false 

$(document).on('click', '#solUzatBro', function(){
    toggleMyFurnitures()
});

function toggleMyFurnitures(){
    var ObjectBar = $('.TheObjects');
    if (!uzated) {
        ObjectBar.animate({width: '24rem'}, 100);
        $('#solUzatBro').hide();
        LoadHouseObjects()
        uzated = true
    } else {
        ObjectBar.animate({width: '4.525rem'}, 100);
        $('#solUzatBro').show();
        $('#TheObjects').html("");
        uzated = false
    }
}

$(document).on('click', '#closeObjects', function(){
    toggleMyFurnitures()
});


function LoadHouseObjects(){
    $('#TheObjects').html("");
    let cema = `
    <div id="closeObjects" style="height: 4rem;" class="object-category cakmakbra">
        <div class="backbox"><span class="material-symbols-outlined">
        arrow_back
        </span></div>
        <h6 class="objectbros">${Lang["CloseObjectMenu"]}</h6>
    </div>`;
    
    Object.keys(HouseObjects).forEach(key => {
        const element = HouseObjects[key];
        if(element.placed){
            cema += `
            <div class="object-category cakmakbra">
                <h2>${element.objname}</h2>
                <h4>$${element.objprice}</h4>
                <div class="yerlesik"><span>${Lang["placed"]}</span></div>
            </div>`;
        } else {
            cema += `
            <div id="LoadNotPlaced" itemcode="${key}" model="${element.item}" class="object-category cakmakbra">
                <h2>${element.objname}</h2>
                <h4>$${element.objprice}</h4>
                <div class="yerlesik"><span>${Lang["notPlaced"]}</span></div>
            </div>`;
        }
    });

    $('#TheObjects').html(cema);
}

$(document).on('click', '#LoadNotPlaced', function(){
    $.post('https://0r_houses/StateChangeAndSpawnObject', JSON.stringify({
        model: $(this).attr("model"),
        itemcode: $(this).attr("itemcode"),
        hcode: ManagedHCode
    }))
});

function toggleSearch() {
    var searchDiv = $('.search');
    var DikeyBar = $('.DikeyBar');
    searchDiv.toggleClass('active');
    if (searchDiv.hasClass('active')) {
        DikeyBar.animate({
            width: '24rem' // Genişliği arttırabilirsiniz
        }, 100);
        searchDiv.animate({
            width: '24rem' // Genişliği arttırabilirsiniz
        }, 100);
        $('.SolCik').hide();
        LoadObjectCategories();
    } else {
        searchDiv.animate({
            width: '4.525rem' // Orjinal genişlik
        }, 100);
        DikeyBar.animate({
            width: '4.525rem' // Orjinal genişlik
        }, 100);
        $('.SolCik').show();
        $('#hopCorc').html("");
        $('.butons').hide();
    }
}

$(document).on('click', '.butons', function(){
    $('.butons').hide();
    LoadObjectCategories();
});

LoadObjectCategories = function(){
    let cem = '';
    $('#hopCorc').html("");
    Objects.Categories.forEach(element => {
        cem = `
        <div id="loadobjecategory" name="${element.category}" class="object-category">
            <h1>${element.label}</h1>
            <p>${element.count} ${Lang["items"]}</p>
        </div>`
        $('#hopCorc').append(cem);
    });
}

// // Dinamik içerik için olay delegasyonu kullanımı
// $(document).on('mouseover', '.cakmakbra', function() {
//     // Bu öğe için daha önce bir POST isteği gönderilip gönderilmediğini kontrol et
//     if (!$(this).data('requested')) {
//         const dataId = $(this).attr('data-id'); // jQuery ile data-id değerini oku
//         $.post('https://0r_houses/CreateUnrealObject', JSON.stringify({
//             hash: dataId
//         }));
        
//         // POST isteği gönderildi olarak işaretle
//         $(this).data('requested', true);
//     }
// });

// // İmleç öğeden ayrıldığında işaretçiyi sıfırla
// $(document).on('mouseout', '.cakmakbra', function() {
//     $(this).data('requested', false);
// });

  
$(document).on('click', '#loadobjecategory', function() {
    let category = $(this).attr("name");
    let cta = Objects.parts[category];
    let cem = '';
    $('.butons').show();
    loadedCategory = category;
    cta.forEach(element => {
        cem += `
        <div id="loadobject" price="${element.price}" data-id="${element.model}" class="object-category cakmakbra">
            <h1>${element.label}</h1>
            <p>$${element.price}</p>
            <div id="${element.model}" class="operax"></div>
        </div>`;
    });

    $('#hopCorc').html(cem);
});

$('#fname').on('keyup', function() {
    if(loadedCategory == null){
        return;
    }

    let searchQuery = $(this).val().toLowerCase();
    let filteredObjects = [];

    if (searchQuery.length === 0) {
        filteredObjects = Objects.parts[loadedCategory];
    } else {
        let cta = Objects.parts[loadedCategory];
        let matches = cta.filter(element => element.label && typeof element.label === 'string' && element.label.toLowerCase().includes(searchQuery));
        filteredObjects = filteredObjects.concat(matches);
    }

    let cem = '';
    filteredObjects.forEach(element => {
        cem += `
        <div id="loadobject" price="${element.price}" data-id="${element.model}" class="object-category cakmakbra">
            <h1>${element.label}</h1>
            <p>$${element.price}</p>
            <div id="${element.model}" class="operax"></div>
        </div>`;
    });

    $('#hopCorc').html(cem);
});



$(document).on('click', '#loadobject', function(){
    if(cacheObje !== null){
        $('#'+cacheObje).html("");
    }
    const dataId = $(this).attr('data-id'); // jQuery ile data-id değerini oku
    cacheObje = dataId
    $('.object-category').removeClass('selectedAday');
    $('#'+dataId).html('<div buyitem="' + {dataId} + '" price="'+ $(this).attr("price") + '" class="place">' + Lang["buy"] + '</div>');
    $(this).addClass('selectedAday');
    $.post('https://0r_houses/CreateUnrealObject', JSON.stringify({
        hash: dataId
    }));
});

$(document).on('click', '.place', function(){
    $.post('https://0r_houses/BuyFurniture', JSON.stringify({
        model: cacheObje,
        price: $(this).attr("price"),
        hcode: ManagedHCode
    }));
});

$(document).on('click', '#SelectedMloShell', function(){
    $('.CanKatmanoglu').css("height", "51rem");
    $('.CanKatmanoglu2').css("height", "56.rem");
    $('.CanKatmanoglu2').hide();
    $('.HouseGarageCoord').val("");
    $('.Themeu').hide();
    $('.CanKatmanoglu').fadeIn(250);
    $('.Garajvarsa').hide();
    $('.garajSwitch').show();
    LoadGarages();
    $('.nana2').hide();
});

OpenAdminPanel = function(Houses, Realestates){
    $('.newhouse-container').fadeIn(100);
    LoadAllHouses(Houses);
    LoadPermissions();
    LoadAllRealestates(Realestates);
    LoadOptions();
    // let html = `
    // <div class="Doorxx">
    //     <div class="leman">
    //         <span style="font-size: 1.7rem;" class="Morx material-symbols-outlined">
    //             tag
    //         </span>
    //         <input id="${DoorCount}Input" class="kader" placeholder="1. Door Hash">
    //         <div id="DoorCopy" data-door="${DoorCount}" class="SagSalim">
    //             <span style="font-size: 1.7rem;" class="material-symbols-outlined">
    //                 content_copy
    //             </span>
    //         </div>
    //     </div>
    // </div>`;
    // $('#Kapicilar').html(html);
}

LoadOptions = function(){
    // let dil = '';
    // ServerLangs.forEach(option => {
    //     $('#languageSelect').append(new Option(option.text, option.value));
    // });
}

$(document).on('click', '#mainPageV', function(){
    $('#settingsPage').hide();
    $('#mainPage').fadeIn(150);
});


$(document).on('click', '.DeleteDoor', function(){
    let cemal = $(this).data("id");
    DoorCount = DoorCount - 1;
    console.log(DoorCount);
    let mmem = '#'+cemal+'Input';
    $('#DeleteDoo'+cemal).remove();
    if($(mmem).val() !== ''){
        $.post('https://0r_houses/DeleteAddedDoors', JSON.stringify({
            door: $(mmem).val()
        }));
    }
});

$(document).on('click', '#AddDoor', function(){
    DoorCount = DoorCount + 1
    let html = `
    <div id="DeleteDoo${DoorCount}" class="door-list-item">
        <div class="door-list-item-left">
            <span class="DeleteDoor material-symbols-outlined" data-id="${DoorCount}">delete</span>
        </div>
        <div class="door-list-item-right">
            <input id="${DoorCount}Input" placeholder="${DoorCount}. Door Hash" class="DoorCoordValue${DoorCount} door-list-item-right-input">
            <div id="DoorCopy" data-door="${DoorCount}" class="SagSalim door-list-item-right-copyCoord">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`;

    $('.newhousedoorlistx').append(html);
});



$(document).on('click', '.SagSalim', function(){
    $('.newhouse-createhousescreen-container').fadeOut(200);
    if(NewHouseSelectedHouseType !== 'teleport'){
        $.post('https://0r_houses/SetDoorHash', JSON.stringify({
            door: $(this).attr("data-door")
        }));
    } else {
        $.post('https://0r_houses/SetDoorCoord', JSON.stringify({
            door: $(this).attr("data-door")
        }))
    }
});

$(document).on('click', '#yikinarkadaslar', function(){
    $('.newhouse-container').hide();
    $('.newhouse-createhousescreen-container').fadeIn(200);
    LoadThemes();
    LoadGarages();
    if(GarageAyar){
        $('#garagexa').fadeIn(200);
        $('#garagexa2').fadeIn(200);
    } else {
        $('#garagexa').hide();
        $('#garagexa2').hide();
    }
});

OpenHouseCreator = function(){
    $('#root').hide();
    $('.newhouse-createhousescreen-container').fadeIn(200);
    LoadThemes();
    LoadGarages();
    if(GarageAyar){
        $('#garagexa').fadeIn(200);
        $('#garagexa2').fadeIn(200);
    } else {
        $('#garagexa').hide();
        $('#garagexa2').hide();
    }
}

$(document).on('click', '#addRealA', function(){
    $('.newhouse-container').hide();
    $('#CreateRealestate').fadeIn(200);
    $('#CennetMh').html("");
    $('#CehennemiKapat').show();
    LoadZones();
});

$(document).on('click', '#settingsNaber', function(){
    $('#mainPage').hide();
    $('#settingsPage').fadeIn(150); 
});

LoadZones = function(){
    let cemal = '';
    $('.ContextContentBro').html("");
    Object.keys(Zones).forEach(key => {
        let element = Zones[key];
        if(!element.Using){
            cemal = `
            <div id="selectZone" name="${key}"  class="FloatLeft">
                <div class="FloatLeftLeft">
                    <span class="material-symbols-outlined">
                        pin_drop
                    </span>
                </div>
                <div class="FloatLeftCenter">
                    <span class="spanlar">${element.Name}</span>
                </div>
            </div>`
        } else {
            cemal = `
            <div class="FloatLeft selectedAdayRed">
                <div class="FloatLeftLeft">
                    <span class="material-symbols-outlined">
                        pin_drop
                    </span>
                </div>
                <div class="FloatLeftCenter">
                    <span class="spanlar">${element.Name}</span>
                </div>
            </div>`
        }

        $('.ContextContentBro').append(cemal);
    });
}

$(document).on('click', '#selectZone', function(){
    isAdaySelected = $(this).hasClass('selectedAday');
    $(this).toggleClass('selectedAday');

    $.post('https://0r_houses/ResponsibleAreas', JSON.stringify({
        area: $(this).attr("name")
    }));

});

$(document).on('click', '#selectZoneV2', function(){
    isAdaySelected = $(this).hasClass('selectedAday');
    $(this).toggleClass('selectedAday');
    $.post('https://0r_houses/RemoveAreas', JSON.stringify({
        name: $(this).attr("name"),
        rcode: EditedRealEstate
    }));
});

$(document).on('click', '#createRealestateV', function(){
    let realEstateName = $('#emlakName').val();
    let realEstateMoney = $('#emlakMoney').val();
    let realEstateJobName = $('#emlakJobName').val();
    let accessCoordinate = $('#accesscoord').val();

    $.post('https://0r_houses/CreateRealEstate', JSON.stringify({
        rname: realEstateName,
        rjob: realEstateJobName,
        rmoney: realEstateMoney,
        raccess: accessCoordinate,
        area: isAdaySelected
    }), function(cb){
        $('.ContentCenter input').val("");
        $('#CreateRealestate').hide();
    });
});

$(document).on('click', '#KapatOlusturma', function(){
    $('#CreateRealestate').hide();
    $('.newhouse-container').fadeIn(250);
}),

LoadThemes = function(){
    let html = '';
    $('#newHouseThemes').html("");
    for (let index = 0; index < Themes.length; index++) {
        const element = Themes[index];
        html = `
        <div id="SelectTheme" data-id="${index+1}" data-garage="${element.Garage}" data-theme="${element.Name}" class="newhouse-theme-list-item">
            <img src="assets/${element.Image}" alt="House Theme">
            <div class="overlay">
                <div class="text">${Lang["select"]}</div>
            </div>
        </div>`

        $('#newHouseThemes').append(html);
    }
}

LoadGarages = function(){
    let html = '';
    $('.houseGarageThemes').html("");
    for (let index = 0; index < GarageThemes.length; index++) {
        const element = GarageThemes[index];
        if(element.InHouse === false){
            html = `
            <div id="SelectGarageTheme" data-id="${index+1}" data-garage="${element.InHouse}" garage-name="${element.GarageLabel}" class="newhouse-theme-list-item">
                <img src="assets/${element.GarageThemeImage}" alt="House Theme">
                <div class="overlay">
                    <div class="text">${element.GarageLabel}</div>
                </div>
            </div>`
            $('.houseGarageThemes').append(html);
        }
    }
}

$(document).on('click', '#SelectGarageTheme', function(){
    if(SelectedGarageTheme !== null && SelectedGarageTheme.hasClass('selected-theme')){
        SelectedGarageTheme.removeClass('selected-theme');
    }

    var ThemeID = parseFloat($(this).attr("data-id"));
    SelectedGarageTheme = $(this);
    SelectedGarageName = SelectedGarageTheme.attr("garage-name");
    SelectedGarageTheme.addClass('selected-theme');
});

$(document).on('click', '#closeRahat', function(){
    CloseWeb();
});

$(document).on('click', '#exportMoney', function(){
    TypeExport = 'deposit'
    $('#withx').removeClass('SelectedRound');
    $(this).addClass('SelectedRound');
});

$(document).on('click', '#withx', function(){
    TypeExport = 'withdraw'
    $('#exportMoney').removeClass('SelectedRound');
    $(this).addClass('SelectedRound');
});

$(document).on('click', '#parayatir', function(){
    $.post('https://0r_houses/DepositOrWith', JSON.stringify({
        money: $('#miqtar').val(),
        rcode: OpenedReal,
        type: TypeExport
    }), function(cb){
        $('#totalRealMoney').html(Cover(cb.total));
        LoadMoneyLog(cb.moneylog);
    })
});

$(document).on('click', '#namereal', function(){
    $.post('https://0r_houses/SetRealName', JSON.stringify({
        name: $('#realnameb').val(),
        rcode: OpenedReal
    }), function(data){
        $('#emlakad').html(data);
    });
});

LoadMoneyLog = function(data){
    var dat = '';
    if(data !== undefined){
        data.reverse();
        data.forEach(element => {
            if(element.type == 'deposit'){
                dat += `
                <div class="FinanceLog">
                    <div class="FinanceType">
                        <span class="material-symbols-outlined">
                            trending_up
                            </span>
                    </div>
                    <div class="FinanceAmount">
                    <p>+${Cover(element.money)}</p>
                    </div>
                </div>`
            } else {
                dat += `
                <div class="FinanceLog">
                    <div class="FinanceType">
                        <span class="material-symbols-outlined">
                            trending_down
                            </span>
                    </div>
                    <div class="FinanceAmount">
                    <p>-${Cover(element.money)}</p>
                    </div>
                </div>`
            }
        });
    }

    $('#Miniklog').html(dat);
}

$(document).on('click', '#SelectTheme', function(){
    if(SelectedTheme !== null){
        if(SelectedTheme.hasClass('selected-theme')){
            SelectedTheme.removeClass('selected-theme');
        }
    }

    var ThemeID = parseFloat($(this).attr("data-id"));
    SelectedTheme = $(this);
    SelectedThemeName = $(this).attr("data-theme")
    SelectedTheme.addClass('selected-theme');

    if($(this).attr("data-garage") == "true"){
        GarageActive = true;
        let hem = `
        <div id="SelectGarageTheme" data-id="1" data-garage="1" garage-name="${SelectedThemeName}" class="newhouse-theme-list-item">
            <img src="assets/garage.png"" alt="House Theme">
            <div class="overlay">
                <div class="text">${SelectedThemeName}</div>
            </div>
        </div>`;

        $("#SelectGarageTheme").addClass("selected-theme");
        SelectedGarageName = SelectedThemeName
        var checkbox = document.querySelector('.houseHasGarage');
        checkbox.checked = true;
        $('.houseGarageThemes').html(hem);
    } else {
        SelectedGarageName = 'nogarage';
        LoadGarages();
        var checkbox = document.querySelector('.houseHasGarage');
        checkbox.checked = false;
        $("#SelectGarageTheme").removeClass("selected-theme");
    }
});

$(document).on('change', '#cevirOnu', function() {
    GarageActive = $(this).prop('checked'); 
    if (GarageActive === false) {
        $('.Themeu').fadeOut(350);
        $('.Garajvarsa').fadeOut(150);
        $('.CanKatmanoglu2').css("height", "44.5rem")
    } else {
        $('.CanKatmanoglu2').css("height", "57.5rem")
        $('.Themeu').fadeIn(350).css("display", "flex");
        $('.Garajvarsa').fadeIn(150);
    }
});

$(document).on('change', '#cevirOnu2', function() {
    GarageActive = $(this).prop('checked'); 
    if (GarageActive === false) {
        $('.Themeu').fadeOut(350);
        $('.Garajvarsa').fadeOut(150);
        $('.CanKatmanoglu').css("height", "51rem")
    } else {
        $('.CanKatmanoglu').css("height", "64.2rem")
        $('.Themeu').fadeIn(350).css("display", "flex");
        $('.Garajvarsa').fadeIn(150);
    }
});

var memeBox = document.getElementById('hermes');

// Shift tuşunu basmak için işlev
function pressShiftKey() {
    var shiftEvent = new KeyboardEvent('keydown', { key: 'Shift' });
    document.dispatchEvent(shiftEvent);
}

// Meme kutusuna imleç girdiğinde shift tuşunu otomatik olarak bas
memeBox.addEventListener('mouseenter', function(event) {
    pressShiftKey();
});

CloseWeb = function(){
    SelectedCoordInput = null;
    EditType = null;
    $('.CanKatmanoglu').css("height", "51rem");
    $('.NewManagement').fadeOut(250);
    $('.CanKatmanoglu2').css("height", "56.rem");
    $('.nana2').hide();
    EditedRealEstate = null;
    SelectedThemeName = null;
    $('.Themeu').hide();
    $('.HouseGarageMenu').fadeOut(150);
    $('#RealEstate').hide();
    $('#CreateRealestate').fadeOut(100);
    $('#ChoosePlayerScreen').hide();
    $('#BuyHouseScreen').fadeOut(300);
    $('#NewEditHouseMenu').fadeOut(300);
    $('#HouseManagementPanel').fadeOut(350);
    $('#HouseEditMenu').fadeOut(150);
    $('.newhouse-container').fadeOut(100);
    $('.newhouse-createhousescreen-container').fadeOut(200);
    DoorCount = 1
    if(!playerInEditor){
        $('.HouseObjectEditor').fadeOut(150);
        $.post('https://0r_houses/CloseUI', JSON.stringify({}))
    }
}

document.onkeyup = function(data){
    if (data.which == 27){
        CloseWeb();
    }
}

$(document).on('click', '#closeHouseMng', function(){
    CloseWeb();
});

$(document).on('click', '#DoorCoordCopy', function(){
    $('#NewCreateHouseScreen').fadeOut(200);
    $.post('https://0r_houses/SetDoorCoord', JSON.stringify({}))
});

CheckEmptyDoorInputs = function(){
    var check = false 

    for (let index = 0; index < DoorCount; index++) {
        let getInput = $('#'+(index+1)+'Input').val();
        if(getInput === ''){
            check = true
        }    
    }

    return check;
}

OpenRealEstate = function(data){
    $('#RealEstate').fadeIn(250);
    $('#emlakad').html(data.data.name);
    $('#caseBoxMoney').html(Lang["totalMoney"]);
    $('#caseBoxValue').html(Cover(data.data.money));
    $('#totalRealMoney').html(Cover(data.data.money));
    $('#dashboardString').html(Lang["dashboardString"]);
    $('#realnameb').val(data.data.name);
    $('#HouseString').html(Lang["houses"]);
    $('#houselexr').html(Lang["houses"]);
    $('#empString').html(Lang["empString"]);
    $('#houseListing').html(Lang["houseListing"]);
    $('#emploo').html(Lang["empString"]);
    $('#overbuew').html(Lang["overview"]);
    $('#recentSalesler').html(Lang["recentSalesler"]);
    $('#financeStr').html(Lang["financeStr"]);
    $('#emploleler').html(Lang["empString"] + '('+ RealEstateEmployees.length +')');
    $('#setro').html(Lang["settings"]);
    $('#kacisci').html(RealEstateEmployees.length);
    $('#adminNameBro').html(data.player.name);
    let img = 'pimg/'+IdentifierConverter(data.player.identifier);
    $('#adminSrc').attr("src", img)
    $('#totalEv').html(data.houseCount);
    $('#manastir').html(Lang["managementMenuString"]);
    LoadRealEstateHouses(data.houses);
    LoadRealEstateRecentSales();
    LoadMainHouses(data.houses);
    LoadAllPlays();
    LoadMoneyLog(Real.moneylogs);
    LoadEmpReals(RealEstateEmployees)
};

LoadEmpReals = function(data){
    let dc = '';
    $('.Siralalar').html("");
    data.forEach(element => {
        let img = 'pimg/'+IdentifierConverter(element.identifier);
        dc += `
        <div class="pOne">
            <div class="pOneleft">
                <img src="${img}">
            </div>
            <div class="poneright">
                <h4>${element.name}</h4>
                <h5>${element.job} - ${element.grade}</h5>

                <div id="DeleteJob" ident="${element.identifier}" class="leftKap"></div>
            </div>
        </div>`
    });

    $('.Siralalar').html(dc);
}

$(document).on('click', '#transferReal', function(){
    MenuType = 'realTransfer'
    $.post('https://0r_houses/SetRealNewOwner', JSON.stringify({
        rcode: OpenedReal
    }), function(data){
        Players = data.cba
        $('#RealEstate').fadeOut(250);
        LoadActivePlayers(data.cba, data.name, 'transferReal');
    });
});

LoadMainHouses = function(data){
    let dt = ''
    data.forEach(element => {
        if(element.oname == undefined){
            element.oname = Lang.noOwner;
        }
        let img = 'pimg/'+IdentifierConverter(element.identifier);
        dt += `
        <div class="TheHouse">
        <div class="TheColluk"></div>
            <div class="LeftResim">
                <img src="${element.img}">
            </div>
            <div class="DoluDolu">
                <span class="spanTheName">
                    ${element.name}
                </span><br>
                <span class="spanTheHaha">
                    ${element.address}
                </span>
                <span class="RemoteHouse">
                ${Lang["houseNameString"]}
                </span>
                <div class="Ramo">
                    <div class="Ramox">
                        <img src="${img}">
                    </div>
                    <div class="GeriX">
                        <p>${element.oname}</p>
                    </div>
                </div>
                <div id="editHouseData" ix="${element.hcode}" class="EditButx">
                    <svg style="padding: 3.5px;" xmlns="https://www.w3.org/2000/svg" width="15" height="14" viewBox="0 0 15 14" fill="none">
                        <path d="M2.25 11.3333H3.14062L9.25 5.63125L8.35938 4.8L2.25 10.5021V11.3333ZM1 12.5V10.0208L9.25 2.33542C9.375 2.22847 9.51302 2.14583 9.66406 2.0875C9.8151 2.02917 9.97396 2 10.1406 2C10.3073 2 10.4688 2.02917 10.625 2.0875C10.7812 2.14583 10.9167 2.23333 11.0312 2.35L11.8906 3.16667C12.0156 3.27361 12.1068 3.4 12.1641 3.54583C12.2214 3.69167 12.25 3.8375 12.25 3.98333C12.25 4.13889 12.2214 4.28715 12.1641 4.42812C12.1068 4.5691 12.0156 4.69792 11.8906 4.81458L3.65625 12.5H1ZM8.79688 5.22292L8.35938 4.8L9.25 5.63125L8.79688 5.22292Z" fill="black"/>
                    </svg>
                </div>
            </div>
        </div>`
    });

    $('.HouserList').html(dt);
}

LoadRealEstateRecentSales = function(){
    let camci = '';
    RecentSalesData.forEach(element => {
        let img = 'pimg/'+IdentifierConverter(element.identifier);
        camci += `
        <div class="RecentSaleX">
            <div class="fenerbahce">
                <img src="${img}">
            </div>
            
            <div class="bol">
                <h4>${element.playername}</h4>
                <h5>${element.housename}</h5>
                <h5 style="margin-top: .5rem">$${element.houseprice}</h5>
            </div>
        </div>`
    });

    $('.RecentSaleList').html(camci);
}

OpenHouseManagement = function(data){
    Framework = data.Framework;
    EditedHouseHCode = data.house.hcode;
    HouseObjects = data.objHouses;
    houseRentable = data.house.rentable;
    ManagedHouse = data.house;
    $('.NewManagement').fadeIn(350);
    $('#manageYourHouse').html(Lang["manageYourHouse"]);
    $('#housname').html(Lang["houseNameString"]);
    $('#houhname').html(data.house.name);
    $('#updateblipsString').html(Lang["updateblipsString"])
    $('#updateblips').html(Lang["updateblips"]);
    $('#keyliststring').html(Lang["keyliststring"]);
    $('#houseNameBro').val(data.house.name);
    $('#stashWeightsBro').html(Lang["UpdateStashWeight"]);
    $('#changeBro').html(Lang["changeBro"]);
    $('#choosep').html(Lang["choosep"]);
    $('.ogz').html(Lang["transfer"]);
    $('#transferowner').html(Lang["transferowner"]);
    $('#rentpart4').html(Lang["rentpart4"]);
    $('#kalanlar2').html(Lang["kalanlar2"]);
    $('#alarmstring').html(Lang["alarmstring"]);
    $('#keySettings').html(Lang["keySettings"]);
    $('#findik').html(Lang["findik"]);
    $('#keyDesc').html(Lang["keyDesc"]);
    $('#changeKeyHouse').html(Lang["changeKeyHouse"] + ' $ ' + data.changePrice);
    $('#copyKeyHouse').html(Lang["copyKeyHouse"] + ' $ ' + data.copyPrice);
    $('#policereport').html(Lang["policereport"]);
    $('#receivenotify').html(Lang["receivenotify"]);
    $('#AudibleAlarm').html(Lang["AudibleAlarm"]);
    $('#stashPriceInfo').html(data.stashPriceInfo);
    $('#buyfet').html(Lang["buyfet"]);
    $('#cghbf').html(Lang["notundo"]);
    $('#updatest').html(Lang["updatest"]);
    $('#alarmpricex').html(data.features.AlarmSystem);
    $('#transferbro').html(Lang["transferbro"]);
    $('#transfor').html(Lang["transfer"]);
    $('#transferinfo').html(Lang["transferinfo"]);
    $('#histenant').html(Lang["noTenants"]);
    $('#openEditor').html(Lang["openEditor"]);
    $('#cghb').html(data.alarminfo);
    $('#kalanlar').html(data.dayInfo);

    if(data.house.alarmsystem === 0){
        $('#alarmpart').html(`
        <div id="buyAlarm" class="notinstall">
            <span class="material-symbols-outlined">
                attach_money
            </span> &nbsp; <span>${Lang["buyfet"]} - <span>$${data.features.AlarmSystem}</span></span>
        </div>`)
    } else {
        $('#alarmpart').html(`
        <div class="notinstall">
            <span class="material-symbols-outlined">
                check
            </span> &nbsp; <span>${Lang["bought"]} - <span>$${data.features.AlarmSystem}</span></span>
        </div>`)
    }

    if(data.house.rentable === 1){
        $('.kiralanabilir').removeClass('unrentable')
        $('.kiralanabilir').addClass('rentable')
    } else {
        $('.kiralanabilir').removeClass('rentable')
        $('.kiralanabilir').addClass('unrentable')
    }

    if(data.house.main === 'noselected'){
        $('#HouseThemeCheck').fadeOut(150);
    } else {
        $('#HouseThemeCheck').fadeIn(150);
        LoadHoseThemeFor(data.house.ipl, data.themes)
    }

    if(data.house.garageth !== 0 && data.house.main !== 'GarageHouse'){
        $('#GarageThemeCheck').fadeIn(100);
        LoadGarageThemeFor();
    } else {
        $('#GarageThemeCheck').fadeOut(100);
    }

    if(data.metadata === false){
        $('#KeyListHouse').fadeIn(150);
        LoadHouseKeys(data.house.hkeys);
    } else {
        $('#KeyListHouse').fadeOut(150);
        $('#metadatekeys').fadeIn(250);
    }

    if(data.house.tenant === undefined){
        $('#RentalPart').fadeOut(150);
    } else {
        $('#RentalPart').fadeIn(150);
        LoadRentalInfos(data);
    }

    LoadAllRenks(ColorsBros);
}

$(document).on('click', '#copyHouseKeyBut', function(){
    $.post('https://0r_houses/NewHouseKey', JSON.stringify({
        hcode: ManagedHCode,
        type: 'copy'
    }))
});

$(document).on('click', '#changeHouseKeyBut', function(){
    $.post('https://0r_houses/NewHouseKey', JSON.stringify({
        hcode: ManagedHCode,
        type: 'change',

    }))
});

$(document).on('click', '.kiralanabilir', function(){
    if(houseRentable == 0){
        houseRentable = 1
        $('.kiralanabilir').removeClass('unrentable')
        $('.kiralanabilir').addClass('rentable');
        $('#resxq').html(Lang["rentpart4"])
    } else {
        houseRentable = 0
        $('.kiralanabilir').removeClass('rentable')
        $('.kiralanabilir').addClass('unrentable');
        $('#resxq').html(Lang["unrentable"]);
    }

    UpdateHouseData('rentable', ManagedHCode, houseRentable)
});

$(document).on('click', '#OpenHouseEditor', function(){
    $('.NewManagement').fadeOut(150);

    $.post('https://0r_houses/OpenHouseEditor', JSON.stringify({
        hcode: ManagedHCode
    }), function(data){
        OpenHouseEditor(ManagedHCode, data)
    });
});

CloseHouseEditor = function(){
    $('#HouseEditMenu').fadeOut(150);
    $('.HouseObjectEditor').fadeOut(250);
}

OpenHouseEditor = function(hcode, data){
    $.post('https://0r_houses/SetBlur', JSON.stringify({}));
    // $('#root').show();
    $('#furnitureList').html(Lang["furnitureList"]);
    $('#furnix').html(Lang["furnix"]);
    $('#saveStr').html(Lang["saveStr"]);
    $('#editHouseBut').html(Lang["EditItems"])
    $('#undostr').html(Lang["undostr"]);
    $('#redostr').html(Lang["redostr"]);
    $('#discardstr').html(Lang["discardstr"]);
    $('#objectstr').html(Lang["objectstr"]);
    $('#objectinfo').html(Lang["objectinfo"]);
    $('#HouseEditMenu').fadeIn(150);
    Objects = data
};

$(document).on('click', '#duzenleEv', function(){
    $.post('https://0r_houses/ActivateItemEdit', JSON.stringify({
        hcode: ManagedHCode
    }), function(cb){
        $('#showCloseDuzenle').css("display", "flex");
        $('#closeeditorx').html(cb);
    });
});

$(document).on('click', '#search', function(){
    $(this).animate({width: '300px'}, 'slow'); // Div'i genişlet
    $(this).find('span').css('float', 'left'); // Span'ı en sola hizala
});

$(document).on('click', '#transfermenu', function(){
    $('.NewManagement').fadeOut(150);
    MenuType = 'transfer'
    $.post('https://0r_houses/TransferHouse', JSON.stringify({
        hcode : ManagedHCode
    }), function(cb){
        Players = cb.cba
        LoadActivePlayers(cb.cba, cb.name, 'transfer');
    });
});

LoadRentalInfos = function(data){
    // $('#renterstring').html(Lang["renterstring"]);
    // $('#rentdatestr').html(Lang["rentdatestr"]);
    // $('#duedatestr').html(Lang["duedatestr"]);
    // $('#rentPricestr').html(Lang["rentPricestr"]);
    $('.tenantBoxRightSpan').html(data.house.tenantName);
    // $('#rentdatev').html(data.house.date);
    // $('#duedatet').html(data.house.duedate);
    // $('#duedatet').html(data.house.duedate);
    $('.tenantBoxMikeTyson').html('$'+data.house.payamount);
    // $('.KalanDay').html(data.gun);
    $('#agreement').html('$'+data.agreement);
    $('#terminate').html(Lang["terminate"])
}

$(document).on('click', '#saveHouseName', function(){
    UpdateHouseData('name', ManagedHCode, $('#houseNameBro').val())
});

$(document).ready(function(){
    $('#stashvw').on('input', function() {
        var deger = parseFloat($(this).val());
        hesap = (deger * DefaultStashDollar)
        $('#stashPriceG').html(hesap);
    });
});

$(document).on('click', '#kontrolet', function(){
    let weight = parseFloat($('#stashvw').val());
    UpdateHouseData('stash', ManagedHCode, weight, hesap)
});

$(document).on('click', '#buyAlarm', function(){
    $.post('https://0r_houses/BuyAlarmHouse', JSON.stringify({
        hcode: ManagedHCode
    }))
});

LoadHouseKeys = function(keys){
    let cemler = '';
    $('#KeyListHouse').html("");
    for (var key in keys) {
        if (keys.hasOwnProperty(key)) {
            const element = keys[key];
            let img = 'pimg/'+IdentifierConverter(element.identifier);
            let typex = Lang["host"];
            if (element.type !== 'buyAll'){
                typex = Lang["tenant"];
            } else if(element.type === 'guest'){
                typex = Lang["guest"];
            }
            let rahmx = '';
            rahmx = ` 
            <div class="newplayer">
                <div class="newplayerone">
                    <img src="${img}">
                </div>
                <div class="newptwo">
                    <h5>${element.name}</h5>
                    <h4>${typex}</h4>
                    <div class="remove"></div>
                </div>
            </div>`
            $('#KeyListHouse').append(rahmx);
        }
        
    }
} 

LoadHoseThemeFor = function(houseTheme, allThemes){
    var rahmx = '';
    $('#HouseThemeCheck').html("");
    for (var key in allThemes) {
        if (allThemes.hasOwnProperty(key)) {
            const element = allThemes[key]
            rahmx += `
            <div id="LoadNewTheme" thm="${element.ipl}" class="housethemeyus">
                <img src="./housedata/${element.img}">
            </div>`           
        }
    }

    $('#HouseThemeCheck').html(rahmx);
}

LoadGarageThemeFor = function(){
    var rahmx = '';
    $('#GarageThemeCheck').html("");

    for (let index = 1; index < 14; index++) {
        rahmx += `
        <div id="LoadNewGarageTheme" thm="${index}" class="housethemeyus">
            <img src="https://raw.githubusercontent.com/kibradev/data/main/house/${index}_garage.png">
        </div>`           
    }

    $('#GarageThemeCheck').html(rahmx);
}

$(document).on('click', '#LoadNewTheme', function(){
    $.post('https://0r_houses/SetHouseNewIpl', JSON.stringify({
        ipl: $(this).attr("thm"),
        hcode: ManagedHCode
    }))
});

$(document).on('click', '#LoadNewGarageTheme', function(){
    $.post('https://0r_houses/SetHouseNewIplGarage', JSON.stringify({
        ipl: $(this).attr("thm"),
        hcode: ManagedHCode
    }), function(){
        $('.NewManagement').fadeOut(350);
        $.post('https://0r_houses/CloseUI', JSON.stringify({}))
    })
});


LoadAllRenks = function(ColorsBros){
    $('.renkhax').html("");
    for (var key in ColorsBros) {
        if (ColorsBros.hasOwnProperty(key)) {
            let rahmx = `<div id="renkSec" renkid="${key}" style="background: ${ColorsBros[key].color}" class="ColorBox-Int"></div>`
            $('.renkhax').append(rahmx);
        }
    }
}

$(document).on('click', '#renkSec', function(){
    UpdateHouseData('blipcolor', ManagedHCode, parseFloat($(this).attr("renkid")));
});

UpdateHouseData = function(type, hcode, value, money){
    if(money == undefined){money = 0}
    $.post('https://0r_houses/UpdateHouseData', JSON.stringify({
        type: type,
        value: value,
        hcode: hcode,
        money: money
    }))
}

LoadRealEstateHouses = function(data){
    $('.RecentSaleList2').html("");
    data.forEach(element => {
        let html = `
        <div id="updateHouseBro" ix="${element.hcode}" class="RecentSaleXX">
            <img src="${element.img}">
            <h1 class="TheHous">${element.name}</h1>
            <h2 class="HouseLocation">
                <svg xmlns="https://www.w3.org/2000/svg" width="5" height="8" viewBox="0 0 5 8" fill="none">
                    <path d="M2.49989 0C1.12144 0 0 1.16769 0 2.60283C0 3.98428 2.26819 7.21183 2.36477 7.34851L2.45491 7.47621C2.46545 7.49122 2.48223 7.5 2.49989 7.5C2.51782 7.5 2.5345 7.49122 2.54515 7.47621L2.63523 7.34851C2.73186 7.21183 5 3.98428 5 2.60283C5 1.16769 3.87838 0 2.49989 0ZM2.49989 1.6705C2.9938 1.6705 3.39542 2.08865 3.39542 2.60283C3.39542 3.11675 2.99378 3.53516 2.49989 3.53516C2.00628 3.53516 1.60436 3.11675 1.60436 2.60283C1.60436 2.08865 2.00626 1.6705 2.49989 1.6705Z" fill="#31C992"/>
                </svg> ${element.address}
            </h2>
            <div class="hizala">
                <div class="TheInfo">
                    <span class="BayHeader">
                        ${Lang["AdType"]}
                    </span>
                    <span class="BayText">
                        ${Lang["ForSale"]}
                    </span>
                </div>
                <div class="TheInfo">
                    <span class="BayHeader">
                        ${Lang["owner"]}
                    </span>
                    <span class="BayText">
                        ${element.oname}
                    </span>
                </div>
            </div>
        </div>`
        $('.RecentSaleList2').append(html);
    });
};

$(document).on('click', '#updateHouseBro', function(){
    $.post('https://0r_houses/UpdateHouseDataX', JSON.stringify({
        hcode: $(this).attr("ix")
    }), function(data){
        $('#RealEstate').hide();
        EditType = 'reales'
        LoadHouseEditData(data);
    });
});

$(document).on('click', '#editHouseData', function(){
    $.post('https://0r_houses/UpdateHouseDataX', JSON.stringify({
        hcode: $(this).attr("ix")
    }), function(data){
        $('#RealEstate').hide();
        EditType = 'reales'
        LoadHouseEditData(data);
    });
});




document.addEventListener('DOMContentLoaded', function() {
    document.getElementById('houseNameReal').addEventListener('input', function() {
        var keyword = this.value.toLowerCase(); 
        var matchedHouseHTML = ''; 

        RealHouses.forEach(function(house) {
            var name = house.name.toLowerCase();
            var label = house.address.toLowerCase();

            if (name.includes(keyword) || label.includes(keyword)) {
                var houseHTML = `<div id="updateHouseBro" ix="${house.hcode}" class="RecentSaleXX">`;
                houseHTML += `<img src="${house.img}">`;
                houseHTML += '<h1 class="TheHous">' + house.name + '</h1>';
                houseHTML += '<h2 class="HouseLocation">';
                houseHTML += '<span>' + house.address + '</span>';
                houseHTML += '</h2>';
                houseHTML += '<div class="hizala">';
                houseHTML += '<div class="TheInfo">';
                houseHTML += '<span class="BayHeader">' + Lang["AdType"] + '</span>';
                houseHTML += '<span class="BayText">' + Lang["ForSale"] + '</span>';
                houseHTML += '</div>';
                houseHTML += '<div class="TheInfo">';
                houseHTML += '<span class="BayHeader">' + Lang["owner"] + '</span>';
                houseHTML += '<span class="BayText">' + house.oname + '</span>';
                houseHTML += '</div>';
                houseHTML += '</div>';
                houseHTML += '</div>';
        
                matchedHouseHTML += houseHTML;
            }
        });

        document.querySelector('.RecentSaleList2').innerHTML = matchedHouseHTML;
    });

    document.getElementById('houseNameData').addEventListener('input', function() {
        var keyword = this.value.toLowerCase(); 
        var matchedHouseHTML = ''; 

        RealHouses.forEach(function(house) {
            var name = house.name.toLowerCase();
            var label = house.address.toLowerCase();
            let pimg = 'pimg/'+IdentifierConverter(house.owner)
            if (name.includes(keyword) || label.includes(keyword)) {
                var houseHTML = `<div class="TheHouse">`;
                houseHTML += `<div class="TheColluk"></div>`;
                houseHTML += `<div class="LeftResim">`;
                houseHTML += `<img src="${house.img}">`;
                houseHTML += `</div>`;
                houseHTML += `<div class="DoluDolu">`;
                houseHTML += `<span class="spanTheName">${house.name}</span><br>`;
                houseHTML += `<span class="spanTheHaha">${house.address}</span>`;
                houseHTML += `<span class="RemoteHouse">${Lang["houseNameString"]}</span>`;
                houseHTML += `<div class="Ramo">`;
                houseHTML += `<div class="Ramox">`;
                houseHTML += `<img src="${pimg}">`;
                houseHTML += `</div>`;
                houseHTML += `<div class="GeriX">`;
                houseHTML += `<p>${house.oname}</p>`;
                houseHTML += `</div>`;
                houseHTML += `</div>`;
                houseHTML += `<div id="editHouseData" ix="${house.hcode}" class="EditButx">`;
                houseHTML += `<svg style="padding: 3.5px;" xmlns="https://www.w3.org/2000/svg" width="15" height="14" viewBox="0 0 15 14" fill="none">`;
                houseHTML += `<path d="M2.25 11.3333H3.14062L9.25 5.63125L8.35938 4.8L2.25 10.5021V11.3333ZM1 12.5V10.0208L9.25 2.33542C9.375 2.22847 9.51302 2.14583 9.66406 2.0875C9.8151 2.02917 9.97396 2 10.1406 2C10.3073 2 10.4688 2.02917 10.625 2.0875C10.7812 2.14583 10.9167 2.23333 11.0312 2.35L11.8906 3.16667C12.0156 3.27361 12.1068 3.4 12.1641 3.54583C12.2214 3.69167 12.25 3.8375 12.25 3.98333C12.25 4.13889 12.2214 4.28715 12.1641 4.42812C12.1068 4.5691 12.0156 4.69792 11.8906 4.81458L3.65625 12.5H1ZM8.79688 5.22292L8.35938 4.8L9.25 5.63125L8.79688 5.22292Z" fill="black"/>`;
                houseHTML += `</svg>`;
                houseHTML += `</div>`;
                houseHTML += `</div>`;
                houseHTML += `</div>`;
        
                matchedHouseHTML += houseHTML;
            }
        });

        document.querySelector('.HouserList').innerHTML = matchedHouseHTML;
    });
});


$(document).on('click', '#CreateHouseMlo', function(){
    let evPrice = $('#HousePriceMlo').val();
    let evImg = $('.HouseImgMlo').val();
    let evStash = $('#HouseStashMlo').val();
    let evWardrobe = $('#HouseWardrobeMlo').val();
    let evDiscount = $('#HouseDiscountMlo').val();
    let evName = $('.HouseNameV').val();
    let evDoors = CheckEmptyDoorInputs();
    
    $.post('https://0r_houses/CreateNewHouse', JSON.stringify({
        evPrice: evPrice,
        evImg: evImg,
        evStash: evStash,
        evWardrobe: evWardrobe,
        evTheme: SelectedThemeName,
        evIPL: 'noipl',
        evName: evName,
        evDoors: evDoors,
        evGarage: $('#cevirOnu2').prop('checked'),
        evGarageTheme: SelectedGarageName,
        evType: 'mlo',
        evDiscount: evDiscount
    }), function(callback){
        CloseWeb();
        $('#HousePriceMlo').val("");
        $('.HouseImgMlo').val("");
        $('#HouseStashMlo').val("");
        $('#HouseWardrobeMlo').val("");
        $('#HouseDiscountMlo').val("");
        $('.HouseNameV').val("");
    });

    $('.ContentCenter input').val("");
});

$(document).on('click', '#Menu', function(){
    $('.RMenu-Item').removeClass('RMenu-Selected');
    if(CurrentMenu !== null){
        $('#'+CurrentMenu).hide();
    }

    var gel = $(this).attr("data");
    CurrentMenu = gel;

    $('#'+CurrentMenu).addClass('RMenu-Selected').show(); // Sayfayı görünür hale getir
});


$(document).on('click', '#CreateHouseTeleport', function(){
    let evPrice = $('#HousePriceTeleport').val();
    let evImg = $('#HouseImgTeleport').val();
    let evName = $('#HouseNameV').val();
    let evDoors = $('#DoorCoordValue').val();
    let evDiscount = $('#HouseDiscountTeleport').val();
    let manyak = 'noipl';

    $.post('https://0r_houses/CreateNewHouse', JSON.stringify({
        evPrice: evPrice,
        evImg: evImg,
        evName: evName,
        evTheme: SelectedThemeName,
        evIPL: manyak,
        evGarage: GarageActive,
        evGarageTheme: SelectedGarageName,
        evType: 'teleport',
        evDoors: evDoors,
        evDiscount: evDiscount
    }), function(callback){ 
        CloseWeb();
        $('#DoorCoordValue').val("");
        $('#HousePriceTeleport').val("");
        $('#HouseDiscountTeleport').val("");
        $('#HouseNameV').val("");
        $('#HouseImgTeleport').val("");
        $('#HouseGarageCoord').val("");
    });
});

$(document).on('click', '#newHouseTeleportPart', function(){
    $('#houseMloPart').hide();
    $('.newhousename').val("");
    LoadGarages();
    $('#newHouseMloPart').css('color', '#959595');
    $(this).css('color', '#5ECEA8');
    $('.newhouseprice').val("");
    $('.HouseImgMlo').val("");
    $('.newhousediscount').val("");
    NewHouseSelectedHouseType = 'teleport';
    $('#houseTeleportPart').fadeIn(150);
    DoorCount = 1
    $('.newhousedoorlistx').html(`<div class="door-list-item">
        <div class="door-list-item-left">
            <span class="material-symbols-outlined">tag</span>
        </div>
        <div class="door-list-item-right">
            <input class="DoorCoordValue1 door-list-item-right-input" placeholder="1. Enter Door">
            <div data-door="1" class="SagSalim door-list-item-right-copyCoord">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`);
    $.post('https://0r_houses/ResetData', JSON.stringify({}))
});

$(document).on('click', '#newHouseMloPart', function(){
    $('#houseTeleportPart').hide();
    $('.newhousename').val("");
    LoadGarages();
    $('.newhouseprice').val("");
    $('.HouseImgMlo').val("");
    $('.newhousediscount').val("");
    $('#newHouseTeleportPart').css("color", "#959595");
    $(this).css('color', "#5ECEA8");
    NewHouseSelectedHouseType = 'mlo'
    DoorCount = 1
    $('#houseMloPart').fadeIn(150);
    $('.newhousedoorlistx').html(`<div class="door-list-item">
        <div class="door-list-item-left">
            <span class="material-symbols-outlined">tag</span>
        </div>
        <div class="door-list-item-right">
            <input id="1Input" class="door-list-item-right-input" placeholder="1. Enter Door">
            <div data-door="1" class="SagSalim door-list-item-right-copyCoord">
                <span class="material-symbols-outlined">
                    content_copy
                </span>
            </div>
        </div>
    </div>`);
});

$(document).on('click', '#HouseStashCoordCopy', function(){
    SelectedCoordInput = '#HouseStashMlo';
    $('.newhouse-createhousescreen-container').fadeOut(200);
    $.post('https://0r_houses/SetCoordEditor', JSON.stringify({
        type: 'stash'
    }))
});

$(document).on('click', '#HouseWardrobeMlo', function(){
    SelectedCoordInput = '#HouseWardrobeCoordCopy';
    $('.newhouse-createhousescreen-container').fadeOut(200);
    $.post('https://0r_houses/SetCoordEditor', JSON.stringify({
        type: 'wardrobe'
    }))
});

$(document).on('click', '.HouseGarageCoordCopy', function(){
    SelectedCoordInput = '.HouseGarageCoord';
    $('.newhouse-createhousescreen-container').fadeOut(200);
    $.post('https://0r_houses/SetCoordEditor', JSON.stringify({
        type: 'garagecoord'
    }))
});

$(document).on('click', '.photo', function(){
    SelectedCoordInput = '.HouseImgMlo';
    $('.newhouse-createhousescreen-container').fadeOut(200);
    $.post('https://0r_houses/HouseImgTake', JSON.stringify({
        type: 'img',
        input: 'HouseImgMlo'
    }));
});

$(document).on('click', '.photo2', function(){
    SelectedCoordInput = '.HouseImgMlo';
    $('#NewCreateHouseScreen').fadeOut(200);
    $.post('https://0r_houses/HouseImgTake', JSON.stringify({
        type: 'img',
        input: 'HouseImgTeleport'
    }));
});