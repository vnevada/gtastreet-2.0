local v = exports.core_function

RegisterNetEvent('EMSList:client:OpenEMSList', function(data)
    SendNUIMessage({
        display = true,
        nav = true,
    })
    SetNuiFocus(true, true)
    for i, v in pairs(data) do
        SendNUIMessage({
            display = true,
            nav = false,
            id = v.id,
            number = v.phoneNum,
            coords = v.coords,
            street = ('%s, %s'):format(v.street, v.zone),
            time = v.time
        })
    end
end)

local FindEMS = {
    data = nil,
    coords = nil,
}

RegisterNuiCallback('accept', function(data, cb)
    TriggerServerEvent('Medical:server:AcceptEMS', data.id)
    cb('ok')
end)

RegisterNuiCallback('find', function(data, cb)
    ESX.TriggerServerCallback('Medical:server:GetEMSList', function(cb)
        if FindEMS.data then
            RemoveBlip(FindEMS.data)

        end
        FindEMS = {
            data = nil,
            coords = nil,
        }  
        if cb then
            for i, v in pairs(cb) do
                if v.id == data.id then   
                    if FindEMS.data then
                        RemoveBlip(FindEMS.data)
                    end     
                    FindEMS.coords = v.coords
                    FindEMS.data = AddBlipForCoord(FindEMS.coords)
                    SetBlipSprite(FindEMS.data, 41)
                    SetBlipDisplay(FindEMS.data, 4)
                    SetBlipScale(FindEMS.data, 0.8)
                    SetBlipColour(FindEMS.data, 35)
                    SetBlipAsShortRange(FindEMS.data, true)
                    SetBlipRoute(FindEMS.data, true)
                    SetBlipRouteColour(FindEMS.data, 35)
                    BeginTextCommandSetBlipName("STRING")
                    AddTextComponentString('EMS Point')
                    EndTextCommandSetBlipName(FindEMS.data)
                    break
                end
            end

            while FindEMS.data ~= nil do
                Wait(0)
                local playerCoords = GetEntityCoords(PlayerPedId())
                local dist = #(playerCoords - FindEMS.coords)
                if dist < 50 then
                    if dist < 5 then
                        if FindEMS.data then
                            RemoveBlip(FindEMS.data)
                            FindEMS.data = nil
                        end
                    end
                    DrawMarker(1, FindEMS.coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 3.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                end 
            end
        end
    end)
    cb('ok')
end)

RegisterNuiCallback('done', function(data, cb)
    TriggerServerEvent('Medical:server:DoneEMS', data.id)
    SendNUIMessage({display = false, clear = true})
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNuiCallback('close-menu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)