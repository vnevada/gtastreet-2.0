local blipStates = {}

RegisterNetEvent("PlaceObj:server:ToggleBlip")
AddEventHandler("PlaceObj:server:ToggleBlip", function(Object)
    if not Object.id then return end

    blipStates[Object.id] = not blipStates[Object.id] -- toggle state
    TriggerClientEvent("PlaceObj:client:UpdateBlip", -1, Object, blipStates[Object.id])
end)

-- Cleanup on resource stop (remove all blips client-side)
AddEventHandler("onResourceStop", function(res)
    if res == GetCurrentResourceName() then
        TriggerClientEvent("PlaceObj:client:RemoveBlipAll", -1)
    end
end)

RegisterNetEvent("PlaceObj:server:RemoveBlip")
AddEventHandler("PlaceObj:server:RemoveBlip", function(Object)
    TriggerClientEvent("PlaceObj:client:RemoveBlip", -1, Object)
    blipStates[Object.id] = nil
end)

RegisterNetEvent("PlaceObj:server:RemoveBlipAll")
AddEventHandler("PlaceObj:server:RemoveBlipAll", function()
    TriggerClientEvent("PlaceObj:client:RemoveBlipAll", -1)
    blipStates = {}
end)