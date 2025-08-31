-- giữ CheckModel(ped), SelectBlackMarket, SelectTrade, Config.Speech như cũ
local drugTargetIds = {}
local lastSweep = 0

local function isPedValidTarget(ped)
    if not ped or not DoesEntityExist(ped) then return false end
    if IsEntityDead(ped) then return false end
    if GetPedType(ped) == 28 then return false end
    if GetVehiclePedIsIn(ped, false) ~= 0 then return false end
    if not CheckModel(ped) then return false end
    -- KHÔNG check DrugInteract/DrugSelled ở đây để tránh flicker
    return true
end

CreateThread(function()
    while true do
        local sleep = 250

        if LocalPlayer.state.ToggleDrugSell == 1 and GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
            local now = GetGameTimer()
            if now - lastSweep > 900 then
                lastSweep = now

                local ply = PlayerPedId()
                local pcoords = GetEntityCoords(ply)
                local list = lib.getNearbyPeds(pcoords, 8.0) or {}

                -- ADD nếu hợp lệ và trong ~3m
                for _, v in pairs(list) do
                    local ped = v.ped or v
                    if isPedValidTarget(ped) then
                        local dist = #(GetEntityCoords(ped) - pcoords)
                        if dist <= 3.0 and not drugTargetIds[ped] then
                            -- đăng ký option 1 lần
                            local id = exports.ox_target:addLocalEntity(ped, {{
                                name = ('vdrugsell_npc_%d'):format(ped),
                                icon = 'fas fa-capsules',
                                label = 'Chào hàng',
                                distance = 2.5,
                                canInteract = function(entity)
                                    -- canInteract nhẹ để tránh chớp
                                    return LocalPlayer.state.ToggleDrugSell == 1
                                           and DoesEntityExist(entity)
                                           and not IsEntityDead(entity)
                                end,
                                onSelect = function(data)
                                    -- kiểm tra chặt chẽ TẠI ĐÂY để tránh mở rồi tắt
                                    local target = data.entity
                                    if not target or not DoesEntityExist(target) then return end
                                    if not isPedValidTarget(target) then return end
                                    if Entity(target).state.DrugSelled or Entity(target).state.DrugInteract then return end

                                    StartInteraction(target)
                                end
                            }})
                            drugTargetIds[ped] = id or true
                        end
                    end
                end

                -- REMOVE nếu ra xa/lỗi (>10m) hoặc tắt chế độ
                for ped, _ in pairs(drugTargetIds) do
                    if (not ped) or (not DoesEntityExist(ped)) then
                        pcall(function() exports.ox_target:removeLocalEntity(ped) end)
                        drugTargetIds[ped] = nil
                    else
                        local dist = #(GetEntityCoords(ped) - pcoords)
                        if dist > 10.0
                            or IsEntityDead(ped)
                            or GetPedType(ped) == 28
                            or GetVehiclePedIsIn(ped, false) ~= 0
                            or LocalPlayer.state.ToggleDrugSell ~= 1 then
                            pcall(function() exports.ox_target:removeLocalEntity(ped) end)
                            drugTargetIds[ped] = nil
                        end
                    end
                end
            end
        else
            -- toggle OFF / đang ngồi xe -> dọn sạch
            if next(drugTargetIds) then
                for ped, _ in pairs(drugTargetIds) do
                    pcall(function() exports.ox_target:removeLocalEntity(ped) end)
                    drugTargetIds[ped] = nil
                end
            end
            sleep = 500
        end

        Wait(sleep)
    end
end)

-- === SỬA StartInteraction để không gây flicker ===
StartInteraction = function(entity)
    -- ĐỪNG gọi SetEntityAsNoLongerNeeded trước khi tương tác
    Entity(entity).state:set('DrugInteract', true, true)

    local me = PlayerPedId()
    EntityFaceEntity(me, GetEntityCoords(me), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(entity), GetEntityCoords(me))

    TaskLookAtEntity(entity, me, 5500, 2048, 3)
    TaskTurnPedToFaceEntity(entity, me, 5500)
    TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    SetPedKeepTask(entity, false)

    local options = {
        {
            key = 'B',
            label = 'Hỏi về Black Market',
            reaction = 'GENERIC_SHOCKED_HIGH',
            selected = function(data)
                exports['envi-interact']:CloseMenu(data.menuID)
                SelectBlackMarket(entity)
            end
        }
    }

    local Zone = IsPlayerInZone()
    if Zone and not Entity(entity).state.DrugSelled then
        if GetZoneLimit(Zone) > 0 then
            table.insert(options, {
                key = 'G',
                label = 'Giao dịch',
                reaction = 'CHAT_STATE',
                selected = function(data)
                    exports['envi-interact']:CloseMenu(data.menuID)
                    SelectTrade(entity)
                end,
            })
        end
    end

    exports['envi-interact']:PedInteraction(entity, {
        title = 'Citizen Talking...',
        speech = Config.Speech['first_interact'][math.random(#Config.Speech['first_interact'])],
        menuID = 'drugsell_firstinteract',
        position = 'center',
        greeting = 'GENERIC_HI',
        focusCam = false,
        options = options
    })

    -- (Tuỳ chọn) tạm tắt ox_target khi mở menu bên thứ 3 để tránh UI “kéo qua kéo lại”
    -- exports.ox_target:disableTargeting(true)
    -- Khi đóng menu, nhớ bật lại:
    -- exports.ox_target:disableTargeting(false)
end


StartInteraction = function(entity)
    
    Entity(entity).state:set('DrugInteract', true, true)
    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(ped), GetEntityCoords(PlayerPedId()))

    TaskLookAtEntity(entity, PlayerPedId(), 5500.0, 2048, 3)
    TaskTurnPedToFaceEntity(entity, PlayerPedId(), 5500)
    TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    SetPedKeepTask(entity, false)
    SetEntityAsNoLongerNeeded(entity)

    local options = {
        {
            key = 'B',
            label = 'Hỏi về Black Market',
            reaction = 'GENERIC_SHOCKED_HIGH',
            selected = function(data)
                exports['envi-interact']:CloseMenu(data.menuID)
                SelectBlackMarket(entity)
            end
        }
    }

    local Zone = IsPlayerInZone()
    if Zone and not Entity(entity).state.DrugSelled then
        if GetZoneLimit(Zone) > 0 then
            table.insert(options, {
                key = 'G',
                label = 'Giao dịch',
                reaction = 'CHAT_STATE',
                selected = function(data) 
                    exports['envi-interact']:CloseMenu(data.menuID)  
                    SelectTrade(entity)
                end,
            })
        end
    end

    exports['envi-interact']:PedInteraction(entity, {
        title = 'Citizen Talking...',
        speech = Config.Speech['first_interact'][math.random(#Config.Speech['first_interact'])],
        menuID = 'drugsell_firstinteract',
        position = 'center',
        greeting = 'GENERIC_HI',
        focusCam = false,
        options = options
    })
end