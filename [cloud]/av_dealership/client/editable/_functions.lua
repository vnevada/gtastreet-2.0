local blips = {}

function giveKeys(vehicle)
    -- Wait until vehicle exists
    local tries = 0
    while not DoesEntityExist(vehicle) and tries < 5 do
        Wait(200)
        tries = tries + 1
    end
    if not DoesEntityExist(vehicle) then
        dbug("giveKeys() failed: vehicle does not exist after 5 tries")
        return
    end

    -- Wait until plate is valid (max 5 tries)
    local plates = nil
    tries = 0
    while (not plates or plates == "") and tries < 5 do
        plates = GetVehicleNumberPlateText(vehicle)
        Wait(200)
        tries = tries + 1
    end

    if not plates or plates == "" then
        plates = "UNKNOWN"
        dbug("giveKeys() warning: could not fetch plate, using fallback:", plates)
    else
        dbug("giveKeys(), plates:", plates)
    end

    -- -- Take control first
    -- local timeout = 0
    -- while not NetworkHasControlOfEntity(vehicle) and timeout < 50 do
    --     NetworkRequestControlOfEntity(vehicle)
    --     Wait(100)
    --     timeout = timeout + 1
    -- end

    -- Unlock doors & start engine
    SetVehicleDoorsLocked(vehicle, 0)
    SetVehicleDoorsLockedForAllPlayers(vehicle, false)
    SetVehicleEngineOn(vehicle, true, true, true)


    -- Give keys depending on resource
    if GetResourceState('qb-vehiclekeys') == "started" then
        TriggerServerEvent('qb-vehiclekeys:server:AcquireVehicleKeys', plates)
    elseif GetResourceState('vehicleControl') == "started" then
        TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), plates)
    end
end



function removeKeys(vehicle)
    local plates = GetVehicleNumberPlateText(vehicle)
    dbug("removeKeys(), plates:", plates)
    -- triggered when a truck/test vehicle gets deleted
    if GetResourceState('qb-vehiclekeys') == "started" then
        TriggerEvent('qb-vehiclekeys:client:RemoveKeys', plates)
        return
    end
end

function setFuel(vehicle)
    local plates = GetVehicleNumberPlateText(vehicle)
    dbug("setFuel(), plates:", plates)
    -- Your fuel export/event here:

end

function SetVehicleProperties(vehicle, mods)
    if GetResourceState('av_tuning') ~= "missing" then
        return exports['av_tuning']:SetVehicleProperties(vehicle, mods)
    end
    if Config.Framework == "qb" then
        return Core.Functions.SetVehicleProperties(vehicle, mods)
    end
    if Config.Framework == "esx" then
        return Core.Game.SetVehicleProperties(vehicle, mods)
    end
    return lib.setVehicleProperties(vehicle, mods)
end

function GetVehicleProperties(vehicle)
    if GetResourceState('av_tuning') ~= "missing" then
        return exports['av_tuning']:GetVehicleProperties(vehicle)
    end
    if Config.Framework == "qb" then
        return Core.Functions.GetVehicleProperties(vehicle)
    end
    if Config.Framework == "esx" then
        return Core.Game.GetVehicleProperties(vehicle)
    end
    return lib.GetVehicleProperties(vehicle)
end

function addBlip(type, label, coords, sprite, color)
    dbug('addBlip(type, label, coords, sprite, color)', type, label, coords and json.encode(coords) or "N/A", sprite, color)
    if not type or not coords then return end
    removeBlip(type)
    local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
    SetBlipSprite(blip, sprite or 57)
    SetBlipScale(blip, 0.7)
    SetBlipDisplay(blip, 4)
    SetBlipColour(blip, color or 30)
    SetBlipAsShortRange(blip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentSubstringPlayerName(label or "Objective")
    EndTextCommandSetBlipName(blip)
    blips[type] = blip
    dbug('Blip created.')
end

function removeBlip(type)
    if blips[type] and DoesBlipExist(blips[type]) then
        RemoveBlip(blips[type])
        blips[type] = nil
    end
end