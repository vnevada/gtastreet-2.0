local blips = {}

function giveKeys(vehicle)
    local plates = GetVehicleNumberPlateText(vehicle)
    dbug("giveKeys(), plates:", plates)
    
    Wait(100)

    SetVehicleEngineOn(vehicle --[[ Vehicle ]], 	true --[[ boolean ]], 	true --[[ boolean ]], 	true --[[ boolean ]])
    SetVehicleDoorsLocked(vehicle --[[ Vehicle ]], 	1 --[[ integer ]])

    if GetResourceState('qb-vehiclekeys') == "started" then
        TriggerServerEvent('qb-vehiclekeys:server:AcquireVehicleKeys', plates)
        return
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