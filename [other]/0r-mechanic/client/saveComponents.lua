local v = exports.core_function

local Whitelist = {
    'Zhao Ming',
    'Christian Dean',
    'Derek Johnson',
    'Nevada Houston',
    'Damien Chou',
    'Tran Van Hao'
}

function CheckWhitelist(playerName)
    local results = false
    for i, v in pairs(Whitelist) do
        if v == playerName then
            results = true
        end
    end
    return results
end

RegisterCommand('savecpn', function(source)

    if not CheckWhitelist(LocalPlayer.state.playerName) then return v:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Bạn không có quyền thực hiện lệnh này.', '') end

    SaveComponents()
end)

function SaveComponents()
    local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
    local vPlate = GetVehicleNumberPlateText(vehicleId)

    local pearlescentColor, wheelColor = GetVehicleExtraColours(vehicleId)

    -- local livery = GetVehicleMod(vehicleId, 48)
    -- if livery == -1 then
    --     livery = GetVehicleLivery(vehicleId)
    -- end
    
    local data = {
        livery      = GetVehicleLivery(vehicleId),

        exhaust     = GetVehicleMod(vehicleId, 4),
        frame       = GetVehicleMod(vehicleId, 5),
        bumper_f    = GetVehicleMod(vehicleId, 1),
        bumper_r    = GetVehicleMod(vehicleId, 2),
        xeon_light  = IsToggleModOn(vehicleId, 22),
        xeon_light_id = GetVehicleXenonLightsColor(vehicleId),
        hood        = GetVehicleMod(vehicleId, 7),
        horn        = GetVehicleMod(vehicleId, 14),
        plate       = GetVehicleNumberPlateTextIndex(vehicleId),
        roof        = GetVehicleMod(vehicleId, 10),
        skirts      = GetVehicleMod(vehicleId, 3),
        spoiler     = GetVehicleMod(vehicleId, 0),

        grille      = GetVehicleMod(vehicleId, 6), -- New
        fenders     = GetVehicleMod(vehicleId, 8), -- New

        plateholders    = GetVehicleMod(vehicleId, 25), -- New
        vanityplate     = GetVehicleMod(vehicleId, 26), -- New
        trimdesign      = GetVehicleMod(vehicleId, 27), -- New
        ornaments       = GetVehicleMod(vehicleId, 28), -- New
        dashboard       = GetVehicleMod(vehicleId, 29), -- New
        dialdesign      = GetVehicleMod(vehicleId, 30), -- New
        doorspeaker     = GetVehicleMod(vehicleId, 31), -- New
        seats           = GetVehicleMod(vehicleId, 32), -- New
        steeringwheel   = GetVehicleMod(vehicleId, 33), -- New
        shifterleavers  = GetVehicleMod(vehicleId, 34), -- New
        plaques         = GetVehicleMod(vehicleId, 35), -- New
        speakers        = GetVehicleMod(vehicleId, 36), -- New

        engineblock  = GetVehicleMod(vehicleId, 39), -- New
        airfilter    = GetVehicleMod(vehicleId, 40), -- New
        struts       = GetVehicleMod(vehicleId, 41), -- New
        archcover    = GetVehicleMod(vehicleId, 42), -- New
        aerials      = GetVehicleMod(vehicleId, 43), -- New
        trim         = GetVehicleMod(vehicleId, 44), -- New
        tank         = GetVehicleMod(vehicleId, 45), -- New
        windowsframe = GetVehicleMod(vehicleId, 46), -- New
        modLivery         = GetVehicleMod(vehicle, 48),
        
        chameleon    = table.pack(GetVehicleColours(vehicleId)), -- New

        neon_light = {
            color   = table.pack(GetVehicleNeonLightsColour(vehicleId)),
            left    = IsVehicleNeonLightEnabled(vehicleId, 0),
            right   = IsVehicleNeonLightEnabled(vehicleId, 1),
            front   = IsVehicleNeonLightEnabled(vehicleId, 2),
            back    = IsVehicleNeonLightEnabled(vehicleId, 3),
        },
        tire_smoke = {
            status = IsToggleModOn(vehicleId, 20),
            color  = table.pack(GetVehicleTyreSmokeColor(vehicleId))
        },
        window_tint     = GetVehicleWindowTint(vehicleId),
        brakes          = GetVehicleMod(vehicleId, 12),
        engine          = GetVehicleMod(vehicleId, 11),
        suspension      = GetVehicleMod(vehicleId, 15),
        transmission    = GetVehicleMod(vehicleId, 13),
        turbo           = IsToggleModOn(vehicleId, 18),
        wheels          = {
            type    = GetVehicleWheelType(vehicleId),
            value   = GetVehicleMod(vehicleId, 23),
            color   = tonumber(wheelColor),
            pearlescent = tonumber(pearlescentColor),
        },
    }

    local response = lib.callback.await('Tunershop:callback:SaveComponentFromPlate', source, vPlate, data)

    if response then
        v:Notify(GetPlayerServerId(PlayerId()), 6000, response.type, response.title, response.content)
    end 
end

-- RegisterCommand('tint', function(source, args)
--     local option = tonumber(args[1])
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--     SetVehicleLivery(vehicleId, option)
-- end)

-- RegisterCommand('mywheel', function(source)
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--     print(GetVehicleMod(vehicleId, 48))
--     print(GetVehicleLivery(vehicleId))
-- end)