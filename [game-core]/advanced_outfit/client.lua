local NUI = {}

-- RegisterCommand('outfit', function(src)
--     local playerId = GetPlayerServerId(PlayerId())
--     ShowPlayerOutfit(playerId, 'current')
-- end)

function ShowPlayerOutfit(playerId, type)
    print(playerId, type)
    ESX.TriggerServerCallback('AdvancedOutfit:server:GetOutfitFromId', function(cb)
        NUI:ShowOutfitMenu(type, cb)
    end, playerId)
end

function NUI:ShowOutfitMenu(type, data)
    SetNuiFocus(true, true)
    local count = false

    local outfit_create = 0
    local create = false
    for i, v in pairs(data) do
        if v.status == 1 then
            outfit_create = outfit_create + 1
        end
    end

    local limit = 3
    if exports.core_function:GetPlayerAdmin() >= 1 then limit += 100 end
    if LocalPlayer.state.factionType == 'gov' then limit += 7 end
    if LocalPlayer.state.Donator == 'Diamond' then limit += 20 end
    if LocalPlayer.state.Donator == 'Platinum' then limit += 10 end
    if LocalPlayer.state.Donator == 'Gold' then limit += 10 end
    if LocalPlayer.state.Donator == 'Silver' then limit += 5 end
    if LocalPlayer.state.Donator == 'Bronze' then limit += 4 end
    if LocalPlayer.state.Premium then limit += 10 end

    if outfit_create >= limit then create = false
    else create = true end

    SendNUIMessage({
        display = true,
        type = type,
        nav = true,
        create = create,
        limit = limit,
    })

    if #data == 0 then
        SendNUIMessage({
            display = true,
            type = type,
            unknown = true,
        })
        return
    end

    for i, v in pairs(data) do
        if v.status == 1 and type == 'current' then
            count = true
            SendNUIMessage({
                display = true,
                unknown = false,
                type = type,
                nav = false,
                id = v.id,
                name = v.name,
                date = v.date,
                remove = v.delete_date,
                create = create,
            })
        elseif v.status == 0 and type == 'removed' then
            count = true
            SendNUIMessage({
                display = true,
                unknown = false,
                type = type,
                nav = false,
                id = v.id,
                name = v.name,
                date = v.date,
                remove = v.dateremove,
                create = false,
            })
        end
    end

    if not count then
        SendNUIMessage({
            display = true,
            type = type,
            unknown = true,
        })
    end
end

RegisterNUICallback('select-menu', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    SendNUIMessage({
        clear = true,
    })
    ShowPlayerOutfit(playerId, data.type)
end)

RegisterNUICallback('select-menu', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    SendNUIMessage({
        clear = true,
    })
    ShowPlayerOutfit(playerId, data.type)
end)

RegisterNUICallback('create-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:CreateOutfit', function(cb)
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, 'current')
    end, playerId)
end)

RegisterNUICallback('use-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:UseOutfit', function(cb)
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, data.type)
        TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', playerId)
    end, data.id, playerId)
end)

RegisterNUICallback('remove-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:RemoveOutfit', function(cb)
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, data.type)
    end, data.id)
end)

RegisterNUICallback('restore-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:RestoreOutfit', function(cb)
        if not cb then
            exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~chỉ có thể lưu trữ 3 trang phục~w~ trong kho đồ.')
        end
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, data.type)
    end, data.id, playerId)
end)

RegisterNUICallback('clear-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:ClearOutfit', function(cb)
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, data.type)
    end, data.id)
end)

RegisterNUICallback('change-name-outfit', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('AdvancedOutfit:server:ChangeName', function(cb)
        SendNUIMessage({
            clear = true,
        })
        ShowPlayerOutfit(playerId, 'current')
    end, data)
end)

RegisterNUICallback('CloseMenu', function(data)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
end)