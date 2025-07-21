local xSound = exports.xsound
local v = exports.core_function

local Boombox = {}

RegisterNetEvent('Boombox:client:SyncBoombox', function(data)
    Boombox = data
end)

RegisterNetEvent('Boombox:client:CreateBoombox', function(id)
    for i, v in pairs(Boombox) do
        if v.id == id then
            xSound:PlayUrlPos(v.id, '', 0.1, vector3(v.coords.x, v.coords.y, v.coords.z+0.3), false)
            xSound:setSoundDynamic(v.id, true)
            xSound:Distance(v.id, 30.0)
        end
    end
end)

RegisterNetEvent('Boombox:client:DestroyBoombox', function(id)
    for i, v in pairs(Boombox) do
        if v.owner == id then
            xSound:fadeOut(v.id, 5000)
            Wait(6000)
            if v.id then
                xSound:destroyOnFinish(v.id, true)
            end
        end
    end
end)

RegisterNetEvent('Boombox:client:UpdateBoombox', function(id, type, boomboxData)
    Boombox = boomboxData
    for i, data in pairs(Boombox) do
        if data.id == id then
            if type == 'url' then
                xSound:destroyOnFinish(data.id, false)
                xSound:setSoundURL(data.id, data.url or '')
            end
            if type == 'volume' then
                xSound:setVolumeMax(data.id, data.volume)
            end
            if type == 'resume' then
                xSound:Resume(data.id)
            end
            if type == 'pause'  then
                xSound:Pause(data.id)
            end
            if type == 'loop'  then
                xSound:setSoundLoop(data.id, data.loop)
            end
        end
    end
end)

RegisterNetEvent('Boombox:client:SetPlayerBoombox', function()
    LocalPlayer.state:set('HasBoombox', true, true)
end)

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function GetProperGroundCoord(obj, position, heading)
    local object = CreateObject(obj, position.x, position.y, position.z, false)
    SetEntityVisible(object, false)
    SetEntityHeading(object, heading)
    PlaceObjectOnGroundProperly(object)
    position = GetEntityCoords(object)
    DeleteObject(object)
    return vector4(position.x, position.y, position.z-0.3 , heading)
end

RegisterCommand('setplayerboombox', function(source, args)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
   
    TriggerServerEvent('Boombox:server:SetPlayerBoombox', args[1])
end)

-- RegisterCommand('boombox', function(source)
--     if not LocalPlayer.state.HasBoombox then return end

--     local playerId = GetPlayerServerId(PlayerId())
--     local playerCoords = GetEntityCoords(PlayerPedId())
--     local data = {
--         id = playerId,
--         identifier = 'Boombox '..playerId,
--         props = 'prop_boombox_01',
--         coords = GetProperGroundCoord('prop_boombox_01', playerCoords, 0)
--     }
--     TriggerServerEvent('Boombox:server:PlaceBoombox', data)

--     ExecuteCommand('me đặt boombox xuống đất và điều chỉnh âm lượng.')

--     FreezeEntityPosition(PlayerPedId(), true)
--     TaskStartScenarioInPlace(PlayerPedId(), 'CODE_HUMAN_MEDIC_KNEEL', 0, true)
--     Wait(5000)
--     ClearPedTasks(PlayerPedId())
--     FreezeEntityPosition(PlayerPedId(), false)

-- end)

RegisterCommand('destroyboombox', function(source)
    if not LocalPlayer.state.HasBoombox then return end
    local playerId = GetPlayerServerId(PlayerId())
    TriggerServerEvent('Boombox:server:DestroyBoombox', playerId)
end)

RegisterCommand('destroyallboombox', function(source)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    TriggerServerEvent('Boombox:server:DestroyAllBoombox')
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        for i, v in pairs(Boombox) do
            local playerCoords  = GetEntityCoords(PlayerPedId())
            local boomboxCoords = vector3(v.coords.x, v.coords.y, v.coords.z)
            local dist          = #(boomboxCoords - playerCoords)
            if dist < 5 then
                FreezeEntityPosition(NetToObj(v.entity), true)
                Draw3DText(GetEntityCoords(NetToObj(v.entity))-vector(0.0,0.0,0.3), ('%s~n~Volumne: %.1f/1.0'):format(v.id, v.volume, v.distance))
                Sleep = 3
            end
        end
        Wait(Sleep)
    end
end)

RegisterCommand('setboombox', function(source)
    if not LocalPlayer.state.HasBoombox then return end

    local playerId = GetPlayerServerId(PlayerId())
    for i, v in pairs(Boombox) do
        if v.id == 'Boombox '..playerId then
            ExecuteCommand('ame dang dieu chinh boombox.')
            local input = lib.inputDialog('Chỉnh sửa Boombox', {
                {type = 'input', label = 'Link Music', default = v.url, description = 'Được hỗ trợ và sử dụng bằng link Youtube'},
                {type = 'slider', label = 'Volume', default = v.volume, min = 0.1, max = 1.0, step = 0.1, icon = 'volume'},
                {type = 'checkbox', label = 'Resume', checked = v.resume},
                {type = 'checkbox', label = 'Pause', checked = v.pause},
                {type = 'checkbox', label = 'Loop', checked = v.loop},
            })
            if not input then return end

            if input[1] ~= v.url then
                TriggerServerEvent('Boombox:server:UpdateBoombox', v.id, 'url', input[1]) end
            if input[2] ~= v.volume then
                TriggerServerEvent('Boombox:server:UpdateBoombox', v.id, 'volume', input[2]) end
            if input[3] ~= v.resume then
                TriggerServerEvent('Boombox:server:UpdateBoombox', v.id, 'resume', input[3]) end
            if input[4] ~= v.pause then
                TriggerServerEvent('Boombox:server:UpdateBoombox', v.id, 'pause', input[4]) end
            if input[4] ~= v.pause then
                TriggerServerEvent('Boombox:server:UpdateBoombox', v.id, 'pause', input[4]) end
        end
    end
end)

exports('use', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            if not LocalPlayer.state.HasBoombox then LocalPlayer.state:set('HasBoombox', true, true) end

            local playerId = GetPlayerServerId(PlayerId())
            local playerCoords = GetEntityCoords(PlayerPedId())
            local data = {
                id = playerId,
                identifier = 'Boombox '..playerId,
                props = 'prop_boombox_01',
                coords = GetProperGroundCoord('prop_boombox_01', playerCoords, 0)
            }
            TriggerServerEvent('Boombox:server:PlaceBoombox', data)

            ExecuteCommand('me đặt boombox xuống đất và điều chỉnh âm lượng.')

            FreezeEntityPosition(PlayerPedId(), true)
            TaskStartScenarioInPlace(PlayerPedId(), 'CODE_HUMAN_MEDIC_KNEEL', 0, true)
            Wait(5000)
            ClearPedTasks(PlayerPedId())
            FreezeEntityPosition(PlayerPedId(), false)
		end
	end)
end)