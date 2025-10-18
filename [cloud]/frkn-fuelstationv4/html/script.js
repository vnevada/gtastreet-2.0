jsData = ""
myFuel = ""
menuType = ""
parse = ""
myFuel = ""
changeFuelType = ""
auth = ""
changePriceInput = ""
electric = false
defaultPage = 1
sliceNumber = 3
firstSlice = 0
currentPrice = 0
fillLiter = 0
fuelLiter = 70
openNotify = false
refuelType = "basic"
setData = []
fuelLevel = 0



window.addEventListener("message", function (e) {
  $("body").fadeIn(500);
  e = e.data
  switch (e.action) {
      case "BUY_GAS":
        return buyGas(e.data)
      case "BUY_FUEL":
        jsData = e.data
        return buyFuel(e.data)
      case "BOSS_MENU":
        myFuel = e.data
        menuType = e.data.type
        myFuel = e.data
        return bossMenu(e.data)
      case "CLOSE":
        return $("body").hide()
      case "CLOSE_KEY":
        return $('.props-img img , .buy-jerry').hide()
      case "JERRY_CAN":
        return jerryCan(e.data)   
      default:
      return;
  }
});

function buyFuel(data) {
  $(".alt").html('Here you can view the stations, mark them on the map, go there and inspect them, and if you like them, you can buy them.After you buy the station, you become the boss and can hire new workers for the new job.')
  $(".alt").css('width','600px')
  openCurrentPage(".buy-box , .all-page")
  getFuelStations(data, 0, 3, "first")
}

function bossMenu(data) {
  auth = ""

  if (data["identifier"] == data["myStation"].owner) {
    auth = "#Boss"
  }else{
    auth = "#Employee"
  }

  openCurrentPage(".boss-box , .all-page")
  statsUpdate()
  tankUpdate()
  setTanker()
  employeeUpdate()

  levelData = JSON.parse(myFuel["myStation"].gas_level)
  safeMoney = myFuel["myStation"].gas_safe_money
  economi = myFuel["config"]["economi"]
  level = levelData["level"]
  xp = levelData["xp"]

  $('.progresslevelbar').css('opacity', '0.1')
  var r = document.querySelector(`.level-${level}`);
  r.style.setProperty(`--managvalue${level}`, xp);
  r.style.opacity = "1"

  for (var i = level-1; i >= 1; i--) {
    var r = document.querySelector(`.level-${i}`);
    r.style.setProperty(`--managvalue${i}`, data["config"]["level"][i-1]);
    r.style.content = level - i
  }

  $('.profileimg').attr('src', data["discordAvatar"])
  $('.station-progress-color').css('width', `${levelData["level"]*10}%`)
  $('.my-money').html(`<span style="font-size: 0.5vw;">$</span>${Math.floor(safeMoney)}<span style="color: #6D7276;"></span>`)
  $('.bg-money').html(`${Math.floor(safeMoney/23)}m`)
  $('.boss-name').html(`${myFuel["myStation"].owner_name}`)
  $('.fuel-name').html(`${myFuel["myStation"].fuel_name} <span style="color: #FFC672;">${auth}</span>`)
  $('.name-change-input').val(`${myFuel["myStation"].fuel_name}`)
}

function buyGas(data) {
  vehTextColor = ""
  electric = data.electric
  if (data.electric) {
    $('.close , .basic , .close-svg , .type-svg , .main-bg').hide()
    $('.electric-item-bg , .electric-svg').show()
    $('.gas-bg-img').attr('src', '../images/electricbg.png')
    $('.change-img').attr('src', '../images/electricbuyimg.png')
    $('.select-text').html('Electric Charge')
    $('.station-progress-color').css('background', '#9ED2A4')
    $('.firstRange[type="range"]').css('background-image', 'linear-gradient(#9ED2A4, #9ED2A4)')
    vehTextColor = "#A1D5A6"
  }else{
    $('.close , .basic , .close-svg , .type-svg , .main-bg').show()
    $('.electric-svg , .electric-item-bg').hide()
    $('.select-text').html('Basic Gasoline')
    $('.gas-bg-img').attr('src', '../images/gasbg.png')
    $('.change-img').attr('src', '../images/gasbuyimg.png')
    $('.station-progress-color').css('background', '#72C0FF')
    $('.firstRange[type="range"]').css('background-image', 'linear-gradient(#EE5B5B, #EE5B5B)')
    vehTextColor = "#EE5B5B"
  }
  openCurrentPage(".gas-box, .all-page")
  setData = data["stations"][data.id - 1]
  parse = JSON.parse(setData["gas_price"])
  fuelLevel = data["fuelLevel"]

  $('.line-pink').css('background', `${vehTextColor}`)
  $('.veh-name').html(`Vehicle <span style="text-transform: uppercase;color: ${vehTextColor};">${data["fuelType"]}</span`)
  $('.user-name').html(`${setData["fuel_name"]}`)

  const basicValue = Math.ceil(data["fuelLevel"]);
  var r = document.querySelector(".progressmanagementbar");
  r.style.setProperty("--managvalue", basicValue);

  var gasContainers = $('.gas-container .item-box');


  if (data.electric) {
    gasContainers.eq(0).data('price', parse.electric);
    gasContainers.eq(1).data('price', parse.electric);
    gasContainers.eq(2).data('price', parse.electric);
    currentPrice = parse.electric
    refuelType = "electric"
    $("#basic").html(`${parse.electric} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
    $('.type-text').html('Electric Charge')
  }else{
    gasContainers.eq(0).data('price', parse.basic);
    gasContainers.eq(1).data('price', parse.premium);
    gasContainers.eq(2).data('price', parse.nitro);

    if (setData.ownership==1) {
      $("#basic").html(`${parse.basic} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
      $("#premium").html(`${parse.premium} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
      $("#nitro").html(`${parse.nitro} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
      currentPrice = parse.basic
      refuelType = "basic"
    }else{
      $("#basic").html(`${parse.basic*2} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
      $("#premium").html(`${parse.premium*2} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
      $("#nitro").html(`${parse.nitro*2} <span style="font-size: 0.5vw;color: #6D7276;">$</span`)
    
      refuelType = "basic"
      currentPrice = parse.basic*2
      
    }
  } 

  typeText = $(gasContainers.eq(0)).find('.type-text');
  customGradientFill = $(gasContainers.eq(0)).find('.custom-gradient');
  line = $(gasContainers.eq(0)).find('.line');
  mainBgElement = $(gasContainers.eq(0)).find('.main-bg');
  itemPrice = $(gasContainers.eq(0)).find('.item-price');
  
  myGradient = $(gasContainers.eq(0)).data('mygradient');
  lineColor = $(gasContainers.eq(0)).data('linecolor');
  mainBgColor = $(gasContainers.eq(0)).data('mainbgcolor');
  priceColor = $(gasContainers.eq(0)).data('pricecolor');
  
  if (myGradient=="customGradient1" && data.electric) {
    myGradient = "customGradientelectric"
    priceColor = "#A1D5A6"
    lineColor = "#A1D5A6"
    mainBgColor = "#A1D5A8"
  }else{
    myGradient = "customGradient1"
  }



  mainBgElement.css("fill",mainBgColor)
  typeText.css({
    "background": "linear-gradient(266deg, #ffffff 47.11%, rgba(255, 255, 255, 0) 100.68%)",
    "color": "transparent",
    "-webkit-background-clip": "text"
  });
  customGradientFill.css("fill", 'url(#'+myGradient+')');
  line.css("fill", lineColor);
  itemPrice.css("color", priceColor);

  $(".total-price").html(`$${currentPrice*fuelLiter}<span style="color: rgba(109, 114, 118, 0.18);">.0</span>`)
}

function jerryCan(data) {
  openCurrentPage(".buy-jerry , .all-page")
  if (data.type==false) {
    data = data.config
    currentJerry = "electric"
    $('.notchange').hide()
    $('.change').show()
    $(".basicdesc").html(data.electricDesc)
    $(".basicprice .chg").html(data.electric)
    $('.bas').html('Electric Charge')
    $('.change').css('left', '46.5%')
    $('.basicprice .chg').css('color','#47DBE4')
    $('.aline').css('fill','#47DBE4')
    $('.oh').css("stop-color", "#47DBE4");
    $('.ohbg').css("fill", "#47DBE4");
    $('.ah').css("stop-color", "#1D1F20");
    $('#paint1_linear_66_82 stop').css("stop-color", "#47DBE4");
  }else{
    data = data.config
    currentJerry = ""
    $('#paint1_linear_66_82 stop').css("stop-color", "#EE5B5B");
    $('.ohbg').css("fill", "#EE5B5B");
    $('.aline').css('fill','#EE5B5B')
    $('.basicprice .chg').css('color','#EE5B5B')
    $('.bas').html('Basic Jerrycan')
    $(".basicdesc").html(data.basicDesc)
    $(".basicprice .chg").html(data.basic)
    $('.preprice span:first').html(data.premium)
    $('.predesc').html(data.premiumDesc)
  }
}



function employeeUpdate() {

  $(".members-box").empty()
  $(".hired-box").empty()
  parse = JSON.parse(myFuel["myStation"].employees)

  $('.hired-box').append(`
      <svg class="members-icon" xmlns="https://www.w3.org/2000/svg" width="21" height="15" viewBox="0 0 21 15" fill="none">
        <path fill-rule="evenodd" clip-rule="evenodd" d="M20.6228 2.20959C20.6228 1.62331 20.3901 1.06134 19.9754 0.647408C19.5615 0.232742 18.9995 0 18.4132 0C14.8462 0 5.7766 0 2.20959 0C1.62331 0 1.06134 0.232742 0.647408 0.647408C0.232742 1.06134 0 1.62331 0 2.20959C0 4.76019 0 9.9704 0 12.521C0 13.1073 0.232742 13.6693 0.647408 14.0832C1.06134 14.4978 1.62331 14.7306 2.20959 14.7306C5.7766 14.7306 14.8462 14.7306 18.4132 14.7306C18.9995 14.7306 19.5615 14.4978 19.9754 14.0832C20.3901 13.6693 20.6228 13.1073 20.6228 12.521V2.20959ZM6.62877 7.36529C7.84846 7.36529 8.83835 6.3754 8.83835 5.15571C8.83835 3.93601 7.84846 2.94612 6.62877 2.94612C5.40907 2.94612 4.41918 3.93601 4.41918 5.15571C4.41918 6.3754 5.40907 7.36529 6.62877 7.36529C4.59594 7.36529 2.94612 9.01512 2.94612 11.0479C2.94612 11.4545 3.27608 11.7845 3.68265 11.7845H9.57488C9.98145 11.7845 10.3114 11.4545 10.3114 11.0479C10.3114 9.01512 8.66085 7.36529 6.62877 7.36529ZM11.7845 9.57488H15.4671C15.8737 9.57488 16.2036 9.24492 16.2036 8.83835C16.2036 8.43179 15.8737 8.10182 15.4671 8.10182H11.7845C11.3779 8.10182 11.0479 8.43179 11.0479 8.83835C11.0479 9.24492 11.3779 9.57488 11.7845 9.57488ZM11.7845 6.62877H16.9159C17.3217 6.62877 17.6524 6.2988 17.6524 5.89224C17.6524 5.48567 17.3217 5.15571 16.9159 5.15571H11.7845C11.3779 5.15571 11.0479 5.48567 11.0479 5.89224C11.0479 6.2988 11.3779 6.62877 11.7845 6.62877Z" fill="#6D7276"/>
      </svg>
      <div class="members-alt-header">Hired</div>
      <div class="members-hr"></div>
  `)

  $('.members-box').append(`
      <svg class="members-icon" xmlns="https://www.w3.org/2000/svg" width="21" height="15" viewBox="0 0 21 15" fill="none">
        <path fill-rule="evenodd" clip-rule="evenodd" d="M20.6228 2.20959C20.6228 1.62331 20.3901 1.06134 19.9754 0.647408C19.5615 0.232742 18.9995 0 18.4132 0C14.8462 0 5.7766 0 2.20959 0C1.62331 0 1.06134 0.232742 0.647408 0.647408C0.232742 1.06134 0 1.62331 0 2.20959C0 4.76019 0 9.9704 0 12.521C0 13.1073 0.232742 13.6693 0.647408 14.0832C1.06134 14.4978 1.62331 14.7306 2.20959 14.7306C5.7766 14.7306 14.8462 14.7306 18.4132 14.7306C18.9995 14.7306 19.5615 14.4978 19.9754 14.0832C20.3901 13.6693 20.6228 13.1073 20.6228 12.521V2.20959ZM6.62877 7.36529C7.84846 7.36529 8.83835 6.3754 8.83835 5.15571C8.83835 3.93601 7.84846 2.94612 6.62877 2.94612C5.40907 2.94612 4.41918 3.93601 4.41918 5.15571C4.41918 6.3754 5.40907 7.36529 6.62877 7.36529C4.59594 7.36529 2.94612 9.01512 2.94612 11.0479C2.94612 11.4545 3.27608 11.7845 3.68265 11.7845H9.57488C9.98145 11.7845 10.3114 11.4545 10.3114 11.0479C10.3114 9.01512 8.66085 7.36529 6.62877 7.36529ZM11.7845 9.57488H15.4671C15.8737 9.57488 16.2036 9.24492 16.2036 8.83835C16.2036 8.43179 15.8737 8.10182 15.4671 8.10182H11.7845C11.3779 8.10182 11.0479 8.43179 11.0479 8.83835C11.0479 9.24492 11.3779 9.57488 11.7845 9.57488ZM11.7845 6.62877H16.9159C17.3217 6.62877 17.6524 6.2988 17.6524 5.89224C17.6524 5.48567 17.3217 5.15571 16.9159 5.15571H11.7845C11.3779 5.15571 11.0479 5.48567 11.0479 5.89224C11.0479 6.2988 11.3779 6.62877 11.7845 6.62877Z" fill="#6D7276"/>
      </svg>
      <div class="members-alt-header">Members</div>
      <div class="members-hr"></div>
  `)

  $.post(`https://frkn-fuelstationv4/getUsers`, JSON.stringify({}), function (a) {
    $.post(`https://frkn-fuelstationv4/getEmployees`, JSON.stringify({ id: myFuel["myStation"].id }), function (b) {
      var existingIdentifiers = [];
      if (b && b !== "0" && b.length != 0 && b != "[]") {
        var employeeData = JSON.parse(b);
        $.each(employeeData, function (x, y) {
          y.discord = y.discord || "../images/defaultpp.webp";
          existingIdentifiers.push(y.identifier);
          $(".hired-box").append(`
            <div class="hired-list">
              <div class="member-head">Member</div>
              <div class="member-name">${y.name}</div>
              <div class="authority-head">Authority</div>
              <div class="authority-name">Employee</div>
              <img src="../images/grayicon.png" class="ffsvg" alt="">
              <img src="${y.discord}" class="pp" alt="">
              <svg data-type="fire" data-identifier=${y.identifier} data-name=${y.name} class="arti" xmlns="https://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 32 32" fill="none">
                <path fill-rule="evenodd" clip-rule="evenodd" d="M26.347 0H5.61935C2.52366 0 0 2.52366 0 5.61935V26.3807C0 29.4763 2.52366 32 5.61935 32H26.3807C29.4763 32 32 29.4763 32 26.3807V5.61935C31.9664 2.52366 29.4427 0 26.347 0ZM11.0769 26H20.9231C21.4127 26 21.8823 25.8025 22.2285 25.4508C22.5747 25.0992 22.7692 24.6223 22.7692 24.125V12.875H9.23077V24.125C9.23077 24.6223 9.42527 25.0992 9.7715 25.4508C10.1177 25.8025 10.5873 26 11.0769 26ZM18.4615 8.5V6.625C18.4615 6.45924 18.3967 6.30027 18.2813 6.18306C18.1659 6.06585 18.0094 6 17.8462 6H14.1538C13.9906 6 13.8341 6.06585 13.7187 6.18306C13.6033 6.30027 13.5385 6.45924 13.5385 6.625V8.5H8.61539C8.45218 8.5 8.29565 8.56585 8.18024 8.68306C8.06483 8.80027 8 8.95924 8 9.125V10.375C8 10.5408 8.06483 10.6997 8.18024 10.8169C8.29565 10.9342 8.45218 11 8.61539 11H23.3846C23.5478 11 23.7044 10.9342 23.8198 10.8169C23.9352 10.6997 24 10.5408 24 10.375V9.125C24 8.95924 23.9352 8.80027 23.8198 8.68306C23.7044 8.56585 23.5478 8.5 23.3846 8.5H18.4615Z" fill="#DC7A7A"/>
              </svg>
            </div>
          `);
        });
      }
  
      $.each(a, function (i, v) {
        if (!existingIdentifiers.includes(v.identifier)) {
          v.discord = v.discord || "../images/defaultpp.webp";
          console.log(JSON.stringify(v.discord))
          $(".members-box").append(`
            <div class="members-list">
              <div class="member-head">Member</div>
              <div class="member-name memname">${v.name}</div>
              <div class="authority-head">Authority</div>
              <div class="authority-name" style="color: black;">None</div>
              <img src="../images/grayicon.png" class="ffsvg" alt="">
              <img src="../images/defaultpp.webp" class="pp" alt="">
              <svg data-type="hire" data-identifier=${v.identifier} data-name=${v.name} class="arti" xmlns="https://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 32 32" fill="none">
                <path d="M26.347 0H5.61935C2.52366 0 0 2.52366 0 5.61935V26.3807C0 29.4763 2.52366 32 5.61935 32H26.3807C29.4763 32 32 29.4763 32 26.3807V5.61935C31.9664 2.52366 29.4427 0 26.347 0ZM24.9001 17.6656C24.9001 18.0358 24.5973 18.3386 24.2271 18.3386H18.3049V24.2608C18.3049 24.6309 18.0021 24.9338 17.632 24.9338H14.3007C13.9306 24.9338 13.6278 24.6309 13.6278 24.2608V18.3386H7.70557C7.33544 18.3386 7.0326 18.0358 7.0326 17.6656V14.3344C7.0326 13.9642 7.33544 13.6614 7.70557 13.6614H13.6278V7.73922C13.6278 7.36909 13.9306 7.06625 14.3007 7.06625H17.632C18.0021 7.06625 18.3049 7.36909 18.3049 7.73922V13.6614H24.2271C24.5973 13.6614 24.9001 13.9642 24.9001 14.3344V17.6656Z" fill="#3D4043"/>
              </svg>
            </div>
          `);
        }
      });
    });
  });

  $(".members-search-input").on('input', function () {
    let searchValue = $(".members-search-input").val().toLowerCase(); 
    $(".memname").each(function () {
      let memName = $(this).text().toLowerCase(); 
      if (memName.includes(searchValue)) {
        $(this).parent().show(); 
      } else {
        $(this).parent().hide(); 
        }})
  });

}



function statsUpdate() {
  const parsedData = JSON.parse(myFuel["myStation"].gas_data);
  $('.stats-list-box').empty();

  $.each(parsedData, function (i, v) {
    textColor = ""
    if (v.type == "basic") {
      textColor = "#EE5B5B"
    }else if (v.type == "premium") {
      textColor = "rgb(71, 219, 228)"
    }else if (v.type == "nitro") {
      textColor = "rgb(183, 122, 244)"
    }else if (v.type == "electric") {
      textColor = "rgb(71, 228, 134)"
    }  
  
    $(".stats-list-box").append(`
        <div class="stats-list">
          <div class="stats-username">${v.user}</div>
          <div class="stats-invoice">Invoice 5s <span style="color: ${textColor};"> ${v.car} </span> </div>
          <img src="../images/${v.type}icon.png" class="stats-svg" alt="">
          <div class="type-header">Type</div>
          <div class="type-alt">${capitalizeFirstLetter(v.type)}</div>
          <div class="type-hr"></div>

          <div class="amount-header">Amount</div>
          <div class="amount-alt">${v.liter} <span style="color: #6D7276;font-size: 0.4vw;">LT</span></div>
          <div class="amount-hr"></div>

          <div class="earned-header">Earned</div>
          <div class="earned-alt">${v.price} <span style="color: #6D7276;font-size: 0.4vw;">$</span></div>
          <div class="earned-hr"></div>
        </div>
    `);
  });
}

function tankUpdate() {
  const parsedData = JSON.parse(myFuel["myStation"].gas_price) || {}; 
  const tankerData = JSON.parse(myFuel["myStation"].gas_tanker) || {}; 
  const userData = JSON.parse(myFuel["myStation"].gas_data) || []; 
  const level = JSON.parse(myFuel["myStation"].gas_level) || {}
  
  $.each($('.tank-item'), function (i, v) {
    const type = $(this).data('type');
    const userImgDiv = $(this).find('.users-img-box');
    
    const userImgData = userData.filter(x => x.type == type);
        
    $(this).find('.tank-fee').html(`<div class="tank-fee"><span style="color: #6D7276;">Tank Fee </span>${myFuel["config"]["tankerFillPriceForLiter"][type]}<span style="color: #6D7276;font-size: 0.4vw;">$</span> a Lt</div>`);
    // $(this).find('.liter-price').html(`<div class="liter-price">${parsedData[type]}<span style="font-size: 0.5vw;color: #6D7276;">$</span></div>`);
    $(this).find('.liter-price-input').val(parsedData[type]);
    $(this).find('.tank-value').html(`<span style="color: #6D7276;">Gas Tank</span> <span style="font-size: 0.4vw;">%</span>${Number(tankerData[type]/level["level"]).toFixed(0)}`);
    $(this).find('.tanker-prop-color').css('width', `${tankerData[type]/level["level"].toFixed(0)}%`);
    userImgDiv.empty();
    
    $.each(userImgData.slice(-5), function (i, v) {
      userImgDiv.append(`<div class="gas-img"><img src="${v.img}" alt=""></div>`);
    });
  });
}


function capitalizeFirstLetter(str) {
  if (typeof str !== 'string' || str.length === 0) {
    return str;
  }
  return str.charAt(0).toUpperCase() + str.slice(1);
}


function openCurrentPage(currentPage){
  $(".buy-box,.boss-box,.gas-box,.members-page,.tanker-page,.all-page,.props-img img,.buy-jerry").hide()
  $(currentPage).show()
}

function getFuelStations(data, start, end, type) {
  $('.item-container').html('')
  $.each(data["stations"].slice(start,end), function (i, v) {
     $('.item-container').append(`
     <div class="item">
     <div class="item-bg"></div>
     <img class="stationimg" src="${v.img}" alt="">
     <div class="station-desc">${v.desc.substring(0, 170)}</div>
     <div class="hr"></div>
     <svg xmlns="https://www.w3.org/2000/svg" width="33" height="28" viewBox="0 0 33 28" fill="none">
       <path d="M2.67362 23.1225C3.30965 22.9314 3.73537 21.7401 3.95078 19.5486C4.0683 18.347 4.11989 17.6924 4.10553 17.585C2.95102 18.1296 2.17994 18.8529 1.79228 19.755C1.47233 20.5179 1.35345 21.207 1.43566 21.8224C1.45132 21.9396 1.51543 22.2042 1.62798 22.6161C1.74994 23.0266 2.09848 23.1954 2.67362 23.1225ZM11.6623 8.37259C10.7968 8.49724 9.41649 8.57161 7.52128 8.5957C6.01697 8.6033 4.64135 8.67699 3.39441 8.81677L3.19686 8.84523C2.06802 9.00782 1.30444 9.35674 0.906135 9.89199C0.858068 9.81927 0.826858 9.72919 0.812504 9.62174C0.791625 9.46545 0.818055 9.23266 0.891792 8.92337C0.965529 8.61407 1.13073 8.27169 1.38738 7.89623C1.65345 7.51941 1.98626 7.24747 2.38581 7.0804C2.98971 6.86399 3.63972 6.70566 4.33584 6.60539C5.13543 6.49022 6.15047 6.40873 7.38093 6.36092C8.54555 6.3226 9.69228 6.22214 10.8211 6.05955C10.8964 6.04871 11.2538 5.99722 11.8935 5.90508C12.5413 5.80183 13.356 5.44057 14.3375 4.82131C14.4451 5.1244 14.5172 5.41269 14.5537 5.68619C14.6242 6.21365 14.5673 6.6848 14.383 7.09962C14.1475 7.56164 13.6835 7.8923 12.991 8.0916C12.5943 8.20847 12.1514 8.30213 11.6623 8.37259ZM3.5279 24.1345C2.95407 24.2171 2.29262 24.0386 1.54355 23.5989C0.881748 23.1666 0.498651 22.5597 0.39426 21.7783C0.374686 21.6318 0.364686 21.2698 0.364258 20.6924C0.373237 20.1137 0.713448 19.323 1.38489 18.3203C2.06574 17.3163 3.02641 16.5407 4.26688 15.9937C4.52487 13.9056 4.84435 12.0626 5.22532 10.4646C5.36284 9.98679 5.66901 9.65896 6.14382 9.48105C6.35496 9.41082 6.56871 9.36012 6.78508 9.32895C7.07669 9.28695 7.43598 9.28498 7.86294 9.32304C8.2993 9.35975 8.70717 9.47025 9.08655 9.65454C8.94566 9.96355 8.73625 10.6209 8.45832 11.6267C8.1804 12.6324 7.90663 13.7769 7.63702 15.0603C8.09927 15.0036 8.44118 14.9793 8.66276 14.9872C8.88434 14.9951 9.15086 15.0164 9.46233 15.0512C9.45929 14.4543 9.50391 14.0347 9.59619 13.7924C9.66128 13.6337 9.79064 13.5255 9.98427 13.4677C10.0851 13.4333 10.1873 13.4086 10.2908 13.3937C10.573 13.3531 10.8671 13.3655 11.1731 13.4309C11.0468 13.7776 10.9193 14.2589 10.7907 14.8748C10.7057 15.3152 10.6867 15.7112 10.7336 16.0628C10.7532 16.2093 10.7862 16.3489 10.8327 16.4816C10.2399 16.2783 9.64243 16.22 9.04038 16.3067C8.57944 16.3731 7.99058 16.5226 7.27379 16.7553C7.18249 17.4355 7.02074 18.2702 6.78854 19.2594C6.55635 20.2486 6.2263 21.1872 5.79841 22.0751C5.37052 22.9631 4.80666 23.5869 4.10684 23.9465C3.92783 24.042 3.73485 24.1047 3.5279 24.1345Z" fill="#6D7276"/>
       <path d="M16.6973 21.3351L16.6409 21.3433C15.8107 21.3732 15.2142 21.0709 14.8514 20.4362C14.5766 19.9581 14.3941 19.382 14.3041 18.708C14.2728 18.4736 14.2543 18.2274 14.2486 17.9693C13.9421 19.0489 13.5449 19.9872 13.057 20.7842C12.5771 21.5702 12.022 22.0085 11.3917 22.0993C10.5817 22.1364 9.98717 21.8486 9.60812 21.2362C9.30118 20.7328 9.09812 20.11 8.99895 19.3676C8.97546 19.1918 8.94469 18.8179 8.90663 18.246C8.86727 17.6642 8.91614 16.8458 9.05323 15.7907C9.19843 14.7244 9.3909 13.7608 9.63066 12.8999C9.77889 12.4306 10.0904 12.107 10.5652 11.9291C10.7939 11.8463 11.0305 11.7874 11.2751 11.7521C11.5385 11.7142 11.8789 11.7149 12.2965 11.7544C12.7127 11.784 13.1112 11.8959 13.4919 12.0899C13.2632 12.531 13.0255 13.1925 12.779 14.0742C12.5419 14.9546 12.3347 15.8805 12.1577 16.8518C11.9806 17.8231 11.8854 18.6532 11.8719 19.3421C11.8656 19.5819 11.8736 19.7849 11.8958 19.9509C11.9414 20.2928 12.0442 20.4522 12.2041 20.4292C12.8062 20.3425 13.5747 18.38 14.5098 14.5418C14.5945 14.1712 14.66 13.9079 14.7063 13.7519C14.8116 13.2488 14.925 12.7696 15.0463 12.314C15.2677 11.6748 15.8206 11.2916 16.7048 11.1642C16.9682 11.1263 17.3087 11.127 17.7263 11.1664C18.1425 11.1961 18.5369 11.3135 18.9095 11.5187C18.6795 11.95 18.4358 12.6024 18.1786 13.4757C17.92 14.3393 17.6908 15.2434 17.4911 16.1881C17.2913 17.1329 17.1739 17.9412 17.1391 18.6133C17.1247 18.8643 17.1279 19.0679 17.1488 19.2242C17.1918 19.5465 17.3027 19.6948 17.4815 19.6691C17.9989 19.5946 18.5802 18.7791 19.2257 17.2226C19.5537 16.4486 19.7817 15.8582 19.9095 15.4515C19.9461 15.3666 19.9785 15.3221 20.0067 15.318C20.0632 15.3099 20.0986 15.3596 20.1129 15.467C20.1447 16.2788 19.9896 17.1275 19.6476 18.013C19.3151 18.8972 18.879 19.652 18.3393 20.2773C17.7997 20.9026 17.2523 21.2552 16.6973 21.3351Z" fill="#6D7276"/>
       <path d="M23.5719 20.1508C23.158 20.2104 22.6537 20.2034 22.059 20.1298C21.4724 20.045 20.9324 19.6997 20.4392 19.0937C19.9716 18.4642 19.6725 17.661 19.542 16.6842C19.4664 16.1177 19.4581 15.4817 19.5173 14.7763C19.5845 14.0597 19.766 13.3367 20.0617 12.6071C20.3573 11.8776 20.7687 11.2608 21.2958 10.7568C21.8216 10.243 22.4608 9.93191 23.2134 9.82352C23.8719 9.72867 24.4397 9.81614 24.9167 10.0859C25.4032 10.3543 25.7651 10.7303 26.0023 11.2139C26.1462 11.5018 26.239 11.802 26.2808 12.1146C26.3095 12.3295 26.3153 12.5526 26.2983 12.7841C26.1842 13.7961 25.8685 14.5185 25.351 14.9515C24.8848 15.3372 24.4118 15.5646 23.932 15.6337C23.885 15.6405 23.7144 15.6551 23.4202 15.6776C23.1259 15.7001 22.8952 15.6238 22.728 15.4488C22.6668 15.9952 22.6668 16.498 22.7282 16.957C22.7595 17.1915 22.8374 17.5237 22.962 17.9538C23.096 18.3825 23.4529 18.6497 24.0327 18.7553C24.1306 18.7711 24.2361 18.7708 24.349 18.7546C24.6218 18.7153 24.9574 18.5724 25.3559 18.3258C25.7639 18.0779 26.137 17.6408 26.4752 17.0147C26.8856 16.1392 27.1974 15.3874 27.4107 14.7593C27.4826 14.5797 27.5369 14.4475 27.5735 14.3626C27.6088 14.2679 27.6405 14.2185 27.6687 14.2144C27.7158 14.2077 27.7465 14.258 27.7608 14.3654C27.8007 15.1661 27.6524 15.9939 27.3159 16.8488C27.0757 17.4907 26.7726 18.057 26.4067 18.5478C25.9397 19.1427 25.3329 19.5885 24.5863 19.8852C24.2487 20.0135 23.9105 20.102 23.5719 20.1508ZM23.2087 14.6328C23.7449 14.5556 24.1626 14.381 24.4618 14.1089C24.8917 13.7383 25.0682 13.2649 24.9912 12.6886C24.9703 12.5323 24.9092 12.3619 24.8078 12.1774C24.7146 11.9817 24.5685 11.8933 24.3697 11.912C24.1021 11.9903 23.846 12.2263 23.6013 12.62C23.3567 13.0136 23.158 13.5002 23.0053 14.0797C22.9442 14.2677 22.8984 14.4635 22.8681 14.667L23.2087 14.6328Z" fill="#6D7276"/>
       <path d="M29.4955 19.4917L29.4391 19.4999C28.6466 19.5244 28.0778 19.1782 27.7327 18.4613C27.5049 17.9764 27.3467 17.4019 27.2579 16.7377C27.0948 15.5167 27.1318 13.9632 27.3689 12.0773C27.6224 10.0994 27.9757 8.18679 28.4288 6.33943C28.5771 5.87007 28.8886 5.54644 29.3634 5.36853C29.5826 5.28718 29.8052 5.23024 30.0309 5.19772C30.3131 5.15707 30.6677 5.15578 31.0947 5.19384C31.5216 5.2319 31.9201 5.34375 32.2901 5.5294C32.1168 5.88291 31.8651 6.69073 31.5352 7.95286C31.2039 9.20523 30.8855 10.5901 30.5801 12.1076C30.2733 13.6153 30.0654 14.9295 29.9562 16.0503C29.9044 16.5954 29.8987 17.0194 29.9392 17.3222C29.9875 17.6836 30.101 17.8514 30.2797 17.8257C30.5619 17.785 30.8584 17.5283 31.1692 17.0554C31.5962 16.3766 32.0779 15.3167 32.614 13.8755C32.6849 13.6164 32.7485 13.4828 32.805 13.4746C32.852 13.4679 32.8827 13.5182 32.897 13.6256C32.9382 14.4361 32.7878 15.2841 32.4459 16.1696C32.1134 17.0538 31.6773 17.8085 31.1376 18.4339C30.5979 19.0592 30.0505 19.4118 29.4955 19.4917Z" fill="#6D7276"/>
       <path d="M11.8935 5.90508C12.5413 5.80183 13.356 5.44057 14.3375 4.82131C14.4451 5.1244 14.5172 5.41269 14.5537 5.68619C14.6242 6.21365 14.5673 6.6848 14.383 7.09962C14.1475 7.56164 13.6835 7.8923 12.991 8.0916C14.5825 7.65867 15.8686 6.42858 17.9862 4.67677L18.5582 1.31076C15.1865 4.28272 13.7911 5.46878 11.8935 5.90508Z" fill="#6D7276"/>
       <path d="M19.8387 8.5936H19.8154C19.3906 8.5936 19.0694 8.45106 18.8518 8.16598C18.7016 7.97233 18.6265 7.71683 18.6265 7.39948C18.6265 7.24349 18.6446 7.07405 18.6809 6.89117L18.8441 5.99558L16.1788 6.18922L18.5582 1.31076C18.7144 2.5711 18.7412 3.47746 18.067 4.69656L19.1005 4.59974C19.2766 3.62616 19.5408 2.56113 19.8931 1.40466C20.1262 1.03351 20.4603 0.839867 20.8954 0.82373H21.0042C21.3927 0.82373 21.745 0.901725 22.061 1.05771C21.5585 2.18729 21.1519 3.31149 20.8411 4.43031L21.4083 4.3819V4.4061C21.3927 4.69118 21.3358 4.97089 21.2373 5.24521C21.1389 5.51416 20.9213 5.71856 20.5846 5.85841L20.4525 5.87455C20.2246 6.80511 20.02 7.71146 19.8387 8.5936Z" fill="#6D7276"/>
       <path d="M22.939 8.64201C22.6852 8.64201 22.3666 8.5936 21.9833 8.49678C21.6 8.39996 21.3565 8.1095 21.2529 7.62539C21.2373 7.55547 21.2296 7.48016 21.2296 7.39948C21.2296 6.93689 21.5015 6.33176 22.0455 5.58409V5.60829C22.0455 6.07626 22.1827 6.43665 22.4573 6.68946C22.68 6.88848 22.9183 6.98799 23.1722 6.98799C23.2447 6.98799 23.3845 6.96378 23.5918 6.91537C23.8041 6.86696 24.0036 6.58457 24.1901 6.06819C24.2315 5.9122 24.2522 5.76697 24.2522 5.6325C24.2522 5.40658 24.1745 5.17798 24.0191 4.94668C23.8637 4.71539 23.5969 4.5594 23.2188 4.47872C23.0944 4.45182 22.9675 4.43837 22.838 4.43837C22.5738 4.43837 22.2941 4.49754 21.9988 4.61588L22.908 1.30783L27.2516 0.985098C27.0185 1.68974 26.7517 2.17384 26.4512 2.43741C26.1663 2.68484 25.8426 2.80856 25.4799 2.80856C25.4644 2.80856 25.3582 2.80587 25.1614 2.80049C24.9645 2.79511 24.6278 2.73325 24.1512 2.61492L23.584 2.49389L23.211 3.81711C23.47 3.75794 23.7135 3.72835 23.9414 3.72835C24.3817 3.72835 24.791 3.87897 25.1691 4.18019C25.5525 4.47603 25.7933 4.92786 25.8918 5.53568C25.9177 5.68629 25.9306 5.83421 25.9306 5.97944C25.9306 6.43127 25.7959 6.90462 25.5266 7.39948C25.2572 7.89434 24.7495 8.25742 24.0036 8.48871C23.6306 8.59091 23.2758 8.64201 22.939 8.64201Z" fill="#6D7276"/>
       <path d="M32.669 15.1708C29.0012 26.5411 4.73347 19.5268 4.3521 27.4469C5.59156 21.2099 28.9507 29.3738 32.669 15.1708Z" fill="#6D7276"/>
     </svg>

     <div class="price-box">
       <div class="price-header">YOU GET</div>
       <div class="price-text">${v.price} <span style="font-size: 0.6vw;">$</span> </div>
       <div data-price=${v.price} data-id=${v.id}  class="buy-button">BUY</div>
       <div data-id=${v.id} data-price=${v.price} class="map-button">MAP</div>
     </div>

   </div>
   `)
  });

  if (type == "right") {
      $(".item-container .item").animate({ left: `-55rem` }, 400, function () {
      $(".item-container .item").css('opacity', '0')
      $(".item-container .item").css('left', '55rem')
      $(".item-container .item").css('opacity', '1')
      $(".item-container .item").animate({ left: `0rem` }, 400, function () {
      })
    })
  } else if (type == "left") {
      $(".item-container .item").animate({ left: `55rem` }, 400, function () {
      $(".item-container .item").css('opacity', '0')
      $(".item-container .item").css('left', '-55rem')
      $(".item-container .item").css('opacity', '1')
      $(".item-container .item").animate({ left: `0rem` }, 400, function () {
      })
    })
  }
  
}


function setTanker(firstSlice,secondSlice){


  $.post(`https://frkn-fuelstationv4/getProps`, JSON.stringify({}), function (x) {
    $(".tanker-list-box").empty()

    $.each(x, function (i, v) {
      parse = JSON.parse(myFuel["myStation"].gas_prop);
      var isSelected = v.prop == parse.hash;
      var lvl = JSON.parse(myFuel["myStation"].gas_level)
      var isLocked = v.id > lvl.level;
      var lockStyle = isLocked ? "display:block;" : "display:none;";
      var selectedStyle = isSelected ? "display:block;" : "display:none;";
      var otherStyle = isSelected ? "display:none;" : "display:block;";

      var isLockedAndNotSelected = isLocked && !isSelected;
      var lockedAndNotSelectedStyle = isLockedAndNotSelected ? "Buy" : "Select";
      var leftStyle = isLockedAndNotSelected ? "63%" : "55%";
      
      $(".tanker-list-box").append(`

        <div data-name=${v.name} data-locked=${isLocked} data-hash=${v.prop}  class="tanker-list">
        <div class="tanker-listone">
        
        <div style="${lockStyle}" class="locked">
        <img src="../images/lockiconbig.png" alt="">
        </div>

          <img src="${v.img}" class="tank-img" alt="">
          <div class="desc">${v.info}</div>
          <div class="hr"></div>
          <div style="${selectedStyle}" class="map-icon">
                <img src="../images/map.png" alt="">
          </div>
          <img src="../images/grayicon.png" class="fuel-icon" alt="">
        </div>
        <div class="tanker-listtwo">
          <div class="money-head">You Get ${v.id}</div>
          <div class="money-count">${v.price}<span style="font-size: 0.4vw;">$</span> </div>
          <img style="${selectedStyle}" class="selected" src="../images/select.png" alt="">
          <div style="${otherStyle}; left:${leftStyle}" data-locked=${isLocked} class="tanker-buy-button">${lockedAndNotSelectedStyle}</div>
          </div>
      </div>

      `);
    });
  });
}

$(document).on('click', '.arti', function (e) {
  $(this).closest('.members-list').remove();
  identifier = $(this).data("identifier");
  userName = $(this).data("name");
  dataType = $(this).data("type");
  buttonType = ""
  if (dataType == "fire") {
    $.post(`https://frkn-fuelstationv4/fire`, JSON.stringify({ identifier: identifier, name: userName, id: myFuel["myStation"].id }), function (x) { });
    notify = {
      title: "Fire Employee",
      body: `${userName} fired from work.`,
      priceText: '',
      price: ``,
      color: 'red',
    }
    ntopen(notify)
    setTimeout(() => {
      employeeUpdate()
    }, 400);
  }else if (dataType == "hire") {
  $.post(`https://frkn-fuelstationv4/hire`, JSON.stringify({ identifier: identifier, name: userName, id: myFuel["myStation"].id }), function (x) {
  if (x.status == false) {
      notify = {
        title: "Hire Failed",
        body: `${x.message}`,
        priceText: '',
        price: ``,
        color: 'red'
      }
    }else{
      notify = {
        title: "Hire Success",
        body: `You hired ${userName} as a employee.`,
        priceText: '',
        price: ``,
        color: 'green'
      }
    }
      setTimeout(() => {
        employeeUpdate()
      }, 400);
      ntopen(notify)
  })
  }
})


$(document).on('click', '.map-icon', function (e) {
  parse = JSON.parse(myFuel["myStation"].gas_prop)
  hash = parse.hash
  propName = parse.name
  pos = parse.pos
  var element = $(this).closest('.tanker-list'); 
  var propName = element.data("name");
  $('.all-page').hide()
  $('.props-img img').show()
  $.post(`https://frkn-fuelstationv4/setCoord`, JSON.stringify({ id: myFuel["myStation"].id,hash:hash,name:propName,pos:pos}), function (x) {
  })
});

$(document).on('click', '.tanker-buy-button', function (e) {
    if (!$(this).data("locked")) {

      var element = $(this).closest('.tanker-list'); 

      // element.find(".selected").show(); 
      // element.find(".tanker-buy-button").hide();
      var hash =element.data("hash");
      var propName = element.data("name");

      var propData = myFuel["myStation"].gas_prop;

      if (propData === "[]" || propData === null) {
        $.post(`https://frkn-fuelstationv4/setProp`, JSON.stringify({ id: myFuel["myStation"].id, hash: hash, name: propName }), function (x) {});
          $('.all-page , .buy-jerry').hide()
          $('.props-img img').show()
      } else {
          $.post(`https://frkn-fuelstationv4/selectProp`, JSON.stringify({ id: myFuel["myStation"].id, hash: hash ,name: propName}), function (x) {});
          $('body').css('display', 'none')
        }
      } else {
        buttonType = ""
        notify = {
          title: "Tanker Locked",
          body: `You can't select this tanker because your level is not enough.`,
          priceText: '',
          price: ``,
          color: 'red',
        }
        ntopen(notify)
      }
});



$(document).on('click', '.right-icon', function (e) {
  totalPage = jsData["stations"].length / 3
  if (defaultPage + 1 <= totalPage) {
    defaultPage++;
    sliceNumber = sliceNumber + 3
    firstSlice = firstSlice + 3
    length = jsData["stations"].length
    currentPage = defaultPage >= totalPage ? totalPage : defaultPage;

    $(".lrbrd").html(`${currentPage}<span style="color: gray;">/${totalPage}</span>`)

    if (sliceNumber - 3 >= length) {
      sliceNumber = length
    }
    if (firstSlice >= length) {
      firstSlice = length - 3
    }
    getFuelStations(jsData, firstSlice, sliceNumber, "right")
  }
});

$(document).on('click', '.left-icon', function (e) {
  if (defaultPage > 1) {
    defaultPage--;
    firstSlice -= 3;
    sliceNumber -= 3;
    totalPage = jsData["stations"].length / 3;
    length = jsData["stations"].length;
    currentPage = defaultPage <= 1 ? 1 : defaultPage;

    $(".lrbrd").html(`${currentPage}<span style="color: gray;">/${totalPage}</span>`);

    if (sliceNumber + 3 <= 3) {
      sliceNumber = 3;
    }
    if (firstSlice < 3) {
      firstSlice = 0;
    }
    getFuelStations(jsData, firstSlice, sliceNumber, "left");
  }
});


$(document).on('click', '.close-button', function (e) {
  openNotify = false
  $(".ntopen").animate({ top: `-10%` }, 400, function () {
    $(".ntopen").hide()
   })

  if (buttonType == "buy") {
    $.post(`https://frkn-fuelstationv4/buyStation`, JSON.stringify({ buyStationId }), function (x) {
    if (x.status) {
      setTimeout(() => {
        notify = {
          title: "Buy Station Success",
          body: `${x.message}`,
          priceText: 'Price',
          price: price,
          color: 'green',
          button: 'Close',
        }
        ntopen(notify)
      }, 1000);
      buttonType = "close"
        // close()
      } else {
        setTimeout(() => {
          notify = {
            title: "Buy Station Failed",
            body: `${x.message}`,
            priceText: 'Price',
            price: price,
            color: 'red',
            button: 'Close',
          }
          ntopen(notify)
          buttonType = ""
        }, 1000);
      }
    });
  }else if (buttonType == "close") {
    close()
  }else if (buttonType == "leave"){
    $.post(`https://frkn-fuelstationv4/leaveVehicle`, JSON.stringify({}), function (x) {})
    close()
  }
})



$(document).on('keydown', function () {
  switch (event.keyCode) {
    case 27:
      close()
      window.location.reload()
      break;
      case 8:
      if (openNotify) {
        $(".notify").animate({ top: `0rem` }, 400, function () {
          $(".ntopen").hide()
        })
      } else {

      }
      break;
  }
});

const inputElement = document.querySelector('.withdraw-input');

inputElement.addEventListener('keydown', function(event) {
    if (event.key === 'Enter') {
      withdraw()
      inputElement.blur(); 
    }
});

changePriceElement = document.querySelector('.liter-price-input');

// changePriceElement.addEventListener('keydown', function(event) {
  $('.liter-price-input').each(function() {
    $(this).on('keydown', function(event) {
  if (event.key === 'Enter') {
    changePrice = $(changePriceInput).val()
    if (menuType=="employee") {
      notify = {
        title: "Replacement failed",
        body: `You are not a station owner, you are just an employee, so you cannot change the gasoline prices.Only your boss can change gasoline prices`,
        priceText: '',
        price: ``,
      }
      buttonType = ""
      ntopen(notify)
      }else{   
        $.post(`https://frkn-fuelstationv4/changePrice`, JSON.stringify({ type: changeFuelType, update: changePrice, id: myFuel["myStation"].id }), function (x) {
      if (x.status) {

        notify = {
          title: "Price Changed",
          body: `${x.message}`,
          priceText: '',
          price: changePrice,
          color: 'green',
        }
        
        ntopen(notify)
      } else {
         notify = {
          title: "Change Price Failed",
          body: `${x.message}`,
          priceText: '',
          price: changePrice,
          color: 'red',
        }
        
      }
      buttonType = ""
      ntopen(notify)
    });
    } 

    changePriceElement.blur();
  }
  })
});


$(".alt-level-box").on("wheel", function (event) {
  if (event.originalEvent.deltaY > 0) {
    $(this).animate({
      scrollLeft: "+=50" 
    }, 50);
  }
  else {
    $(this).animate({
      scrollLeft: "-=50" 
    }, 50);
  }
});

function withdraw() {
  if (menuType=="employee") {
    notify = {
      title: "Withdraw Failed",
      body: `You are not a station owner, you are just an employee. That's why you can't withdraw the money in the safe. Only station owners can withdraw the money here.`,
      priceText: 'Price',
      price: `<span style="font-size: 0.5vw;">$</span>${val}`,
      color: 'red',
    }
    ntopen(notify)
  }else{
    let val = $(".withdraw-input").val()
    $.post(`https://frkn-fuelstationv4/withdraw`, JSON.stringify({id:myFuel["myStation"].id,count:val}), function (x,y) {
    $(".withdraw-input").val('')
    $('.withdraw-input').fadeOut(200)
    $('.withdraw-button').fadeIn(200)
    if (x.status) {
    buttonType = ""
    $('.my-money').html(`<span style="font-size: 0.5vw;">$</span>${Math.floor(x.amount)}<span style="color: #6D7276;"></span>`)
    $('.bg-money').html(`${Math.floor(safeMoney/23)}m`)
    notify = {
        title: "Withdraw Success",
        body: `${x.message}`,
        priceText: 'Price',
        price: `<span style="font-size: 0.5vw;">$</span>${val}`,
        color: 'green',
      }
    } else {
      notify = {
        title: "Withdraw Failed",
        body: `${x.message}`,
        priceText: 'Price',
        price: `<span style="font-size: 0.5vw;">$</span>${val}`,
        color: 'red',
      }
    }
    ntopen(notify)
  })
}
}


function close() {
  $("body").fadeOut(200)
  $.post(`https://frkn-fuelstationv4/exit`, JSON.stringify({}), function (x) { });
  $('.item-container').html('')
  window.location.reload()
}

$(document).on('click', '.map-button', function (e) {
  id = $(this).data("id")

  buttonType = "marked"
  notify =
  {
    title: "Marked",
    body: "The gas station is marked on the map. You can go there and check the place to buy in advance. I recommend it. It will be good for you to see the gas station you will buy beforehand.",
    priceText: '',
    price: `<span style="color: #41C25D;">$</span>${$(this).data("price")}`,
    button: 'Close',
    color: '',
  }

  ntopen(notify)

  $.post(`https://frkn-fuelstationv4/setMap`, JSON.stringify({ id }), function (x) { });
});

$(document).on('click', '.jerry-item .item', function (e) {
  
  if (currentJerry=="electric") {
    dataType = "electric"
  }else{
    dataType = $(this).data("type")
  }

  $.post(`https://frkn-fuelstationv4/buyJerry`, JSON.stringify({dataType}), function (x) { 
    if (x) {
      notify = {
        title: "Buy Jerry Can Success",
        body: x.message,
        priceText: '',
        price: ``,
        color: 'green',
    }
    buttonType = "close"
    ntopen(notify)
  }else{
    notify = {
      title: "Buy Jerry Can Failed",
      body: x.message,
      priceText: '',
      price: ``,
      color: 'red',
    }
    buttonType = "close"
    ntopen(notify)
  }
  });
});


$(document).on('click', '.item-box', function (e) {
  if (electric) {
    return
  }
  var typeText = $(this).find('.type-text');
  var itemPrice = $(this).find('.item-price');
  var mainBgElement = $(this).find('.main-bg');
  var line = $(this).find('.line');
  var customGradientFill = $(this).find('.custom-gradient');
  
  var type = $(this).data("type");
  var priceColor = $(this).data("pricecolor");
  var lineColor = $(this).data("linecolor");
  var mainBgColor = $(this).data("mainbgcolor");
  var myGradient = $(this).data("mygradient");

  $('.veh-name span').css('color', priceColor)
  $('.line-pink').css('background', priceColor)
  $(".basic, .premium, .nitro").css('display', 'none');
  $('.custom-gradient').css('fill', 'url(#paint0_linear_66_87)');
  $("."+type).css('display', 'block');

  $('.select-text').text(type + " Gasoline");

  $('.type-text').css({
    "background": "linear-gradient(266deg, #454545 47.11%, rgba(50, 50, 50, 0.00) 100.68%)",
    "color": "transparent",
    "-webkit-background-clip": "text"
  
  })

  customGradientFill.css("fill", 'url(#'+myGradient+')');

  $('.line').css("fill", "#454545");
  $('.bg-color').css("stop-color", "#323232");
  $('.main-bg').css("fill", '#323232'); 
  $('.item-price').css("color", "#323232");

  $('.rangebox input[type="range"] ').css('background-image' , `linear-gradient(${priceColor}, ${priceColor})`)

  typeText.css({
    "background": "linear-gradient(266deg, #ffffff 47.11%, rgba(255, 255, 255, 0) 100.68%)",
    "color": "transparent",
    "-webkit-background-clip": "text"
  });
  
  mainBgElement.css("fill", mainBgColor); 
  typeText.css("fill", "#EE5B5B"); 
  itemPrice.css("color", priceColor);
  line.css("fill", lineColor);

  currentPrice = $(this).data("price");
  refuelType = $(this).data("type");
});

$(document).on('click', '.gas-box .buy-button', function (e) {
  let price = parse[refuelType] * fuelLiter

  if(setData.ownership==0){
    price = price*2
  }
  

  if (fuelLevel+fuelLiter>=100) {
    notify = {
      title: "Too Much Petrol Error",
      body: `With the petrol you will buy, the petrol in your car will exceed the amount of petrol in the tank, so fill only enough petrol. Your tank should not exceed 100'lt.`,
      priceText: 'Price',
      price: `<span style="color: #41C25D;">$</span>${price}`,
      color: 'red'
    }
    buttonType = "close"
  }else{
    if (setData.ownership==0) {
    parse[refuelType] = parse[refuelType]*2
  }else{
    parse[refuelType] = parse[refuelType]
  }}

  if (fuelLiter == 0) {
    notify = {
      title: "Fuel Error",
      body: `You can't buy 0lt of fuel. You should buy at least 1lt of fuel.`,
      priceText: 'Price',
      price: ``,
      color: 'red'
    }
    buttonType = ""
    ntopen(notify)
    return
  }
  
  $.post(`https://frkn-fuelstationv4/buyGas`, JSON.stringify({ update: fuelLiter, id: setData.id, type: refuelType, liter: fuelLiter, price: price }), function (x) {
  if (x.status) {
      notify = {
        title: "Buy Gas Success",
        body: `${x.message}`,
        priceText: 'Price',
        price: `<span style="color: #41C25D;">$</span>${price}`,
        color: 'green'
      }
      buttonType = "leave"
    } else {
      notify = {
        title: `Buy Gas Failed`,
        body: `${x.message}`,
        priceText: 'Price',
        price: `<span style="color: rgb(238, 91, 91);">$</span>${price}`,
        color: 'red'
      }
      buttonType = ""
    }
    ntopen(notify)
  })
});

buyStationId = 0
$(document).on('click', '.item-container .buy-button', function (e) {
id = buyStationId = $(this).data("id")
  price = $(this).data("price")
  data = jsData["stations"][id - 1]
  if (data.ownership == 0) {
    buttonType = "buy"
    notify =
    {
      title: "Buy Station",
      body: "This station does not have an owner, you can buy this place. I recommend you to go and check the station before you buy it.If you want to buy it, press the button at the bottom. If not, you can press the backspace key.",
      priceText: 'Price',
      price: `<span style="color: #41C25D;">$</span>${price}`,
      button: 'Buy',
      color: 'green'
    }
  } else {
    buttonType = ""
    notify =
    {
      title: "This place has an owner",
      body: `This station has an owner, so you cannot buy it. A person named ${data.owner_name} is the owner of this station. You can find him and ask him to sell you the station`,
      priceText: '',
      price: ``,
      button: 'Close',
      color: 'red',
    }
  }

  ntopen(notify)

});


function ntopen(data) {
  let ntColor, mainColor;

  if (data.color === "green") {
    ntColor = "linear-gradient(90deg, #40C25E 0%, rgba(0, 0, 0, 0.00) 100%)";
    mainColor = "#40C25E";
  } else if (data.color === "red") {
    ntColor = "linear-gradient(90deg, #EE5B5B 0%, #EE5B5B 0.01%, rgba(0, 0, 0, 0.00) 100%)";
    mainColor = "#EE5B5B";
  } else {
    ntColor = "linear-gradient(90deg, #B2B2B2 0%, rgba(0, 0, 0, 0.00) 100%)";
    mainColor = "#737D80";
  }

  openNotify = true;

  $('.ntopen .hr').css('background', mainColor);
  $('.ntopen .linear, .ntopen .linear2').css('background', ntColor);
  $('.ntopen .price,.ntopen .header').css('color', mainColor);

  $(".ntopen").show().animate({ top: `50%` }, 400, function () { });

  $(".ntopen .header").html(data.title);
  $(".ntopen .desc").html(data.body);

  if (data.priceText) {
    $(".ntopen .total-text").html(data.priceText);
  }

  if (data.price) {
    $(".ntopen .price").html(data.price);
  }

  $(".ntopen .close-button").html(data.button);
}


const rangeInputs = document.querySelectorAll('.firstRange')
function handleInputFirst(e) {
  let target = e.target
  if (e.target.type !== 'range') {
    target = document.getElementById('range')
  }
  const min = target.min
  const max = target.max
  const val = target.value
  const frknval = parseFloat(target.value)
  target.style.backgroundSize = (val - min) * 100 / (max - min) + '% 100%'
  $(".liter-zero").html(parseFloat(frknval) + "lt")
  fuelLiter = frknval
  priceUpdate(frknval)
}

function priceUpdate(count) {
  a = parseFloat(currentPrice)
  newprice = a * count
  $(".total-price").html(`$${newprice}<span style="color: rgba(109, 114, 118, 0.18);">.0</span>`)
}

rangeInputs.forEach(input => {
  input.addEventListener('input', handleInputFirst)
})

const bossInputs = document.querySelectorAll('.itemrange');

function handleInputChange(e) {
  const target = e.target;
  const min = target.min;
  const max = target.max;
  const val = target.value;
  const frknval = parseFloat(target.value);

  target.style.backgroundSize = (val - min) * 100 / (max - min) + '% 100%';

  const rangeText = target.closest('.rangebox').nextElementSibling;
  const color = target.dataset.color || '#E44747';

  rangeText.innerHTML = `<span style="color: ${color};">${frknval}</span><span style="font-size: 0.3vw;">$</span> Fill it`;

  fillLiter = frknval;
}

bossInputs.forEach(input => {
  input.addEventListener('input', handleInputChange);
});


$(document).on('click', '.withdraw-button', function (e) {
  $(".withdraw-input").fadeIn(200)
  $(".withdraw-input").focus()
  $(this).fadeOut(200)

})


$(document).on('click', '.refresh-icon', function (e) {
  val = $(".name-change-input").val()
  if (val.length > 0) {
    $.post(`https://frkn-fuelstationv4/changeName`, JSON.stringify({ name: val , id: myFuel["myStation"].id}), function (x) {
      if (x.status) {
        $('.fuel-name').html(`${val} <span style="color: #FFC672;">${auth}</span>`)
        $('.station-name').html(val)
        notify = {
          title: "Change Name Success",
          body: `You have successfully changed the name of your station to ${val}.`,
          priceText: 'New Station Name',
          price: val,
          color: 'green',
        }
      } else {
        notify = {
          title: "Change Name Failed",
          body: `${x.message}`,
          priceText: '',
          price: '',
          color: 'red',
        }
      }
      buttonType = ""
      ntopen(notify)
    });
  }
})



$(document).on('click', '.tank-item', function (e) {
  changeFuelType = $(this).data("type")

  changePriceInput = $(this).find('.liter-price-input')

  $('.tank-item').removeClass('clicked');
  $('.gas-img , .tank-edit').show()
  $('.rangebox , .range-text').hide()
  $('.alt-hr').css({
    "width": "10%",
    "left": "46%",
    "background": "#1D1F20"
  })

  $('.tank-edit').css('background', '#2C2E30')

  $(this).find('.tank-edit').css('display', 'none')
  $('.select-tank').css('display', 'none')

  $(this).find('.alt-hr').css({
    "width": "20%",
    "left": "42%",
    "background": "#6D7276"
  })
  $(this).find('.range-text').show()
  $(this).find('.rangebox').show()
  $(this).addClass('clicked');
  $(this).find('.gas-img').hide()

  $(this).find('.select-tank').css('display', 'block')

})  

$(document).on('click', '.select-tank', function (e) {
  if (changeFuelType == 0) {
    notify =
    {
      title: "Gasoline Type Error",
      body: "If you have not selected the petrol type, please select the petrol type. If you do not select the petrol type, you will not be able to fill your tanker with petrol because we will not know which petrol tanker to fill.",
      priceText: ' ',
      price: ``,
      button: 'Close',
      color: 'red',
    }

    buttonType = ""
    ntopen(notify)
  } else if (fillLiter == 0) {
    notify = {
      title: "Liter Amount Error",
      body: "If you have not selected the quantity of litres, please select the quantity of litres. If you do not select the quantity of litres, you will not be able to fill your tanker with petrol because we will not know how much petrol to fill.",
      priceText: ' ',
      price: ``,
      button: 'Done',
      color: 'red',
    }

    buttonType =""
    ntopen(notify)
  } else {
    let fillPrice = myFuel["config"]["fillPrice"];
    buttonType = ""
    $.post(`https://frkn-fuelstationv4/fill`, JSON.stringify({ type: changeFuelType, price: fillPrice[changeFuelType], id: myFuel["myStation"].id, update: fillLiter }), function (x) { 
      if (x.status) {
        notify = {
          title: "Fill Success",
          body: `${x.message}`,
          priceText: 'Total Money',
          price: fillPrice[changeFuelType],
          color: 'green',
        }
      } else {
        notify = {
          title: "Fill Failed",
          body: `${x.message}`,
          priceText: 'Total Money',
          price: fillPrice[changeFuelType],
          color: 'red',
        }
      }
      ntopen(notify)
    });
  }
}) 

$(document).on('click', '.empty-icon', function (e) {
  $('.empty-icon path').css('fill', '#2E3031')
  path = $(this).find('path')
  page = $(this).data('page')

  $('.members-page , .boss-main-page , .tanker-page').css('display', 'none')

  $(`.${page}`).css('display', 'flex')

  path.css('fill', '#6D7276')
})


