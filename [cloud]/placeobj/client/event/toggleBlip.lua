local activeBlips = {} 


RegisterNetEvent("PlaceObj:client:ToggleBlip", function(Object)
    -- print("called PlaceObj:client:ToggleBlip")
    -- DumpTable(Object)
    TriggerServerEvent("PlaceObj:server:ToggleBlip", Object)
end)


RegisterNetEvent("PlaceObj:client:UpdateBlip", function(Object, state)
    local cfgBlip = Config.PropList[Object.name].Blip
    local coords = Object.coords
    local id = Object.id
    
    if activeBlips[id] then
        RemoveBlip(activeBlips[id])
        activeBlips[id] = nil
    end

    if state then
        local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
        print(coords.x .. ' ' .. coords.y .. ' ' .. coords.z)
        SetBlipSprite(blip, cfgBlip.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, cfgBlip.scale)
        SetBlipColour(blip, cfgBlip.color)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(cfgBlip.text or "Object")
        EndTextCommandSetBlipName(blip)

        activeBlips[id] = blip
        -- DumpTable(activeBlips)
    end
end)

RegisterNetEvent("PlaceObj:client:RemoveBlip", function(Object)
    if(activeBlips[Object.id]) then
        RemoveBlip(activeBlips[Object.id])
        activeBlips[Object.id] = nil
    end
end)

RegisterNetEvent("PlaceObj:client:RemoveBlipAll", function()
    for id, _ in pairs(activeBlips) do
        RemoveBlip(activeBlips[id])
        activeBlips[id] = nil
    end
end)