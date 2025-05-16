function RenderControlApp() {
    $.post(`https://${GetParentResourceName()}/GetControlAppData`, JSON.stringify(), function(data) {
        updateDeviceUI("ventilation", data["ventilation"]);
        updateDeviceUI("heater", data["heater"]);
    });
}

function formatUsageTime(seconds) {
    return Math.round(seconds / 60);
}

var isProgrammaticChange = false;
function updateDeviceUI(deviceType, deviceData) {
    const capitalizedName = capitalizeFirstLetter(deviceData.item || translate("no_device"));
    switchCooldowns[deviceType].isItem = deviceData.item ? true : false;

    const isEnabled = deviceData.status === "On";

    var modeData = { RPM: 0, Power: 0, Temperature: apps["control"]["heater"].mode["Off"].Temperature };
    if (deviceData.item && isEnabled) {
        modeData = apps["control"][deviceType].mode[deviceData.mode];
    } 

    $(`#control-app-${deviceType}-type`).html(translate("laptop_control_type", capitalizedName));
    $(`#control-app-${deviceType}-status`).html(translate("laptop_control_status", deviceData.status || "Off"));
    $(`.toggleSwitch[data-name="${deviceType}"]`).prop('checked', isEnabled);
    $(`#control-app-slider-${deviceType}`).text(deviceData.status == "On" ? "On" : "Off");


    $(`#control-app-${deviceType}-usage`).html(translate("laptop_control_usage", deviceData.usageTime ? formatUsageTime(deviceData.usageTime) : "0min"));

    ChangeControlAppRadio(deviceType, deviceData.mode)
    inputCooldowns[deviceType].actualMode = deviceData.mode;
    switchCooldowns[deviceType].actualStatus = deviceData.status;

    if (deviceType === "ventilation") {
        $(`#control-app-${deviceType}-rpm`).html(translate("laptop_control_rpm", modeData.RPM));
    } else if (deviceType === "heater") {
        var temperatureSuffix = temperatureUnit === "Celsius" ? "°C" : "°F";
        $(`#control-app-${deviceType}-temp`).html(translate("laptop_control_temp", modeData.Temperature[temperatureUnit], temperatureSuffix));
    }

    $(`#control-app-${deviceType}-power`).html(translate("laptop_control_power", modeData.Power));
}

var switchCooldowns = {
    "ventilation": { last: 0, period: 5, actualStatus: "Off", isItem: false},
    "heater": { last: 0, period: 5, actualStatus: "Off", isItem: false},
}
$('.toggleSwitch').change(function() {
    var deviceType = $(this).data("name");

    if (!switchCooldowns[deviceType].isItem) {
        $(this).prop('checked', false);
        showAlert(translate("laptop_control_notify_1"), 2500, "error");
        return;
    }

    if (switchCooldowns[deviceType].actualStatus === "Broken") {
        $(this).prop('checked', false);
        showAlert(translate("laptop_control_notify_2"), 2500, "error");
        return;
    }

    if (switchCooldowns[deviceType].actualStatus === "No Power") {
        $(this).prop('checked', false);
        showAlert(translate("laptop_control_notify_3"), 2500, "error");
        return;
    }

    var currentTime = new Date().getTime();
    var lastChangeTime = switchCooldowns[deviceType].last;

    if (currentTime - lastChangeTime < switchCooldowns[deviceType].period * 1000) {
        $(this).prop('checked', switchCooldowns[deviceType].actualStatus === "Off" ? false : true);
        showAlert(translate("laptop_control_notify_4"), 2500, "error");
        return;
    }

    audioElement.play();

    switchCooldowns[deviceType].last = currentTime;

    var status = "Off";
    if($(this).is(':checked')) {
        status = "On";
    }

    $(`#control-app-slider-${deviceType}`).text(status);

    $.post(`https://${GetParentResourceName()}/ControlAppSetStatus`, JSON.stringify({ deviceType: deviceType, status: status }));
});

function capitalizeFirstLetter(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
}

function formatUsageTime(usageTime) {
    let formattedTime;
    
    // Convert usageTime from seconds to minutes and round to the nearest integer
    usageTime = Math.round(usageTime / 60);

    if (usageTime >= 60) {
        const hours = Math.floor(usageTime / 60);
        const minutes = usageTime % 60;
        formattedTime = `${hours}h ${minutes > 0 ? minutes + "min" : ""}`;
    } else {
        formattedTime = `${usageTime}min`;
    }

    return formattedTime;
}

function ChangeControlAppRadio(name, value) {
    isProgrammaticChange = true;
    $(`input[name="${name}"][value="${value}"]`).prop('checked', true);
    setTimeout(() => isProgrammaticChange = false, 0);
}

var inputCooldowns = {
    "ventilation": { last: 0, period: 5, actualMode: "Economy" },
    "heater": { last: 0, period: 5, actualMode: "Economy" },
};
$('input[name="ventilation"], input[name="heater"]').on('change', function() {
    if (isProgrammaticChange) {
        return;
    }

    var currentTime = new Date().getTime();
    var deviceType = $(this).attr('name');
    var lastChangeTime = inputCooldowns[deviceType].last;

    if (currentTime - lastChangeTime < inputCooldowns[deviceType].period * 1000) {
        ChangeControlAppRadio(deviceType, inputCooldowns[deviceType].actualMode)

        showAlert(translate("laptop_control_notify_4"), 2500, "error");
        return;
    }

    audioElement.play();

    var selectedValue = $(this).val();

    inputCooldowns[deviceType].last = currentTime;
    inputCooldowns[deviceType].actualMode = selectedValue;

    $.post(`https://${GetParentResourceName()}/ControlAppSetMode`, JSON.stringify({ deviceType: deviceType, mode: selectedValue }));
});

