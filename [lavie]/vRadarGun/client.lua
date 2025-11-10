local isRadarUiOpen = false
local speedLimit = 0
local isLocked = false

Citizen.CreateThread(function()
    if cfg.metric == nil then
        cfg.metric = false
    end
end)

RegisterCommand('setradar', function(source, args, rawCommand)
    local limit = tonumber(args[1])
    if limit and limit > 0 then
        speedLimit = limit
        isLocked = false
        TriggerEvent('chat:addMessage', { color = {50, 255, 50}, args = {"[vRadarGun]", " Tốc độ đã được set thành " .. limit .. (cfg.metric and " km/h." or " mph.")} })
    else
        TriggerEvent('chat:addMessage', { color = {255, 50, 50}, args = {"[vRadarGun]", " SỬ DỤNG: /setradar [speed in MPH]"} })
    end
end, false)

RegisterCommand('clearradar', function(source, args, rawCommand)
    if isLocked then
        isLocked = false
        TriggerEvent('chat:addMessage', { color = {50, 255, 50}, args = {"[vRadarGun]", " Đã clear speed của radar"} })
        SendNUIMessage({ action = "update", speed = "NAH", range = "NAH" })
    else
        TriggerEvent('chat:addMessage', { color = {255, 200, 50}, args = {"[vRadarGun]", " Radar không trọng trạng thái lock"} })
    end
end, false)

Citizen.CreateThread(function()
    while true do
        local playerPed = PlayerPedId()
        local hasRadarGun = GetSelectedPedWeapon(playerPed) == GetHashKey(cfg.radargun)
        local wait = 500

        if hasRadarGun then
            wait = 5
            if not isRadarUiOpen then
                SendNUIMessage({ action = "open" })
                isRadarUiOpen = true
            end

            DisableControlAction(0, 24, true)
            DisablePlayerFiring(playerPed, true)
            DisableControlAction(0, 142, true)

            if isRadarUiOpen then
                if IsControlPressed(2, 25) then
                    if not isLocked then
                        local startCoords = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 1.0, 1.0)
                        local endCoords = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 200.0, 0.0)
                        local shapeTestHandle = StartShapeTestCapsule(startCoords, endCoords, 3.0, 10, playerPed, 7)
                        local _, _, _, _, entityHit = GetShapeTestResult(shapeTestHandle)

                        if entityHit and entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                            local speedMps = GetEntitySpeed(entityHit)
                            local speed = cfg.metric and math.ceil(speedMps * 3.6) or math.ceil(speedMps * 2.23694)
                            local range = GetDistanceBetweenCoords(GetEntityCoords(playerPed), GetEntityCoords(entityHit), true)

                            if speedLimit > 0 and speed > speedLimit then
                                isLocked = true
                                SendNUIMessage({ action = "alarm", speed = speed, range = range })
                            else
                                SendNUIMessage({ action = "update", speed = speed, range = range })
                            end
                        else
                            SendNUIMessage({ action = "update", speed = "NAH", range = "NAH" })
                        end
                    end
                else
                    if not isLocked then
                        SendNUIMessage({ action = "update", speed = "NAH", range = "NAH" })
                    end
                end
            end
        else
            if isRadarUiOpen then
                SendNUIMessage({ action = "close" })
                isRadarUiOpen = false
            end
        end
        Citizen.Wait(wait)
    end
end)