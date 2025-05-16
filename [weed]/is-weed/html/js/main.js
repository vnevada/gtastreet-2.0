audioElement = $('#clickSound')[0];
audioElement.volume = 0.1;

function togglePasswords() {
    var $inputs = $('.passwordInput');
    var newType = $inputs.attr('type') === 'password' ? 'text' : 'password';
    $inputs.attr('type', newType);

    var $iconToggle = $('#iconToggle');
    var newIconSrc = newType === 'text' ? 'img/eye-hidden.png' : 'img/eye.png';
    $iconToggle.attr('src', newIconSrc);
}

function checkPasswords() {
    var password1 = $('#passwordInputDataFirst').val();
    var password2 = $('#passwordInputDataSecond').val();

    if (!password1 || !password2) {     
        showAlert(translate("laptop_notify_password_1"), 1500, "error");
        return false;
    }

    if (password1 !== password2) {
        showAlert(translate("laptop_notify_password_2"), 1500, "error");
        return false;
    }

    if (password1.length < 3) {
        showAlert(translate("laptop_notify_password_3"), 1500, "error");
        return false;
    }

    showAlert(translate("laptop_notify_password_4"), 1500, "success");

    $.post(`https://${GetParentResourceName()}/setPassword`, JSON.stringify({ labName: labName, password: password1 }));

    $("#laptop-login-container").fadeOut();
    $("#laptop-content").fadeIn();
}

function checkLoginPassword() {
    var password = $('#passwordInputDataFirst').val();

    if (password.length < 1) {
        showAlert(translate("laptop_notify_password_5"), 1500, "error");
        return false;
    }

    $.post(`https://${GetParentResourceName()}/checkLoginPassword`, JSON.stringify({ labName: labName, password: password }), function(isCorrect) {
        if (isCorrect) {
            $("#laptop-login-container").fadeOut();
            $("#laptop-content").fadeIn();
        } else {
            showAlert(translate("laptop_notify_password_6"), 1500, "error");
        }
    });
}

var alertQueue = [];
var isAlertShowing = false;

function showAlert(message, duration = 1500, style) {
    if (!message) return;

    alertQueue.push({ message, duration, style });

    if (!isAlertShowing) {
        displayNextAlert();
    }
}

function displayNextAlert() {
    if (alertQueue.length === 0) {
        isAlertShowing = false;
        return;
    }

    isAlertShowing = true;
    var alert = alertQueue.shift();

    var color = "#434343";
    if (alert.style === "success") {
        color = "#4fc987";
    } else if (alert.style === "error") {
        color = "#d13636";
    }

    $('#laptop-alert').css("background-color", color)
        .text(alert.message)
        .show('slide', { direction: 'up' }, 500, function() {
            setTimeout(function() {
                $('#laptop-alert').hide('slide', { direction: 'up' }, 500, displayNextAlert);
            }, alert.duration);
        }
    );
}

function createPasswordContainer(type) {
    var loginContainer = $("#laptop-login-container")
    loginContainer.empty();
    loginContainer.css("display", "flex")

    var loginAvatar = $('<div>', { id: 'laptop-login-avatar-container' });
    var loginAvatarImg = $('<img>', {src: "img/person.png"});
    loginAvatar.append(loginAvatarImg);
    loginContainer.append(loginAvatar);

    var container = $('<div>', { class: 'password-container' });
    var input = $('<input>', {
        type: 'password',
        class: 'passwordInput',
        placeholder: 'Password',
        id: 'passwordInputDataFirst'
    });

    var imgSrc = type === 'createPassword' ? 'img/eye.png' : 'img/next.png';
    var imgOnClick = type === 'createPassword' ? 'togglePasswords()' : 'checkLoginPassword()';

    var icon = $('<img>', {
        src: imgSrc,
        class: 'password-icon',
        onclick: imgOnClick
    });

    container.append(input, icon);
    loginContainer.append(container);

    if (type === 'createPassword') {
        var containerSecond = container.clone();
        containerSecond.find('input').attr({
            placeholder: translate("laptop_input_password"),
            id: 'passwordInputDataSecond'
        }).end()
        .find('img').attr({
            src: 'img/next.png',
            onclick: 'checkPasswords()'
        });

        loginContainer.append(containerSecond);
    }
}

function updateDateTime() {
    var now = new Date();
    var hours = String(now.getHours()).padStart(2, '0');
    var minutes = String(now.getMinutes()).padStart(2, '0');
    var timeString = hours + ':' + minutes;

    var day = String(now.getDate()).padStart(2, '0');
    var month = String(now.getMonth() + 1).padStart(2, '0');
    var year = now.getFullYear();
    var dateString = month + '.' + day + '.' + year;

    $('#laptop-navigation-time').text(timeString);
    $('#laptop-navigation-date').text(dateString);

    var msUntilNextMinute = 60000 - (now.getSeconds() * 1000 + now.getMilliseconds());
    setTimeout(updateDateTime, msUntilNextMinute);
}

function updatePlantData(plantData) {
    $('#plant-name').text(plantData.name);

    var temperatureSuffix = temperatureUnit === "Celsius" ? "°C" : "°F";
    $('#plant-temp-data').text(`${plantData.averageTemp.toFixed(1)} ${temperatureSuffix}`);

    var growProgress = plantData.growProgress > 100 ? 100 : plantData.growProgress;
    $('#plant-progress-grow-bar-fill').css('width', growProgress + '%');

    var hydrationProgress = plantData.hydrationProgress > 100 ? 100 : plantData.hydrationProgress;
    $('#plant-progress-hydration-bar-fill').css('width', hydrationProgress + '%');
}

function hexToRgbA(hex, alpha) {
    var r = parseInt(hex.slice(1, 3), 16),
        g = parseInt(hex.slice(3, 5), 16),
        b = parseInt(hex.slice(5, 7), 16);

    return 'rgba(' + r + ', ' + g + ', ' + b + ', ' + alpha + ')';
}

function updateObjectInfo(objectData) {
    $('#object-info-name').text(objectData.name);

    $('#object-info-image').attr('src', objectData.imageSrc);

    var filterValue = 'drop-shadow(0px 0px 6px ' + hexToRgbA(objectData.color, 0.6) + ')';
    $('#object-info-image').css('filter', filterValue);

    $('#object-info-data').html(objectData.infoDataHtml);

    $('#object-info-data span').css('color', objectData.color);
}

var intervalId;
function loadingScreen(showUI) {
    if (showUI) {
        $('#loading-container').fadeIn(100);

        var images = ['loading-img1.jpg', 'loading-img2.jpg'];
        var randomImage = images[Math.floor(Math.random() * images.length)];
        $('#loading-bg').css({
            'background-image': 'url("img/' + randomImage + '")',
            'background-repeat': 'no-repeat',
            'background-position': 'center center',
            'background-size': 'cover'
        });
        $('#loading-img').css({
            'background-image': 'url("img/' + randomImage + '")',
            'background-repeat': 'no-repeat',
            'background-position': 'center center',
            'background-size': 'cover'
        });

        if (intervalId) {
            clearInterval(intervalId);
        }
        intervalId = setInterval(changeTip, 5000);

        changeTip();
    } else {
        if (intervalId) {
            clearInterval(intervalId);
            intervalId = null;
        }

        $('#loading-container').fadeOut(100);
    }
}

function changeTip() {
    var tipsArray = Object.values(translations.loading_tips_list);
    var randomTip = tipsArray[Math.floor(Math.random() * tipsArray.length)];
    $('#loading-tips').html(translate("loading_tip", randomTip));
}

var actualModalData;
function showModal(modalData, title, text, showCancel, showContinue) {
    actualModalData = modalData;

    $("#modal-title").text(title);
    $("#modal-text").html(text);

    if(showCancel) {
        $("#modal-button-no").show();
    } else {
        $("#modal-button-no").hide();
    }

    if(showContinue) {
        $("#modal-button-yes").show();
    } else {
        $("#modal-button-yes").hide();
    }

    $("#modal-content").show();

    $("body").append('<div id="overlay" style="display: block; position: fixed; width: 100%; height: 100%; top: 0; left: 0; right: 0; bottom: 0; background-color: rgba(0,0,0,0.5); z-index: 2; cursor: pointer;"></div>');
}

function hideModal() {
    $("#modal-content").hide();

    $("#overlay").remove();
}

var labConfirmation;
$("#modal-button-no").click(function() {
    $.post(`https://${GetParentResourceName()}/modalExit`, JSON.stringify(actualModalData));
    hideModal();
    labConfirmation = null;
});

$("#modal-button-yes").click(function() {
    if (labConfirmation) {
        $(".modal-create-lab-entrance-coords, .modal-create-lab-delivery-coords, .modal-create-lab-ventilation-coords, .modal-create-lab-price").val('');
        $.post(`https://${GetParentResourceName()}/createLab`, JSON.stringify(labConfirmation));
        labConfirmation = null;
    } else {
        $.post(`https://${GetParentResourceName()}/modalYes`, JSON.stringify(actualModalData));
    }
    hideModal();
});

$("#modal-create-lab-button").click(function() {
    var data = {
        entrance: {},
        // delivery: {},
        ventilation: {},
        price: null
    };

    var errorOccurred = false;

    $(".modal-create-lab-entrance-coords, .modal-create-lab-ventilation-coords").each(function() {
        if (errorOccurred) return false;

        var input = $(this);
        var coords = input.data("coords");
        var value = parseFloat(input.val());

        var category = input.attr('class').split(' ')[1].split('-')[3]; // entrance, delivery, or ventilation

        if ((coords === "rp" || coords === "rr" || coords === "ry") && (value === 0 || value === undefined)) {
            value = 0.0;  // If the value is empty and the coords is rp, rr, or ry, set it to 0
        } else {
            value = parseFloat(value);
            if (isNaN(value)) {
                $.post(`https://${GetParentResourceName()}/notification`, JSON.stringify({ message: translate("creator_notify_1", coords, category), type: "error", duration: 3500}));
                errorOccurred = true;
                return false;
            } else if (Number.isInteger(value)) {
                value = value.toFixed(1); // If the value is an integer, convert it to a float with one decimal place
            }
        }

        data[category][coords] = value;
    });

    if (errorOccurred) return;

    var price = parseInt($(".modal-create-lab-price").val(), 10);

    if (isNaN(price) || price <= 0) {
        $.post(`https://${GetParentResourceName()}/notification`, JSON.stringify({ message: translate("creator_notify_2"), type: "error", duration: 3500}));
        return;
    }

    data.price = price;

    labConfirmation = data;

    $("#modal-create-lab").hide();

    var text = translate("lab_creation_confirmation", data.entrance.x, data.entrance.z, data.entrance.y, data.entrance.heading, data.ventilation.x, data.ventilation.z, data.ventilation.y, data.ventilation.rp, data.ventilation.rr, data.ventilation.ry, data.price);
        
    showModal({ name: "labCreate" }, translate("confirmation"), text, true, true);
});

$("#modal-create-lab-exit").click(function() {
    $.post(`https://${GetParentResourceName()}/modalExit`, JSON.stringify(actualModalData));
    $("#modal-create-lab").hide();
});

$(".modal-create-lab-location").click(function() {
    var type = $(this).data("type");

    $.post(`https://${GetParentResourceName()}/getLocation`, JSON.stringify({ type: type }), function(data) {
        if (data) {
            $(`.modal-create-lab-${type}-coords[data-coords='x']`).val(data.x);
            $(`.modal-create-lab-${type}-coords[data-coords='y']`).val(data.y);
            $(`.modal-create-lab-${type}-coords[data-coords='z']`).val(data.z);
            $(`.modal-create-lab-${type}-coords[data-coords='heading']`).val(data.heading);
        }
    });
});

var activeWindow;
$(".laptop-app").dblclick(function(){
    var dataApp = $(this).data("app");

    if (activeWindow === dataApp) {
        return
    }

    activeWindow = dataApp;

    $(".app-window").removeClass("app-active");
    $("#" + dataApp).addClass("app-active");

    GetAppData(dataApp);

    // NAVIGATION ICON
    var bg = $(this).find('.laptop-app-icon-bg').css("background");
    var imgSrc = $(this).find('img').attr('src');
    
    $("#laptop-navigation-active-window-img").attr("src", imgSrc);
    $("#laptop-navigation-active-window").css({
        "display": "flex",
        "background": bg
    });
});

function GetAppData(dataApp) {
    if (dataApp === "control-app") {
        RenderControlApp();
    } else if (dataApp === "bills-app") {
        RenderBillApp();
    }
}

$(".app-exit").click(function(){
    audioElement.play();

    activeWindow = null;
    
    $(".app-window").removeClass("app-active");

    // NAVIGATION ICON
    $("#laptop-navigation-active-window").css("display", "none");
});

$(document).keydown(function(e) {
    if (e.keyCode === 27) { 
        if ($("#laptop-container").is(":visible")) {
            $("#laptop-container").fadeOut();
            $("#laptop-content").fadeOut();
            $.post(`https://${GetParentResourceName()}/focusOff`);
        }
    }
});

var labName;
var apps = {};
var orderData;
var keysLimit;
var darkwebRep = 0;
var itemsTypeMax = 12;
var temperatureUnit = "Fahrenheit";
var billData = {};

$(document).ready(function() {
    updateDateTime();

    window.addEventListener('message', function(event) {
        var data = event.data;

        (async function() {
            switch (data.action) {
                case 'toggleLaptop':
                    if (data.showNUI) {
                        labName = data.labName;

                        await setTranslation();

                        if (data.login) {
                            createPasswordContainer("login");
                        } else {
                            createPasswordContainer("createPassword");
                        }
                        
                        if (data.rep) {
                            darkwebRep = data.rep
                            setRepDarkWeb();
                        }
                        renderDarkWebBasket();

                        if (data.apps) {
                            if (data.apps["parts-shop"]) {
                                apps["parts-shop"] = data.apps["parts-shop"];
                                renderPartsShop();
                            }
                            
                            if (data.apps["keys"]) {
                                apps["keys"] = data.apps["keys"];
                                renderKeysApp();
                            }

                            if (data.apps["darkweb"]) {
                                apps["darkweb"] = {};
                                for (let key in data.apps["darkweb"]) {
                                    if (key !== "temperature_tolerance") {
                                        if (data.apps["darkweb"].hasOwnProperty(key) && typeof data.apps["darkweb"][key] === 'object' && data.apps["darkweb"][key] !== null && !Array.isArray(data.apps["darkweb"][key])) {
                                            apps["darkweb"][key] = data.apps["darkweb"][key];
                                        }
                                    }
                                }
                                renderDarkWeb();
                            }

                            if (data.apps["control"]) {
                                apps["control"] = data.apps["control"];
                            }
                        }

                        if (!data.order) {
                            orderData = null;
                        } else {
                            orderData = data.order;
                        }
                        renderPartsShop(); 

                        if (data.keysLimit) {
                            keysLimit = data.keysLimit;
                        }

                        if (data.temperatureUnit) {
                            temperatureUnit = data.temperatureUnit;
                        }

                        if (data.bill) {
                            billData = data.bill;
                        }

                        $("#laptop-container").fadeIn();
                        $("#laptop-container").css("display", "flex");
                    } else {
                        activeWindow = null;
        
                        $(".app-window").removeClass("app-active");
                    
                        // NAVIGATION ICON
                        $("#laptop-navigation-active-window").css("display", "none");

                        $("#laptop-content").fadeOut();

                        $("#laptop-container").fadeOut();
                    }
                    break
                case 'refreshAppKeys':
                    await setTranslation()

                    apps["keys"] = data.keys;
                    
                    renderKeysApp();
                    break
                case 'refreshAppParts':
                    await setTranslation()

                    if (!data.order) {
                        orderData = null;
                    } else {
                        orderData = data.order;
                    }

                    renderPartsShop(); 
                    renderDarkWebBasket();
                    break
                case 'ControlAppRefresh':
                    await setTranslation()

                    updateDeviceUI("ventilation", data.controlData["ventilation"]);
                    updateDeviceUI("heater", data.controlData["heater"]);
                    break
                case 'BillAppRefresh':
                    await setTranslation()

                    billData = data.bill;

                    RenderBillApp();
                    break
                case 'showBuildModeText':
                    await setTranslation()

                    if (data.showText) {
                        $("#build-mode-container").fadeIn();
                    } else {
                        $("#build-mode-container").fadeOut();
                    }
                    break
                case 'showPlantStatistics':
                    await setTranslation()

                    if (data.showUI) {
                        if (data.temperatureUnit) {
                            temperatureUnit = data.temperatureUnit;
                        }
                        updatePlantData(data.plantData);
                        $('#plant-statistics-container').css('display', 'flex');
                    } else {
                        $('#plant-statistics-container').css('display', 'none');
                    }
                    break
                case 'showObjectInfo':
                    await setTranslation()

                    if (data.showUI) {
                        updateObjectInfo(data.objectData);
                        $('#objects-info-container').css('display', 'flex');
                    } else {
                        $('#objects-info-container').css('display', 'none');
                    }
                    break
                case 'showLoadingScreen':
                    await setTranslation()

                    loadingScreen(data.showUI, data.loadingData);
                    break
                case 'showModal':
                    await setTranslation()

                    showModal(data.data, data.title, data.text, data.showCancel, data.showContinue);
                    break
                case 'showModalCreateLab':
                    await setTranslation()

                    $("#modal-create-lab").show();
                    break
            }
        })();
    });
});
