local vfunc = exports.core_function
local specialFishZone = {}

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
    ESX.PlayerLoaded = true
    TriggerServerEvent("specialFishZone:server:getAllData")
end)

RegisterNetEvent('specialFishZone:client:updateAllData', function(data)
    specialFishZone = data
end)

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(1800000)
--         local random = math.random(#specialFishZone)
--         for i = 1, #specialFishZone, 1 do
--             if specialFishZone[i].status == 1 then
--                 specialFish = false
--                 TriggerServerEvent('specialFishZone:server:UpdateNewSpecialZone', specialFishZone[random].id, specialFishZone[i].id)
--             break
--             end
--         end
--     end
-- end)

function GetFishZoneData()
    return specialFishZone
end

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(1)
--         for i = 1, #specialFishZone, 1 do
--             local playerPed = PlayerPedId()
--             local coords = GetEntityCoords(playerPed)
--             local specialFishCoords = vector3(specialFishZone[i].posX, specialFishZone[i].posY, specialFishZone[i].posZ)
--             local distance = #(coords - specialFishCoords)
--             -- if distance < 10.0 then
--             --     print('special zone')
--             -- end

--             if specialFishZone[i].blips ~= 0 and specialFishZone[i].blipsboolen == 0 then
--                 specialFishZone[i].blipsboolen = 1
--                 specialFishZone[i].blipsdata = AddBlipForCoord(specialFishZone[i].posX, specialFishZone[i].posY, specialFishZone[i].posZ)
--                 SetBlipRoute(specialFishZone[i].blipsdata, true)
--                 SetBlipRouteColour(specialFishZone[i].blipsdata, 0)
--                 SetBlipSprite(specialFishZone[i].blipsdata, 270)
--                 SetBlipColour(specialFishZone[i].blipsdata, 0)
--                 SetBlipDisplay(specialFishZone[i].blipsdata, 4)
--                 SetBlipScale(specialFishZone[i].blipsdata, 0.5)
--                 BeginTextCommandSetBlipName("STRING")
--                 AddTextComponentString("Fish Zone Debug")
--                 EndTextCommandSetBlipName(specialFishZone[i].blipsdata)

--                 TriggerServerEvent('specialFishZone:server:EnableBlips', specialFishZone[i].blipsdata, specialFishZone[i].blipsboolen, specialFishZone[i].id)
--             end

--             if specialFishZone[i].blips == 0 and specialFishZone[i].blipsdata ~= 0 and specialFishZone[i].blipsboolen == 0 then
--                 specialFishZone[i].blipsboolen = 1
--                 RemoveBlip(specialFishZone[i].blipsdata)
--                 TriggerServerEvent('specialFishZone:server:DisableBlips', specialFishZone[i].id)
--             end


--         end
--     end
-- end)

RegisterCommand('fishzoneconfig', function(source)
    source = cache.serverId
    if vfunc:GetPlayerAdmin() < 5 then return vfunc:noAccess(5) end
    ShowSpecialZoneMenu(source)
end)

function ShowSpecialZoneMenu(source)
    local elements = {
        head = {'#', 'Blips', 'Status', 'Các thao tác bổ trợ'},
        rows = {}
    }

    local SpecialZone = {}

    ESX.TriggerServerCallback('specialFishZone:server:GetZoneData', function(cb)
        SpecialZone = json.decode(cb)
    end)
    Wait(500)

    for _, i in ipairs(SpecialZone) do
        local blips = 'Đã tắt'
        local status = 'Không hoạt động'
        if SpecialZone[_].blips == 1 then blips = 'Đang bật' end
        if SpecialZone[_].status == 1 then status = 'Đang hoạt động' end

        table.insert(elements.rows, {
            data = {SpecialZone[_].id},
            cols = {
                SpecialZone[_].id, blips, status, '{{Goto|button_goto}} {{Get|button_get}} {{Blips|button_blips}} {{Status|button_status}} {{Remove|button_remove}}',
            }
        })
    end
    table.insert(elements.rows, {
        data = {},
        cols = {
            '', '', '', '{{Tạo thêm|button_create}}',
        }
    })

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'edit_order_data', elements, function(data, menu)
        if data.value == 'button_get' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local dataID = json.encode(elements.rows[_].cols[1])
                    local ped = GetPlayerPed(cache.playerId)
                    local playerCoords = GetEntityCoords(ped)
                
                    ESX.TriggerServerCallback('specialFishZone:server:UpdatePosition', function(cb)
                        if cb.results then
                            exports['core_function']:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~FishZone Data:~w~ Bạn đã cập nhật vị trí mới cho ~b~Fish Zone Data #%s~w~.'):format(dataID))
                        end
                    end, dataID, playerCoords)
                    break
                end
            end
        elseif data.value == 'button_goto' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])                    
                    ESX.TriggerServerCallback('specialFishZone:server:SetPlayerPos', function(cb)
                        if cb then
                            SetEntityCoords(PlayerPedId(), cb.x, cb.y, cb.z)
                        end
                    end, dataID, cache.playerId)
                    break
                end
            end
        elseif data.value == 'button_blips' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])                    
                    ESX.TriggerServerCallback('specialFishZone:server:SetZoneBlips', function(cb)
                        if cb then
                            menu.close()
                            ShowSpecialZoneMenu(source)
                        end
                    end, dataID)
                    break
                end
            end
        elseif data.value == 'button_status' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then
                    local dataID = json.encode(elements.rows[_].cols[1])                    
                    ESX.TriggerServerCallback('specialFishZone:server:SetZoneStatus', function(cb)
                        if cb then
                            menu.close()
                            ShowSpecialZoneMenu(source)
                        end
                    end, dataID)
                    break
                end
            end
        elseif data.value == 'button_remove' then
            for _, i in ipairs(elements.rows) do
                if json.encode(data.data) == json.encode(elements.rows[_].data) then

                    local alert = lib.alertDialog({
                        header = ('Xác nhận xóa bỏ Fish Zone #%s'):format(elements.rows[_].cols[1]),
                        content = ('Bạn có muốn xóa bỏ Fish Zone #%s?'):format(elements.rows[_].cols[1]),
                        centered = true,
                        cancel = true
                    })
                    local dataID = json.encode(elements.rows[_].cols[1])
                    if alert == 'confirm' then
                        ESX.TriggerServerCallback('specialFishZone:server:RemoveData', function(cb)
                            if cb.results then
                                exports['core_function']:SendClientMessage(cache.serverId, 255, 255, 255, ('~b~FishZone Data:~w~ Bạn đã xóa ~b~Fish Zone Data #%s~w~.'):format(dataID))
                                menu.close()
                                ShowSpecialZoneMenu(source)
                            end
                        end, dataID)
                    end
                    break
                end
            end
        elseif data.value == 'button_create' then
            TriggerServerEvent('specialFishZone:server:CreateZone', source)
            menu.close()
            ShowSpecialZoneMenu(source)
        end
    end, function(data, menu)
        menu.close()
    end)
end