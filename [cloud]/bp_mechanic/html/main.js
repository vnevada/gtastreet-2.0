var orderpart = false

var colorPicker ;

var currentColorMenu = 0;

var extralist;

var colorMenus = {
  0: "color1",
  1: "color2",
  2: "neonColor",
  3: "smokeColor"
};

let freecam = false;
let showui = false;
let isDragging = false;
let dragButton = 0; 
let lastX, lastY;
let zoomLevel = 5.0;
const minZoom = 2.0;
const maxZoom = 15.0;

var openpage = 'main';

var audioPlayer;
var billtimer;

window.addEventListener("resize", resizeColorPicker);

var _0x42da09=_0x2bf3;function _0x2bf3(_0x721fac,_0x4ab70d){var _0x1aaae2=_0x1aaa();return _0x2bf3=function(_0x2bf3c0,_0x17b619){_0x2bf3c0=_0x2bf3c0-0xb4;var _0x779eb2=_0x1aaae2[_0x2bf3c0];return _0x779eb2;},_0x2bf3(_0x721fac,_0x4ab70d);}function _0x1aaa(){var _0x451631=['info','closewaitingbill','1964048VOZwFx','action','money','.mechanic_safe','css','config','openSettings','transactionFile','304506zLoSRa','data','fadeIn','1.0','volume','48930SgWKiH','closemechanic','.billquestion_price','.billquestion','reOrder','pause','removeClass','openMenu','4yeKYZv','6991380OtncjE','6326bRJIhK','openbillquestion','billertime','orders','.mechanicmain','status','bank','fadeOut','.billwait','successwaitingbill','2954631Avhnqq','190BzwAlP','playSound','#safeprice','text','./sounds/','#freecamid','transactionVolume','294aMYqIp','settings','.mechanic_infos','206FhdlsL','time','opacity','html','totalprice','showinfo','addEventListener','6326845IVALRx','.overlay_safemoney_price','state'];_0x1aaa=function(){return _0x451631;};return _0x1aaa();}(function(_0x1ac780,_0x485474){var _0x24cd5d=_0x2bf3,_0x3633ba=_0x1ac780();while(!![]){try{var _0x43694d=-parseInt(_0x24cd5d(0xd3))/0x1*(-parseInt(_0x24cd5d(0xe8))/0x2)+parseInt(_0x24cd5d(0xdd))/0x3*(parseInt(_0x24cd5d(0xd1))/0x4)+parseInt(_0x24cd5d(0xc9))/0x5*(-parseInt(_0x24cd5d(0xe5))/0x6)+-parseInt(_0x24cd5d(0xb7))/0x7+parseInt(_0x24cd5d(0xbc))/0x8+-parseInt(_0x24cd5d(0xc4))/0x9*(-parseInt(_0x24cd5d(0xde))/0xa)+-parseInt(_0x24cd5d(0xd2))/0xb;if(_0x43694d===_0x485474)break;else _0x3633ba['push'](_0x3633ba['shift']());}catch(_0x55f456){_0x3633ba['push'](_0x3633ba['shift']());}}}(_0x1aaa,0x7b816),window[_0x42da09(0xb6)]('message',function(_0x5e5c6b){var _0x49dd5d=_0x42da09;if(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xd0)){var _0x564b61=_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xc5)];$('.mechanicmain_right_balance_2')[_0x49dd5d(0xeb)](formatNumber(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xba)][_0x49dd5d(0xd9)])+'\x20$'),WriteVehicleInfos(_0x5e5c6b[_0x49dd5d(0xc5)]['vehicle']),WriteMainMenu(_0x564b61),OrderWrite(_0x5e5c6b[_0x49dd5d(0xc5)]['orders']),$(_0x49dd5d(0xd7))['fadeIn'](0xc8),openDefaultMechanicPanel(),CreateColorPart(),openpage='main';}else _0x5e5c6b['data'][_0x49dd5d(0xbd)]==_0x49dd5d(0xcd)&&OrderWrite(_0x5e5c6b['data'][_0x49dd5d(0xd6)]);_0x5e5c6b[_0x49dd5d(0xc5)]['action']=='opennotify'&&mechanicNotify(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xe1)],_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xe9)]),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xb5)&&(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xb9)]?$(_0x49dd5d(0xe7))[_0x49dd5d(0xc6)](0x64):$('.mechanic_infos')[_0x49dd5d(0xda)](0x64)),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xca)&&($(_0x49dd5d(0xd7))[_0x49dd5d(0xc0)](_0x49dd5d(0xea),_0x49dd5d(0xc7)),$('.mechanicmain')['fadeOut'](0xc8),$(_0x49dd5d(0xe3))[_0x49dd5d(0xcf)]('preactive'),freecam=![],billtimer&&(clearInterval(billtimer),$('.billwait')[_0x49dd5d(0xda)](0x12c))),_0x5e5c6b[_0x49dd5d(0xc5)]['action']==_0x49dd5d(0xd4)&&($(_0x49dd5d(0xcc))['fadeIn'](0x64),$(_0x49dd5d(0xcb))[_0x49dd5d(0xe1)]('$'+formatNumber(_0x5e5c6b['data'][_0x49dd5d(0xb4)])),billtimer=startTimer(0xa,_0x49dd5d(0xd5),_0x49dd5d(0xcc))),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xbb)&&$(_0x49dd5d(0xdb))['fadeOut'](0x64),_0x5e5c6b[_0x49dd5d(0xc5)]['action']==_0x49dd5d(0xdc)&&confirwithnopay(),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xc2)&&(writeHistory(_0x5e5c6b[_0x49dd5d(0xc5)]['info']['history']),writeStatus(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xba)][_0x49dd5d(0xd8)],_0x5e5c6b['data'][_0x49dd5d(0xc1)],_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xba)]['bank']),$(_0x49dd5d(0xbf))[_0x49dd5d(0xc6)](0xc8),$(_0x49dd5d(0xb8))[_0x49dd5d(0xeb)]('$'+formatNumber(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xba)][_0x49dd5d(0xd9)])),$(_0x49dd5d(0xe0))[_0x49dd5d(0xeb)]('$'+formatNumber(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xba)][_0x49dd5d(0xd9)])),openpage=_0x49dd5d(0xe6)),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]=='refreshmoney'&&($(_0x49dd5d(0xb8))[_0x49dd5d(0xeb)]('$'+formatNumber(_0x5e5c6b['data'][_0x49dd5d(0xbe)])),$(_0x49dd5d(0xe0))[_0x49dd5d(0xeb)]('$'+formatNumber(_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbe)]))),_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xbd)]==_0x49dd5d(0xdf)&&(audioPlayer!=null&&audioPlayer[_0x49dd5d(0xce)](),audioPlayer=new Howl({'src':[_0x49dd5d(0xe2)+_0x5e5c6b['data'][_0x49dd5d(0xc3)]]}),audioPlayer[_0x49dd5d(0xc8)](_0x5e5c6b[_0x49dd5d(0xc5)][_0x49dd5d(0xe4)]),audioPlayer['play']());}));

function soundonline(file, volume) {
  if (audioPlayer != null) {
    audioPlayer.pause();
  }


  
  audioPlayer = new Howl({src: ["./sounds/" + file]});


  audioPlayer.volume(volume);
  audioPlayer.play();
}


(function(_0x3f9267,_0x26db0c){const _0xa5927f=_0x8cf3,_0x3042b5=_0x3f9267();while(!![]){try{const _0xca05b=parseInt(_0xa5927f(0x192))/0x1+-parseInt(_0xa5927f(0x19a))/0x2*(parseInt(_0xa5927f(0x197))/0x3)+-parseInt(_0xa5927f(0x195))/0x4*(-parseInt(_0xa5927f(0x19c))/0x5)+-parseInt(_0xa5927f(0x1c0))/0x6+parseInt(_0xa5927f(0x1af))/0x7+-parseInt(_0xa5927f(0x1ab))/0x8*(parseInt(_0xa5927f(0x1aa))/0x9)+parseInt(_0xa5927f(0x1b9))/0xa;if(_0xca05b===_0x26db0c)break;else _0x3042b5['push'](_0x3042b5['shift']());}catch(_0x33d2b2){_0x3042b5['push'](_0x3042b5['shift']());}}}(_0xa18f,0x438d1));function WriteVehicleInfos(_0x1bfee3){const _0x13041c=_0x8cf3;if(!_0x1bfee3)return;const _0x2fe20e=Math[_0x13041c(0x1ac)](0x0,Math[_0x13041c(0x1c3)](0x64,_0x1bfee3[_0x13041c(0x1a4)]/0x3e8*0x64)),_0x44e798=Math[_0x13041c(0x1ac)](0x0,Math[_0x13041c(0x1c3)](0x64,_0x1bfee3[_0x13041c(0x1bb)]/0x3e8*0x64));let _0x1e1f0d=0x0,_0x308f19=Object['keys'](_0x1bfee3[_0x13041c(0x1a1)])['length'];Object['values'](_0x1bfee3[_0x13041c(0x1a1)])[_0x13041c(0x1b8)](_0x2a549f=>{if(_0x2a549f==='ok')_0x1e1f0d++;});const _0x43f776=_0x308f19>0x0?_0x1e1f0d/_0x308f19*0x64:0x64,_0x41a2b4=$('.mechanicmain_right_vehicleinfos_item');_0x41a2b4['eq'](0x0)[_0x13041c(0x198)]('.mechanicmain_right_vehicleinfos_item_2_full')['css'](_0x13041c(0x1a5),_0x2fe20e+'%'),_0x41a2b4['eq'](0x1)[_0x13041c(0x198)]('.mechanicmain_right_vehicleinfos_item_2_full')[_0x13041c(0x1a7)](_0x13041c(0x1a5),_0x44e798+'%'),_0x41a2b4['eq'](0x2)[_0x13041c(0x198)](_0x13041c(0x193))[_0x13041c(0x1a7)](_0x13041c(0x1a5),_0x43f776+'%');}function _0x8cf3(_0x5d158f,_0xb31481){const _0xa18f51=_0xa18f();return _0x8cf3=function(_0x8cf307,_0x1cdc48){_0x8cf307=_0x8cf307-0x192;let _0x49a7c1=_0xa18f51[_0x8cf307];return _0x49a7c1;},_0x8cf3(_0x5d158f,_0xb31481);}function _0xa18f(){const _0x715257=['7100630GBLzVq','innerHTML','body','alt','.mechanic_safe_1_history','negative','amount','3253734bRYtBs','src','createTextNode','min','createElement','text','#safeoverlmoneywrite','41679cvlkhJ','.mechanicmain_right_vehicleinfos_item_2_full','#statusinvo','4sTTqNf','mechanic_safe_1_history_item','1686OyXJLf','find','classList','604Vqwdnn','toLocaleString','1596395lqJGbo','span','val','div','#statusemplo','wheels','textContent','replace','engine','width','https://bp_mechanic/safeMoneyAction','css','html','No\x20transactions\x20yet','2151iHFPiL','13592gYURzm','max','querySelector','add','2266194wUZxia','img','empty_icon.svg','.overlay_safemoney_price','employ','#statusdaily','appendChild','.overlay_safemoney_input','%\x20/\x20100%','forEach'];_0xa18f=function(){return _0x715257;};return _0xa18f();}function writeStatus(_0x261041,_0x122e9b,_0x9a16dc){const _0x4534e3=_0x8cf3;let _0x4dad85=_0x122e9b['mechanicmaxvault'],_0x30d370=0x0;_0x4dad85>0x0&&(_0x30d370=Math[_0x4534e3(0x1c3)](_0x9a16dc/_0x4dad85*0x64,0x64)),$('.mechanic_safe_status_fill')['css'](_0x4534e3(0x1a5),_0x30d370+'%'),$('.mechanic_safe_status_text')[_0x4534e3(0x1c5)](_0x30d370['toFixed'](0x0)+_0x4534e3(0x1b7)),$(_0x4534e3(0x1b4))[_0x4534e3(0x1a8)]('$'+formatNumber(_0x261041['daily'])),$(_0x4534e3(0x194))[_0x4534e3(0x1a8)](_0x261041['invo']),$(_0x4534e3(0x1a0))[_0x4534e3(0x1a8)](_0x261041[_0x4534e3(0x1b3)]);}function safemoney(_0x424f51){const _0x258d8e=_0x8cf3;if(!_0x424f51){CloseOverlay();return;}let _0x1fad23=parseInt($(_0x258d8e(0x1b2))[_0x258d8e(0x1c5)]()[_0x258d8e(0x1a3)](/[^0-9]/g,'')),_0x564884=parseInt($(_0x258d8e(0x1b6))[_0x258d8e(0x19e)]());if(!_0x564884||_0x564884<=0x0){mechanicNotify('Please\x20enter\x20a\x20valid\x20amount!');return;}$['post'](_0x258d8e(0x1a6),JSON['stringify']({'amount':_0x564884,'type':$(_0x258d8e(0x1c6))[_0x258d8e(0x1c5)]()})),CloseOverlay(),$('.overlay_safemoney_input')[_0x258d8e(0x19e)]('');}function writeHistory(_0x28312e){const _0xd2adb8=_0x8cf3,_0x1e6985=document[_0xd2adb8(0x1ad)](_0xd2adb8(0x1bd));if(!_0x1e6985)return;_0x1e6985[_0xd2adb8(0x1ba)]='';if(!_0x28312e||_0x28312e['length']===0x0){const _0x5d20f9=document[_0xd2adb8(0x1c4)](_0xd2adb8(0x19f));_0x5d20f9[_0xd2adb8(0x199)]['add']('mechanic_safe_1_history_empty');const _0x1b3837=document[_0xd2adb8(0x1c4)](_0xd2adb8(0x1b0));_0x1b3837[_0xd2adb8(0x1c1)]=_0xd2adb8(0x1b1),_0x1b3837[_0xd2adb8(0x1bc)]='No\x20history';const _0x52463f=document[_0xd2adb8(0x1c4)](_0xd2adb8(0x19f));_0x52463f[_0xd2adb8(0x1a2)]=_0xd2adb8(0x1a9),_0x5d20f9[_0xd2adb8(0x1b5)](_0x1b3837),_0x5d20f9[_0xd2adb8(0x1b5)](_0x52463f),_0x1e6985[_0xd2adb8(0x1b5)](_0x5d20f9);return;}_0x28312e[_0xd2adb8(0x1b8)](_0x3638cf=>{const _0x5098d8=_0xd2adb8,_0x9c785d=document[_0x5098d8(0x1c4)]('div');_0x9c785d[_0x5098d8(0x199)][_0x5098d8(0x1ae)](_0x5098d8(0x196)),_0x9c785d[_0x5098d8(0x199)][_0x5098d8(0x1ae)](_0x3638cf['amount']>=0x0?'positive':_0x5098d8(0x1be));const _0x4f10e6=document[_0x5098d8(0x1c4)](_0x5098d8(0x19d));_0x4f10e6[_0x5098d8(0x1a2)]=(_0x3638cf[_0x5098d8(0x1bf)]>=0x0?'+\x20':'-\x20')+'$'+Math['abs'](_0x3638cf['amount'])[_0x5098d8(0x19b)](),_0x9c785d[_0x5098d8(0x1b5)](_0x4f10e6),_0x9c785d[_0x5098d8(0x1b5)](document[_0x5098d8(0x1c2)]('\x20'+_0x3638cf['text'])),_0x1e6985[_0x5098d8(0x1b5)](_0x9c785d);});}

function takemoney(state) {

  if (state == 'take'){
    $('#safeoverlmoneywrite').html('WITHDRAW');
  }else{  
    $('#safeoverlmoneywrite').html('DEPOSIT');
  }
  $('.overlay_safemoney_input').val('');


  OpenOverlay("safemoney", 500);
  
}

function startTimer(seconds,timertype,help) {
    let remaining = seconds;

  
    $(help+"_menu_timer_text").text(remaining + "s For Time Out");

  
    let interval = setInterval(function() {
        remaining--;

        $(help+"_menu_timer_text").text(remaining + "s For Time Out");

        if (remaining <= 0) {
            clearInterval(interval);
            $(help+"_menu_timer_text").text("Time Out!");
            stoptimer(timertype);
       
        }
    }, 1000);

    return interval; 
}




function billquestionconfirm(state) {

  $.post("https://bp_mechanic/billquestiongo", JSON.stringify({
      state:state
  }));
  $('.billquestion').fadeOut(100);

}


function stoptimer(state) {
 
  if (state == 'billertime'){
     $('.billquestion').fadeOut(100);
  }else if(state == 'billerwait'){
    $('.billwait').fadeOut(300);
  }
}


function purchaseclick() {
   
    $(".overlay_paymenu_playerlist_list").hide(); 
    $(".inp-cbx").prop("checked", false);
    $('#customselectid').val('none');
    
    $.post("https://bp_mechanic/getPayInfo", JSON.stringify({}), function(response) {
        if (!response) return;

       
        $(".overlay_paymenu_price").text("$" + formatNumber(response.amount));

        if (response.billstate){
          $('.overlay_paymenu_playerlist').fadeIn(0);
        }else{
          $('.overlay_paymenu_playerlist').fadeOut(0);

        }
     

       
        OpenOverlay("paymenu", 500);
    });
}


function allrestart() {
  $.post("https://bp_mechanic/restartmech", JSON.stringify({

  }));
}

// ----- color menu -----------------------------------

function getCurrentColorMenu() {
  return colorMenus[currentColorMenu];
}

function nextColorMenu() {
  currentColorMenu++;
  if (currentColorMenu > Object.keys(colorMenus).length - 1) {
    currentColorMenu = 0; 
  }
  updateColorMenuUI();
}

function prevColorMenu() {
  currentColorMenu--;
  if (currentColorMenu < 0) {
    currentColorMenu = Object.keys(colorMenus).length - 1; 
  }
  updateColorMenuUI();
}


function updateColorMenuUI() {
  const menuName = getCurrentColorMenu();


  if (menuName == 'color1'){
    $(".mechanicmain_right_others_colorpart_top").text('COLOR 1');
  }else if (menuName == 'color2'){
    $(".mechanicmain_right_others_colorpart_top").text('COLOR 2');
  }else if (menuName == 'neonColor'){
    $(".mechanicmain_right_others_colorpart_top").text('NEON COLOR');
  }else if (menuName == 'smokeColor'){
    $(".mechanicmain_right_others_colorpart_top").text('SMOKE COLOR');
  }
  
}


$(".inp-cbx").on("change", function() {
    if ($(this).is(":checked")) {

        $.post("https://bp_mechanic/getplayerlist", JSON.stringify({}), function(response) {
          
          if (!response) return;
            const $select = $(".overlay_paymenu_playerlist_list select");
            $select.empty();
            $select.append('<option value="none">None Select</option>');

            $.each(response.players, function(i, player) {
                $select.append(`<option value="${player.id}">${player.name} (#${player.id})</option>`);
            });
          $(".overlay_paymenu_playerlist_list").show();   

        });
    } else {
        $(".overlay_paymenu_playerlist_list").hide();   
    }
});

// -----------------------------------------------------------------

function openDefaultMechanicPanel() {

    const firstBtn = $(".mechanicmain_right_2_item").first();
    if (firstBtn.length) {
        firstBtn.trigger("click"); 
    }
}

function CreateColorPart() {
  if (colorPicker) {
    return;
  }

  currentColorMenu = 0

  colorPicker = new iro.ColorPicker("#colorPanel", {
    width: 1, 
    color: "rgb(255, 0, 0)",
    borderWidth: 0,
    borderColor: "#fff",
    handleRadius: 4,
    layout: [
      {
        component: iro.ui.Box,
      },
      {
        component: iro.ui.Slider,
        options: {
          id: 'hue-slider',
          sliderType: 'hue',
          sliderSize:6,
        }
      }
    ]
  });

  colorPicker.on("color:change", function(color) {
    const { r, g, b } = color.rgb;
   

    $.post("https://bp_mechanic/colorChanged", JSON.stringify({
        types : getCurrentColorMenu(),
        r: r, 
        g : g, 
        b : b 
    }));
  });

  resizeColorPicker();
}







function resizeColorPicker() {
    const container = document.getElementById("colorPanel");
    const size = Math.min(container.offsetWidth, container.offsetHeight);
    if (size > 0 && colorPicker) {
      colorPicker.resize(size - 10); 
    }
}


(function(_0x252dc0,_0x49d1c5){const _0x205420=_0x57a3,_0xf380a3=_0x252dc0();while(!![]){try{const _0x206777=parseInt(_0x205420(0x1f6))/0x1+-parseInt(_0x205420(0x1e0))/0x2*(parseInt(_0x205420(0x1e1))/0x3)+parseInt(_0x205420(0x1ed))/0x4+parseInt(_0x205420(0x215))/0x5*(parseInt(_0x205420(0x1e5))/0x6)+-parseInt(_0x205420(0x1e4))/0x7*(parseInt(_0x205420(0x1f7))/0x8)+-parseInt(_0x205420(0x1f0))/0x9+-parseInt(_0x205420(0x202))/0xa;if(_0x206777===_0x49d1c5)break;else _0xf380a3['push'](_0xf380a3['shift']());}catch(_0x27cbf1){_0xf380a3['push'](_0xf380a3['shift']());}}}(_0xcf55,0x4616b));function _0x57a3(_0xf8d922,_0x11e07a){const _0xcf55a5=_0xcf55();return _0x57a3=function(_0x57a3a2,_0x4b7777){_0x57a3a2=_0x57a3a2-0x1d9;let _0x2b8e0a=_0xcf55a5[_0x57a3a2];return _0x2b8e0a;},_0x57a3(_0xf8d922,_0x11e07a);}function WriteMainMenu(_0x478924){const _0x34f909=_0x57a3,_0x4befc7=Object[_0x34f909(0x1df)](_0x478924);$(_0x34f909(0x204))[_0x34f909(0x206)](''),$(_0x34f909(0x1fc))[_0x34f909(0x206)]('');const _0x47f254=_0x34f909(0x211);$(_0x34f909(0x1fc))[_0x34f909(0x1ee)](_0x47f254),_0x4befc7[_0x34f909(0x20f)](function(_0x2ad823,_0x2e0a29){const _0x14fbf4=_0x34f909;if(_0x2ad823[_0x14fbf4(0x1f9)]!=undefined&&(_0x2ad823[_0x14fbf4(0x1fb)]>0x1||_0x2ad823[_0x14fbf4(0x208)]&&Object['keys'](_0x2ad823['list'])['length']>0x0)){const _0x5be5e8=_0x14fbf4(0x210)+_0x2e0a29+_0x14fbf4(0x1fa)+_0x2ad823[_0x14fbf4(0x20d)]+_0x14fbf4(0x1ec)+_0x2ad823[_0x14fbf4(0x1f9)]+_0x14fbf4(0x200);$(_0x14fbf4(0x204))[_0x14fbf4(0x1ee)](_0x5be5e8);}}),$(_0x34f909(0x1e6))['off']('click')['on']('click',function(){const _0x2b8fd7=_0x34f909,_0x3f6f54=$(this)[_0x2b8fd7(0x1e3)](_0x2b8fd7(0x1ea)),_0x4e9cee=_0x4befc7[_0x3f6f54];soundonline('selection.wav',0.3),$(_0x2b8fd7(0x1e6))[_0x2b8fd7(0x1e2)](_0x2b8fd7(0x1f4)),$(this)[_0x2b8fd7(0x21a)](_0x2b8fd7(0x1f4)),$[_0x2b8fd7(0x1fe)]('https://bp_mechanic/cameraChange',JSON[_0x2b8fd7(0x216)]({'category':_0x4e9cee})),$(_0x2b8fd7(0x1fc))['removeClass']('active'),setTimeout(()=>{const _0x21343e=_0x2b8fd7;WriteSubMenu(_0x4e9cee),$(_0x21343e(0x1fc))[_0x21343e(0x21a)](_0x21343e(0x1f4));},0xc8);});}let clickTimer=null;function _0xcf55(){const _0x4158eb=['append','off','199170zhhccz','https://bp_mechanic/selectSubItem','\x20#Stock','price','active','extra','457484aunYtR','173464koKqHg','wheelsira','label','\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_mainlist_item_img\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<img\x20src=\x22icons/','max','.mechanicmain_left_1_sublist','state','post','find','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>','https://bp_mechanic/addOrderItem','2815850XBCYTn','\x22\x20data-extra=\x22','.mechanicmain_left_1_mainlist','\x22\x20data-price=\x22','html','\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_1\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20','list','\x22\x20\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20data-index=\x22','.mechanicmain_left_1_sublist_item','toLocaleString','\x22\x20data-wheelsira\x20=\x20\x22','name','https://bp_mechanic/toggleExtra','forEach','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_mainlist_item\x22\x20data-index=\x22','\x20<div\x20class=\x22mechanicmain_left_1_sublist_empty\x22>\x20<div\x20class=\x22mechanicmain_left_1_sublist_empty_img\x22>\x20<img\x20src=\x22empty.svg\x22\x20alt=\x22empty\x22>\x20</div>\x20<div\x20class=\x22mechanicmain_left_1_sublist_empty_text\x22>\x20Select\x20an\x20item\x20from\x20the\x20Menu\x20</div>\x20</div>','selected','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_2\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20$\x20','cost','50IlYjDP','stringify','current','percent_cost','https://bp_mechanic/getWheelMods','addClass','\x20Added\x20to\x20the\x20list!','mod','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item\x20','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item\x22\x20\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20data-index=\x22','\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22dot\x22></div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>','mods','values','274wESIIz','11919gdEXGw','removeClass','data','35SfQyLt','264414KPNNSW','.mechanicmain_left_1_mainlist_item','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_2\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22custom-radio\x20','entries','\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_1\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20','index','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_2\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<svg\x20width=\x222.5vh\x22\x20height=\x222.5vh\x22\x20viewBox=\x220\x200\x2024\x2024\x22\x20fill=\x22none\x22\x20xmlns=\x22http://www.w3.org/2000/svg\x22>\x20<circle\x20cx=\x225\x22\x20cy=\x2212\x22\x20r=\x222\x22\x20stroke=\x22#7b7c7c\x22\x20stroke-width=\x221\x22/>\x20<circle\x20cx=\x2212\x22\x20cy=\x2212\x22\x20r=\x222\x22\x20stroke=\x22#7b7c7c\x22\x20stroke-width=\x221\x22/>\x20<circle\x20cx=\x2219\x22\x20cy=\x2212\x22\x20r=\x222\x22\x20stroke=\x22#7b7c7c\x22\x20stroke-width=\x221\x22/>\x20</svg>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>','.png\x22\x20alt=\x22\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_mainlist_item_text\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20','1381360gSatkv'];_0xcf55=function(){return _0x4158eb;};return _0xcf55();}function WriteSubMenu(_0x264943){const _0x2606ae=_0x57a3;$(_0x2606ae(0x1fc))[_0x2606ae(0x206)]('');if(_0x264943[_0x2606ae(0x1da)]&&_0x264943[_0x2606ae(0x1ea)]!=0x65&&_0x264943[_0x2606ae(0x1ea)]!=0x66&&_0x264943[_0x2606ae(0x1ea)]!=0x67&&_0x264943[_0x2606ae(0x1ea)]!=0x68&&_0x264943[_0x2606ae(0x1ea)]!=0x12&&_0x264943['index']!=0x17&&_0x264943['index']!=0x69)Object[_0x2606ae(0x1e8)](_0x264943[_0x2606ae(0x1da)])[_0x2606ae(0x20f)](([_0x58aeb1,_0x5c2a97])=>{const _0x440e13=_0x2606ae,_0x3a7a70=parseInt(_0x58aeb1);if(_0x3a7a70>=_0x264943[_0x440e13(0x1fb)])return;const _0x8b8276=_0x3a7a70===0x0?0x0:_0x264943['cost']*(_0x3a7a70||0x1),_0x493d01=_0x3a7a70===0x0?_0x264943['label']+_0x440e13(0x1f2):_0x264943[_0x440e13(0x1f9)]+'\x20#'+_0x3a7a70,_0x2bb59d=_0x264943[_0x440e13(0x217)]===-0x1&&_0x3a7a70===0x0||_0x3a7a70===_0x264943[_0x440e13(0x217)]+0x1,_0x3eb762=_0x440e13(0x1db)+(_0x2bb59d?_0x440e13(0x212):'')+'\x22\x20\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20data-index=\x22'+_0x3a7a70+_0x440e13(0x205)+_0x8b8276+_0x440e13(0x1e9)+_0x493d01+_0x440e13(0x213)+_0x8b8276[_0x440e13(0x20b)]()+_0x440e13(0x200);$('.mechanicmain_left_1_sublist')[_0x440e13(0x1ee)](_0x3eb762);});else{if(_0x264943['list']&&_0x264943['index']!=0x17&&_0x264943[_0x2606ae(0x1ea)]!=0x69)Object['entries'](_0x264943[_0x2606ae(0x208)])[_0x2606ae(0x20f)](([_0x427111,_0x53df52])=>{const _0x2c6569=_0x2606ae;let _0x56a765=_0x264943[_0x2c6569(0x214)]*(_0x264943[_0x2c6569(0x218)]?_0x53df52*_0x264943['percent_cost']/0x64:0x1);(_0x53df52===0x0||_0x53df52===-0x1)&&(_0x56a765=0x0);const _0x425ff8=_0x264943[_0x2c6569(0x217)]===_0x53df52,_0x57de67=_0x2c6569(0x1db)+(_0x425ff8?'selected':'')+_0x2c6569(0x209)+_0x53df52+'\x22\x20data-price=\x22'+_0x56a765+'\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_1\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20'+_0x427111+_0x2c6569(0x213)+_0x56a765['toLocaleString']()+_0x2c6569(0x200);$(_0x2c6569(0x1fc))[_0x2c6569(0x1ee)](_0x57de67);});else{if(_0x264943[_0x2606ae(0x1ea)]==0x17&&_0x264943[_0x2606ae(0x1ea)]!=0x69)Object[_0x2606ae(0x1e8)](_0x264943['list']['WheelType'])[_0x2606ae(0x20f)](([_0x4bdb0c,_0xc7765e])=>{const _0x49be46=_0x2606ae,_0x2d66c4='\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item\x22\x20\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20data-index=\x22'+_0x264943[_0x49be46(0x1ea)]+_0x49be46(0x20c)+_0xc7765e+'\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_1\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20'+_0x4bdb0c+_0x49be46(0x1eb);$(_0x49be46(0x1fc))[_0x49be46(0x1ee)](_0x2d66c4);});else _0x264943[_0x2606ae(0x1ea)]==0x69&&Object['entries'](_0x264943[_0x2606ae(0x208)])[_0x2606ae(0x20f)](([_0x5f120a,_0x40aa73])=>{const _0x5dd23f=_0x2606ae,_0x3e24f9=_0x40aa73[_0x5dd23f(0x1fd)]===0x1,_0xc4ea81=_0x5dd23f(0x1dc)+_0x264943[_0x5dd23f(0x1ea)]+_0x5dd23f(0x203)+_0x40aa73['id']+_0x5dd23f(0x207)+_0x40aa73[_0x5dd23f(0x1f9)]+_0x5dd23f(0x1e7)+(_0x3e24f9?_0x5dd23f(0x1f4):'')+_0x5dd23f(0x1dd);$('.mechanicmain_left_1_sublist')[_0x5dd23f(0x1ee)](_0xc4ea81);});}}$(_0x2606ae(0x20a))[_0x2606ae(0x1ef)]('click')['on']('click',function(){const _0xb53ef4=_0x2606ae,_0x4d1fc0=$(this)[_0xb53ef4(0x1e3)](_0xb53ef4(0x1ea));if(_0x4d1fc0==0x69){const _0x5f1e1c=$(this)[_0xb53ef4(0x1e3)](_0xb53ef4(0x1f5)),_0x22987f=$(this)[_0xb53ef4(0x1ff)]('.custom-radio'),_0x24bcf8=!_0x22987f['hasClass'](_0xb53ef4(0x1f4));_0x24bcf8?_0x22987f[_0xb53ef4(0x21a)]('active'):_0x22987f['removeClass'](_0xb53ef4(0x1f4));$[_0xb53ef4(0x1fe)](_0xb53ef4(0x20e),JSON[_0xb53ef4(0x216)]({'id':_0x5f1e1c,'state':_0x24bcf8}));return;}if(_0x4d1fc0==0x17){const _0x148d6c=$(this)['data'](_0xb53ef4(0x1f8));$[_0xb53ef4(0x1fe)](_0xb53ef4(0x219),JSON[_0xb53ef4(0x216)]({'wheelType':_0x148d6c}),function(_0x179b71){const _0x1c271b=_0xb53ef4;WriteWheelMods(_0x264943,_0x179b71[_0x1c271b(0x1de)],_0x179b71[_0x1c271b(0x217)],_0x148d6c);});return;}$(_0xb53ef4(0x20a))[_0xb53ef4(0x1e2)](_0xb53ef4(0x212)),$(this)[_0xb53ef4(0x21a)](_0xb53ef4(0x212)),$[_0xb53ef4(0x1fe)](_0xb53ef4(0x1f1),JSON[_0xb53ef4(0x216)]({'mechanic':_0x264943,'sira':_0x4d1fc0}));}),$(_0x2606ae(0x20a))[_0x2606ae(0x1ef)]('dblclick')['on']('dblclick',function(){const _0x218ff4=_0x2606ae,_0x39992e=$(this)['data'](_0x218ff4(0x1ea)),_0x116850=$(this)[_0x218ff4(0x1e3)](_0x218ff4(0x1f3));if(_0x39992e==0x69)return;if(_0x39992e==0x17)return;$[_0x218ff4(0x1fe)](_0x218ff4(0x201),JSON['stringify']({'mechanic':_0x264943,'index':_0x39992e,'price':_0x116850}),function(_0x1888c1){const _0x1ddc24=_0x218ff4;mechanicNotify(_0x264943[_0x1ddc24(0x1f9)]+_0x1ddc24(0x1d9)),OrderWrite(_0x1888c1);});});}

function _0xf092(_0x589bf0,_0x72f10f){const _0x24f7bd=_0x24f7();return _0xf092=function(_0xf092a9,_0x3cb4bb){_0xf092a9=_0xf092a9-0x11d;let _0x3cb297=_0x24f7bd[_0xf092a9];return _0x3cb297;},_0xf092(_0x589bf0,_0x72f10f);}(function(_0x4c4d05,_0x4de288){const _0x4fa564=_0xf092,_0x28d038=_0x4c4d05();while(!![]){try{const _0x2649b1=parseInt(_0x4fa564(0x13a))/0x1+parseInt(_0x4fa564(0x122))/0x2*(parseInt(_0x4fa564(0x129))/0x3)+-parseInt(_0x4fa564(0x121))/0x4*(-parseInt(_0x4fa564(0x131))/0x5)+parseInt(_0x4fa564(0x13c))/0x6+parseInt(_0x4fa564(0x132))/0x7*(parseInt(_0x4fa564(0x120))/0x8)+parseInt(_0x4fa564(0x126))/0x9*(-parseInt(_0x4fa564(0x13d))/0xa)+-parseInt(_0x4fa564(0x142))/0xb*(parseInt(_0x4fa564(0x141))/0xc);if(_0x2649b1===_0x4de288)break;else _0x28d038['push'](_0x28d038['shift']());}catch(_0x27abda){_0x28d038['push'](_0x28d038['shift']());}}}(_0x24f7,0x91e98));function _0x24f7(){const _0x3f527c=['\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_1\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item_2\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20$\x20','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>','12mOgRHq','14907794tyVIQU','\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20class=\x22mechanicmain_left_1_sublist_item\x20','removeClass','off','dblclick','click','2980664FoScWT','276ENwadF','10YFmNIy','cost','\x22\x20\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20data-index=\x22','toLocaleString','3303ruQeOn','\x22\x20data-price=\x22','addClass','345369vDtirl','stringify','.mechanicmain_left_1_sublist_item','label','keys','data','index','entries','24230jxvWaS','21mUNgyn','price','https://bp_mechanic/addOrderItem','html','selected','<div\x20class=\x22empty\x22>No\x20wheels\x20available</div>','post','append','410570nqRmst','.mechanicmain_left_1_sublist','3295050LlNQtk','28190ROHQQd'];_0x24f7=function(){return _0x3f527c;};return _0x24f7();}function WriteWheelMods(_0x434d8f,_0x285844,_0x41fdba,_0xeb055c){const _0x17e01e=_0xf092;$(_0x17e01e(0x13b))[_0x17e01e(0x135)]('');if(!_0x285844||Object[_0x17e01e(0x12d)](_0x285844)['length']===0x0){$(_0x17e01e(0x13b))[_0x17e01e(0x135)](_0x17e01e(0x137));return;}Object[_0x17e01e(0x130)](_0x285844)['forEach'](([_0x25b2df,_0x59a162])=>{const _0x2cdc18=_0x17e01e,_0x35e9d8=parseInt(_0x25b2df),_0x157ffd=_0x35e9d8===0x0?0x0:_0x434d8f[_0x2cdc18(0x123)]*(_0x35e9d8||0x1),_0x42be98=_0x35e9d8===_0x41fdba,_0x2df284=_0x2cdc18(0x143)+(_0x42be98?_0x2cdc18(0x136):'')+_0x2cdc18(0x124)+_0x35e9d8+_0x2cdc18(0x127)+_0x157ffd+_0x2cdc18(0x13e)+_0x59a162+_0x2cdc18(0x13f)+_0x157ffd[_0x2cdc18(0x125)]()+_0x2cdc18(0x140);$(_0x2cdc18(0x13b))[_0x2cdc18(0x139)](_0x2df284);}),$(_0x17e01e(0x12b))[_0x17e01e(0x11d)](_0x17e01e(0x11f))['on'](_0x17e01e(0x11f),function(){const _0x2ba864=_0x17e01e,_0x4cddf8=$(this)['data']('index');$(_0x2ba864(0x12b))[_0x2ba864(0x144)](_0x2ba864(0x136)),$(this)[_0x2ba864(0x128)]('selected'),$[_0x2ba864(0x138)]('https://bp_mechanic/selectSubItem',JSON[_0x2ba864(0x12a)]({'mechanic':_0x434d8f,'sira':_0x4cddf8,'wheeltype':_0xeb055c}));}),$(_0x17e01e(0x12b))[_0x17e01e(0x11d)](_0x17e01e(0x11e))['on'](_0x17e01e(0x11e),function(){const _0x8cd9aa=_0x17e01e,_0x3c8381=$(this)[_0x8cd9aa(0x12e)](_0x8cd9aa(0x12f)),_0x2e0e50=$(this)['data'](_0x8cd9aa(0x133));$[_0x8cd9aa(0x138)](_0x8cd9aa(0x134),JSON[_0x8cd9aa(0x12a)]({'mechanic':_0x434d8f,'index':_0x3c8381,'price':_0x2e0e50,'wheeltype':_0xeb055c}),function(_0x2048a6){const _0x4123a8=_0x8cd9aa;mechanicNotify(_0x434d8f[_0x4123a8(0x12c)]+'\x20Wheel\x20Added\x20to\x20the\x20list!'),OrderWrite(_0x2048a6);});});}

function OrderWrite(data) {
    if (data.list.length > 0){
        $('.mechanicmain_left_1_total_orderbutton').fadeIn(0);
    }else{
       $('.mechanicmain_left_1_total_orderbutton').fadeOut(0);
    }

    if (orderpart){
       $('.mechanic_orderlist_list').html('');

       for (let i = 0; i < data.list.length; i++) {
        const element = data.list[i];
        $('.mechanic_orderlist_list').append('<div class="mechanic_orderlist_list_item"> <div class="mechanic_orderlist_list_item_1"> '+formatNumber(element.label)+' </div> <div class="mechanic_orderlist_list_item_2"> $ '+formatNumber(element.price)+' </div> </div>');
       }

       $('.mechanic_orderlist_total_item_2').html('$ '+formatNumber(data.totalprice));
    }

    $('.mechanicmain_left_1_total_2').html('$ '+formatNumber(data.totalprice));
}


$('.mechanic_orderlist').on('click', function (e) {
  if ($(e.target).is('.mechanic_orderlist')) {
    $('.mechanic_orderlist').fadeOut(300);
    orderpart = false;
  }
});


$(".mechanicmain_right_2_item").on("click", function(){
    const target = $(this).data("right");

    
    $(".mechanicmain_right_2_item").removeClass("active");
    $(this).addClass("active");

    
    $("[data-panel]").not(`[data-panel='${target}']`).fadeOut(0);

    

    
    $(`[data-panel='${target}']`).fadeIn(0);
    
    if (target == 'others'){
      onOpenMenuOthersInit();
      $('.mechanicmain_right_others_others_item_addmain').hide();

    }else if (target == 'settings'){
      $.post("https://bp_mechanic/getHandling", JSON.stringify({
      }), function(data) {
        if (data){
          $('.mechanicmain_right_others_settings_block_hand').fadeIn(0);
          let handling = data 

          $(".stance_slider").each(function() {
              let key = $(this).data("key");
              if (handling[key] !== undefined) {
                  $(this).val(handling[key]);
                  $(this).siblings(".slider_value").text(handling[key].toFixed(2));
              }
          });
        }else{

          $('.mechanicmain_right_others_settings_block_hand').fadeOut(0);

        }
        
      
      });
    }
});



function formatNumber(num) {
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}

function OpenOrderList() {
    $.post("https://bp_mechanic/getorders", JSON.stringify({
    }), function(data) {
        orderpart = true
        OrderWrite(data);
        $('.mechanic_orderlist').fadeIn(300);
       
    
    });
  
}


function confirwithnopay(params) {
  CloseOverlay();

  $.post("https://bp_mechanic/confirmnopay", JSON.stringify({
  }), function(data) {
      
    
  
  });
}


function payconfirm() {
  var getselected = $('#customselectid').val();
  CloseOverlay();
  $.post("https://bp_mechanic/payconfirm", JSON.stringify({
      state : getselected
    }), function(data) {
        
      if (data){

      }
    
  });


  if (getselected != 'none'){
    $('.billwait').fadeIn(300);
    billtimer = startTimer(10, "billerwait", ".billwait");
  }



}





function paycancel() {
  CloseOverlay();
}


function mechanicNotify(message, duration = 3000) {
    const container = document.querySelector('.mechanic-notify-container');

    const notify = document.createElement('div');
    notify.classList.add('mechanic-notify');
    notify.innerText = message;

    container.appendChild(notify);


    setTimeout(() => {
        notify.classList.add('show');
    }, 50);

 
    setTimeout(() => {
        notify.classList.remove('show');
        setTimeout(() => notify.remove(), 400);
    }, duration);
}




const othersState = new Map(); 




(function(_0x27abda,_0x15c035){const _0x37cdb6=_0x5e4d,_0x107742=_0x27abda();while(!![]){try{const _0x145c38=parseInt(_0x37cdb6(0x1d1))/0x1+-parseInt(_0x37cdb6(0x1ce))/0x2*(-parseInt(_0x37cdb6(0x1c8))/0x3)+-parseInt(_0x37cdb6(0x1df))/0x4+parseInt(_0x37cdb6(0x1cd))/0x5*(-parseInt(_0x37cdb6(0x1dc))/0x6)+parseInt(_0x37cdb6(0x1d8))/0x7*(parseInt(_0x37cdb6(0x1d7))/0x8)+parseInt(_0x37cdb6(0x1d2))/0x9*(parseInt(_0x37cdb6(0x1d4))/0xa)+parseInt(_0x37cdb6(0x1cb))/0xb*(-parseInt(_0x37cdb6(0x1de))/0xc);if(_0x145c38===_0x15c035)break;else _0x107742['push'](_0x107742['shift']());}catch(_0x3d8162){_0x107742['push'](_0x107742['shift']());}}}(_0x5cbe,0x5b0ec));function _0x5e4d(_0x3948c8,_0xc67bf0){const _0x5cbe02=_0x5cbe();return _0x5e4d=function(_0x5e4dc0,_0x5c4035){_0x5e4dc0=_0x5e4dc0-0x1c2;let _0x26f90a=_0x5cbe02[_0x5e4dc0];return _0x26f90a;},_0x5e4d(_0x3948c8,_0xc67bf0);}function _0x5cbe(){const _0x4cb3bd=['.mechanicmain_right_others_others_item','hide','set','length','.mechanicmain_right_others_others_item_change_2_text','68814lsPLmd','show','data','1344167VvfzrQ','find','436685RsRRuG','50OVGozs','othersChangeOption','name','206511AJaGhG','68463QTvokJ','click','310pkCuxl','get','off','18728WYMYce','1841WXbaGL','idx','text','last','12kOMgCo','.mechanicmain_right_others_others_item_change_1','96YRzdWT','424956JhJHuh','.mechanicmain_right_others_others_item_addmain','stringify','https://bp_mechanic/','key'];_0x5cbe=function(){return _0x4cb3bd;};return _0x5cbe();}function initOthersSliders(){const _0x3ff798=_0x5e4d;$(_0x3ff798(0x1c3))['each'](function(){const _0x43b1dc=_0x3ff798,_0x98f0bf=$(this),_0x49f5db=_0x98f0bf[_0x43b1dc(0x1ca)](_0x43b1dc(0x1c2));if(!_0x49f5db||!PAINT_DB[_0x49f5db])return;othersState[_0x43b1dc(0x1c5)](this,{'key':_0x49f5db,'idx':0x0});const _0x47ccd2=_0x98f0bf['find'](_0x43b1dc(0x1c7)),_0x1d1a42=_0x98f0bf[_0x43b1dc(0x1cc)](_0x43b1dc(0x1dd)),_0xa69fb3=_0x1d1a42['first'](),_0x55e174=_0x1d1a42[_0x43b1dc(0x1db)]();function _0x13122e(){const _0xecc90b=_0x43b1dc,_0xa526e2=othersState['get'](_0x98f0bf[0x0]),_0x17538c=PAINT_DB[_0xa526e2[_0xecc90b(0x1c2)]],_0x2040b8=_0x17538c[_0xa526e2[_0xecc90b(0x1d9)]];_0x47ccd2[_0xecc90b(0x1da)](_0x2040b8?_0x2040b8['name']:'—');}function _0x2082a1(){const _0x63afcb=_0x43b1dc,_0x8ebc86=othersState['get'](_0x98f0bf[0x0]),_0x302b47=PAINT_DB[_0x8ebc86[_0x63afcb(0x1c2)]],_0x10ab21=_0x302b47[_0x8ebc86[_0x63afcb(0x1d9)]],_0x53bc62=_0x63afcb(0x1cf);$('.mechanicmain_right_others_others_item_addmain')[_0x63afcb(0x1c4)](),_0x98f0bf[_0x63afcb(0x1cc)](_0x63afcb(0x1e0))[_0x63afcb(0x1c9)](),$['post'](_0x63afcb(0x1e2)+_0x53bc62,JSON[_0x63afcb(0x1e1)]({'key':_0x8ebc86['key'],'id':_0x10ab21['id'],'name':_0x10ab21[_0x63afcb(0x1d0)]}));}_0xa69fb3[_0x43b1dc(0x1d6)](_0x43b1dc(0x1d3))['on'](_0x43b1dc(0x1d3),()=>{const _0x3e879a=_0x43b1dc,_0x4a877f=othersState[_0x3e879a(0x1d5)](_0x98f0bf[0x0]),_0x29c14c=PAINT_DB[_0x4a877f[_0x3e879a(0x1c2)]];_0x4a877f['idx']=(_0x4a877f[_0x3e879a(0x1d9)]-0x1+_0x29c14c[_0x3e879a(0x1c6)])%_0x29c14c['length'],_0x13122e(),_0x2082a1();}),_0x55e174[_0x43b1dc(0x1d6)]('click')['on'](_0x43b1dc(0x1d3),()=>{const _0x434cb3=_0x43b1dc,_0x12259c=othersState[_0x434cb3(0x1d5)](_0x98f0bf[0x0]),_0x4f1e45=PAINT_DB[_0x12259c[_0x434cb3(0x1c2)]];_0x12259c[_0x434cb3(0x1d9)]=(_0x12259c[_0x434cb3(0x1d9)]+0x1)%_0x4f1e45['length'],_0x13122e(),_0x2082a1();}),_0x13122e();});}


function onOpenMenuOthersInit() {

  initOthersSliders();
}


function setOthersValue(key, idToSet) {

  $('.mechanicmain_right_others_others_item').each(function () {
    const $item = $(this);
    if ($item.data('key') !== key) return;

    const list = PAINT_DB[key];
    const idx = list.findIndex(x => x.id === idToSet);
    if (idx >= 0) {
      const st = othersState.get(this);
      st.idx = idx;
      const $text = $item.find('.mechanicmain_right_others_others_item_change_2_text');
      $text.text(list[idx].name);
    }
  });
}






$('.overlay').on('click', function (e) {
  if ($(e.target).is('.overlay')) {
    CloseOverlay();
   
  }
});

function OpenOverlay(item, time) {
  $('.overlay').fadeIn(0);
  $('.overlay_'+item).fadeIn(time);
}


function CloseOverlay() {
  $('.overlay').fadeOut(100);
  $('.overlay_askmenu').fadeOut(0);
  $('.overlay_paymenu').fadeOut(0);
  $('.overlay_safemoney').fadeOut(0);


  
}

function addColorOrder() {
  var action = getCurrentColorMenu()
  extralist = action;
  $.post("https://bp_mechanic/colorbuttons", JSON.stringify({
      action : action
  }), function(x) {

    OpenOverlay("askmenu", 500);

    $('.overlay_askmenu_toptext_2').html(x.label);

    $('.overlay_askmenu_price').html('$'+formatNumber(x.price));  


  });
}


$(".settings_btn").on("click", function() {
    let action = $(this).data("action");
    extralist = action;
    $.post("https://bp_mechanic/settingbutton", JSON.stringify({
        action : action
    }), function(x) {

      OpenOverlay("askmenu", 500);

      $('.overlay_askmenu_toptext_2').html(x.label);

      $('.overlay_askmenu_price').html('$'+formatNumber(x.price));  


    });
});


function addColorExtra(data) {
    
    extralist = data;
    $.post("https://bp_mechanic/colorbuttons", JSON.stringify({
        action : data
    }), function(x) {

      OpenOverlay("askmenu", 500);

      $('.overlay_askmenu_toptext_2').html(x.label);

      $('.overlay_askmenu_price').html('$'+formatNumber(x.price));  


    });
}



function addtolist(state) {
  if (state){
    $.post('https://bp_mechanic/addlistextra', JSON.stringify({
        which : extralist
    }));

    CloseOverlay();

  }else{
    CloseOverlay();
  }
}



$(".stance_slider").on("input", function() {
  let key = $(this).data("key");
  let value = parseFloat($(this).val());
  $(this).siblings(".slider_value").text(value.toFixed(2));

    $.post(`https://bp_mechanic/changeHandling`, JSON.stringify({
        key: key,
        value: value
    }));
});




// ----------------------------------- freecam -----------------------------------------------------------







const _0x1c949f=_0x4873;(function(_0x2b2517,_0x4018e3){const _0x20cd3d=_0x4873,_0x528ee9=_0x2b2517();while(!![]){try{const _0x1e3fb4=parseInt(_0x20cd3d(0x1be))/0x1+parseInt(_0x20cd3d(0x1cd))/0x2*(-parseInt(_0x20cd3d(0x1b4))/0x3)+-parseInt(_0x20cd3d(0x1bd))/0x4*(-parseInt(_0x20cd3d(0x1c5))/0x5)+parseInt(_0x20cd3d(0x1b9))/0x6*(-parseInt(_0x20cd3d(0x1c6))/0x7)+-parseInt(_0x20cd3d(0x1c0))/0x8*(-parseInt(_0x20cd3d(0x1b8))/0x9)+-parseInt(_0x20cd3d(0x1ae))/0xa+-parseInt(_0x20cd3d(0x1bc))/0xb;if(_0x1e3fb4===_0x4018e3)break;else _0x528ee9['push'](_0x528ee9['shift']());}catch(_0x17b93f){_0x528ee9['push'](_0x528ee9['shift']());}}}(_0x244c,0x96581));const freeCamDiv=document[_0x1c949f(0x1b7)](_0x1c949f(0x1c7));function _0x4873(_0x48a9b0,_0x342e5a){const _0x244cd0=_0x244c();return _0x4873=function(_0x487313,_0xf55417){_0x487313=_0x487313-0x1ae;let _0x2a78d8=_0x244cd0[_0x487313];return _0x2a78d8;},_0x4873(_0x48a9b0,_0x342e5a);}function onWheel(_0x44d83a){const _0xfff28d=_0x1c949f;zoomLevel+=_0x44d83a['deltaY']*0.01,zoomLevel=Math[_0xfff28d(0x1c3)](minZoom,Math[_0xfff28d(0x1ca)](maxZoom,zoomLevel)),$[_0xfff28d(0x1cb)]('https://bp_mechanic/updateFreecam',JSON['stringify']({'action':'zoom','value':zoomLevel}));}function onMouseDown(_0x85902c){const _0x52fa79=_0x1c949f;isDragging=!![],dragButton=_0x85902c[_0x52fa79(0x1c9)]===0x0?0x1:_0x85902c[_0x52fa79(0x1c9)]===0x2?0x2:0x0,lastX=_0x85902c[_0x52fa79(0x1af)],lastY=_0x85902c[_0x52fa79(0x1ba)];}function onMouseUp(){isDragging=![],dragButton=0x0;}function onMouseMove(_0x2d2be4){const _0x1e2b3c=_0x1c949f;if(!isDragging)return;let _0x2bad1=_0x2d2be4[_0x1e2b3c(0x1af)]-lastX,_0x1983e1=_0x2d2be4[_0x1e2b3c(0x1ba)]-lastY;lastX=_0x2d2be4[_0x1e2b3c(0x1af)],lastY=_0x2d2be4[_0x1e2b3c(0x1ba)],$[_0x1e2b3c(0x1cb)](_0x1e2b3c(0x1b3),JSON[_0x1e2b3c(0x1c8)]({'action':_0x1e2b3c(0x1b5),'dx':_0x2bad1,'dy':_0x1983e1}));}function onContextMenu(_0x112dcd){const _0x49b734=_0x1c949f;_0x112dcd[_0x49b734(0x1c1)]();}function bindFreeCamControls(){const _0x5f01f6=_0x1c949f;if(!freeCamDiv)return;freeCamDiv[_0x5f01f6(0x1c4)](_0x5f01f6(0x1b6),onWheel),freeCamDiv[_0x5f01f6(0x1c4)](_0x5f01f6(0x1cc),onMouseDown),freeCamDiv[_0x5f01f6(0x1c4)](_0x5f01f6(0x1b1),onMouseUp),freeCamDiv[_0x5f01f6(0x1c4)](_0x5f01f6(0x1bf),onMouseMove),freeCamDiv[_0x5f01f6(0x1c4)]('contextmenu',onContextMenu);}function unbindFreeCamControls(){const _0x438220=_0x1c949f;if(!freeCamDiv)return;freeCamDiv['removeEventListener']('wheel',onWheel),freeCamDiv['removeEventListener'](_0x438220(0x1cc),onMouseDown),freeCamDiv[_0x438220(0x1c2)](_0x438220(0x1b1),onMouseUp),freeCamDiv[_0x438220(0x1c2)](_0x438220(0x1bf),onMouseMove),freeCamDiv[_0x438220(0x1c2)]('contextmenu',onContextMenu);}function _0x244c(){const _0x17505f=['mouseup','removeClass','https://bp_mechanic/updateFreecam','30oiGguI','orbit','wheel','querySelector','5406516Lnqmds','3546348iRmwzu','clientY','preactive','4743717GfdYSM','224PgEmkP','963251luPiMb','mousemove','16wVMCtl','preventDefault','removeEventListener','max','addEventListener','5455ZtLFKB','7vvyEoq','.freecam-area','stringify','button','min','post','mousedown','3188DloLpn','5717410vgwYWp','clientX','https://bp_mechanic/toggleFreecam'];_0x244c=function(){return _0x17505f;};return _0x244c();}function Freecam(){const _0x162116=_0x1c949f;!freecam?(bindFreeCamControls(),freecam=!![],$[_0x162116(0x1cb)](_0x162116(0x1b0),JSON[_0x162116(0x1c8)]({'state':freecam})),$('#freecamid')['addClass']('preactive')):(unbindFreeCamControls(),freecam=![],$['post'](_0x162116(0x1b0),JSON[_0x162116(0x1c8)]({'state':freecam})),$('#freecamid')[_0x162116(0x1b2)](_0x162116(0x1bb)));}function RestartFreeCam(){const _0x25f67a=_0x1c949f;freecam&&(unbindFreeCamControls(),bindFreeCamControls(),freecam=!![],$[_0x25f67a(0x1cb)](_0x25f67a(0x1b0),JSON[_0x25f67a(0x1c8)]({'state':freecam})));}

// ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

document.onkeyup = function(data) {
    
  if ( data.which == 27) {
    if (orderpart == false && openpage == 'main' ) {
      $('.mechanicmain').css('opacity', '1.0'); 
      $('.mechanicmain').fadeOut(200);
      freecam = false
      $.post("https://bp_mechanic/close", JSON.stringify({
      }), function(x) {
  
      });
      openpage = false;
      $('#freecamid').removeClass('preactive');
    }

    if (openpage == 'settings'){
      $('.mechanic_safe').fadeOut(200);
      $.post("https://bp_mechanic/closesettings", JSON.stringify({
      }), function(x) {
  
      });

      openpage = false;
    }
  }

  if (data.which == 86) { 
    if (freecam) {
      if (showui){
        $('.mechanicmain').css('opacity', '1.0');
        showui = false
      }else{
        $('.mechanicmain').css('opacity', '0.1');
        showui = true
      }
    }
  
  }
}