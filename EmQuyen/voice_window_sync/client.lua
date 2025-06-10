local windowStates = {}
local hudText = ""
local debugText = ""
local hudTimer = 0
local debugTimer = 0
local currentIsolation = nil
local lastVehNet = nil
local outsideProximity = 6.0
local lastVehicleCheck = 0

RegisterNetEvent("vehicleVoiceSync:updateWindows")
AddEventHandler("vehicleVoiceSync:updateWindows", function(vehNet, state)
    windowStates[vehNet] = state
end)

RegisterNetEvent("vehicleVoiceSync:setOutsideProximity")
AddEventHandler("vehicleVoiceSync:setOutsideProximity", function(newProximity)
    outsideProximity = newProximity
end)

local function DrawTextHUD(text, x, y)
    SetTextFont(0)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

Citizen.CreateThread(function()
    while true do
        Wait(0)
        if hudText ~= "" and hudTimer > GetGameTimer() then
            DrawTextHUD(hudText, 0.85, 0.88)
        end
        if debugText ~= "" and debugTimer > GetGameTimer() then
            DrawTextHUD(debugText, 0.01, 0.88)
        end
    end
end)

--Kiểm tra người chơi đang đứng gần xe có người khác ngồi trong và kính đóng ko 
Citizen.CreateThread(function()
    while true do
        Wait(2000)

        local myPed = PlayerPedId()
        if not IsPedInAnyVehicle(myPed, false) then
            local myCoords = GetEntityCoords(myPed)
            local someoneClose = false

            for _, playerId in ipairs(GetActivePlayers()) do
                if playerId ~= PlayerId() then
                    local ped = GetPlayerPed(playerId)
                    if DoesEntityExist(ped) and #(GetEntityCoords(ped) - myCoords) < 20.0 then
                        someoneClose = true
                        break
                    end
                end
            end

            if not someoneClose then
                MumbleSetTalkerProximity(6.0)
                goto continue
            end

            local foundClosedVehicle = false
            for _, playerId in ipairs(GetActivePlayers()) do
                if playerId ~= PlayerId() then
                    local ped = GetPlayerPed(playerId)
                    if IsPedInAnyVehicle(ped, false) then
                        local veh = GetVehiclePedIsIn(ped, false)
                        if DoesEntityExist(veh) then
                            local vehCoords = GetEntityCoords(veh)
                            local dist = #(vehCoords - myCoords)
                            if dist < 2.5 then
                                local vehNet = VehToNet(veh)
                                local winState = windowStates[vehNet]
                                if winState then
                                    local allClosed = true
                                    for i = 0, 3 do
                                        if winState[i] or not IsVehicleWindowIntact(veh, i) then
                                            allClosed = false
                                            break
                                        end
                                    end
                                    if allClosed then
                                        foundClosedVehicle = true
                                        break
                                    end
                                end
                            end
                        end
                    end
                end
            end

            if foundClosedVehicle then
                MumbleSetTalkerProximity(0.6)
            else
                MumbleSetTalkerProximity(6.0)
            end
        end
        ::continue::
    end
end)

-- Kiểm tra trạng thái cách âm trong xe 
Citizen.CreateThread(function()
    while true do
        Wait(500)

        local ped = PlayerPedId()
        if IsPedInAnyVehicle(ped, false) then
            local veh = GetVehiclePedIsIn(ped, false)
            if not DoesEntityExist(veh) then
                -- Xe xoá hoặc crash, reset
                currentIsolation = nil
                lastVehNet = nil
                MumbleSetTalkerProximity(6.0)
                hudText = ""
                debugText = ""
                goto continue
            end

            local vehNet = VehToNet(veh)
            if vehNet ~= lastVehNet or GetGameTimer() - lastVehicleCheck > 10000 then
                lastVehNet = vehNet
                TriggerServerEvent("vehicleVoiceSync:requestState", vehNet)
                lastVehicleCheck = GetGameTimer()
            end

            local winState = windowStates[vehNet]
            if winState then
                local allClosed = true
                for i = 0, 3 do
                    if winState[i] or not IsVehicleWindowIntact(veh, i) then
                        allClosed = false
                        break
                    end
                end

                if allClosed and currentIsolation ~= true then
                    MumbleSetTalkerProximity(0.7)
                    hudText = "~g~Voice: Cách âm"
                    debugText = "[VOICE DEBUG] ✔ Proximity = 0.7"
                    hudTimer = GetGameTimer() + 3000
                    debugTimer = GetGameTimer() + 3000
                    currentIsolation = true
                elseif not allClosed and currentIsolation ~= false then
                    MumbleSetTalkerProximity(6.0)
                    hudText = "~y~Voice: Không cách âm (6m)"
                    debugText = "[VOICE DEBUG] Proximity = 6.0"
                    hudTimer = GetGameTimer() + 3000
                    debugTimer = GetGameTimer() + 3000
                    currentIsolation = false
                end
            end
        else
            if currentIsolation ~= nil then
                MumbleSetTalkerProximity(outsideProximity)
                hudText = ""
                debugText = ""
                hudTimer = 0
                debugTimer = 0
                currentIsolation = nil
                lastVehNet = nil
            end
        end
        ::continue::
    end
end)