local vlib = exports.core_function

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('vSettings:client:UpdateStateBag', function(data)
    print(data.hud)
    LocalPlayer.state:set('ToggleOOC', tonumber(data.ooc), true)
    LocalPlayer.state:set('TogglePM', tonumber(data.pm), true)
    LocalPlayer.state:set('ToggleFOOC', tonumber(data.fooc), true)
    LocalPlayer.state:set('ToggleHUD', tonumber(data.hud), true)
    LocalPlayer.state:set('ToggleDiscord', tonumber(data.discord), true)
    LocalPlayer.state:set('ToggleKeybind', tonumber(data.keybind), true)
    LocalPlayer.state:set('ToggleDrugSell', tonumber(data.drugsell), true)
end)
