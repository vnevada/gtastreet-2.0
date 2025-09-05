local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local inv = exports.ox_inventory

local Object = {
    Entity = nil
}

local PlayerData = {
    Passed = 0,
    Fishing = false,
    Heading = 0,
    InZone  = false,
    InBoat  = false,
    FishingRod = 'casualfishingrod'
}

local SpecialFishZone = {}

-- FISHING ZONE --
Citizen.CreateThread(function()
    local fishZone = PolyZone:Create({
        vector2(-3275.65,  -331.27),
        vector2(-1962.44, -1248.66),
        vector2(-1877.62, -1345.93),
        vector2(-1812.17, -2384.87),
        vector2(-2482.99, -3399.03),
        vector2(-3974.08, -1345.22)
    }, {
        name="boat_fish_zone",
        minZ=-36.0,
        maxZ=10.0,
        -- debugGrid=true,
        -- gridDivisions= 70,
        -- debugPoly = true,
    })
    
    fishZone:onPointInOut(function()
        return GetEntityCoords(PlayerPedId())
    end, function(isPointInside, point)
        PlayerData.InZone = true
        PlayerData.InBoat = isPointInside
    end)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded and not PlayerData.Fishing then
            Sleep = 1000
            for i, v in pairs(Config.FishingZone) do
                local pCoords = GetEntityCoords(PlayerPedId())
                local fCoords = vector3(v.x, v.y, v.z)
                local distance = #(pCoords - fCoords)
                if distance < 15 then
                    Sleep = 2
                    PlayerData.Heading = v.w
                    if distance < 5 then
                        Draw3DText(fCoords, ('~w~(( ~b~Fishing Zone~w~ #%s ))~n~(( Hay su dung ~b~can cau~w~ tai day ))'):format(i))
                    else
                        DrawMarker(1, fCoords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 66, 135, 245, 100, false, true, 2, false, nil, nil, false)
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function GetPlayerFishing()
    return PlayerData.Fishing
end

exports('UseCasualRod', function(data, slot)
    if data.durability < 1 then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Thao tác không thành công', 'Cần câu đã hư, bạn không thể sử dụng nó để câu cá.')
    end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('vFishing:client:StartFishing')
            PlayerData.FishingRod = 'casualfishingrod'
		end
	end)
end)

exports('UseMidRod', function(data, slot)
    if data.durability < 1 then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Thao tác không thành công', 'Cần câu đã hư, bạn không thể sử dụng nó để câu cá.')
    end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('vFishing:client:StartFishing')
            PlayerData.FishingRod = 'midfishingrod'
		end
	end)
end)

exports('UseTopRod', function(data, slot)
    if data.durability < 1 then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Thao tác không thành công', 'Cần câu đã hư, bạn không thể sử dụng nó để câu cá.')
    end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('vFishing:client:StartFishing')
            PlayerData.FishingRod = 'topfishingrod'
		end
	end)
end)

function CheckAFK()
    local results = false
    if LocalPlayer.state.isAFK then
        vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Đào không thành công', 'Bạn đang trong trạng thái AFK.')
    end
    return results
end

function CheckItemDura(item, remove)
    local results = false
    for i, v in pairs(exports.ox_inventory:GetPlayerItems()) do
        if v.name == item then
            if v.metadata.durability > 0 then
                if remove then
                    local response = lib.callback.await('Fishing:callback:RemoveItem', GetPlayerServerId(PlayerId()), item, v.slot, 1)
                    if response then
                        results = true
                    end
                else
                    results = true
                end
                break
            end
        end
    end
    return results
end

RegisterNetEvent('vFishing:client:StartFishing', function()

    if PlayerData.Passed > 8 then 
        return vlib:Notify(playerId, 20000, 'error', 'Cảm thấy đuối sức', 'Tay bạn bắt đầu mỏi và sưng sau những cú kéo câu liên tục, bạn cần nghỉ ngơi vài phút trước khi tiếp tục để hiệu quả hơn....')
    end

    local InZone = false
    for i, v in pairs(Config.FishingZone) do
        local pCoords = GetEntityCoords(PlayerPedId())
        local fCoords = vector3(v.x, v.y, v.z)
        local distance = #(pCoords - fCoords)
        if distance < 5 then
            PlayerData.Heading = v.w
            InZone = true
        end
    end
    PlayerData.InZone  = InZone


    if inv:GetPlayerWeight()+5000 > inv:GetPlayerMaxWeight() then
        return vlib:Notify(playerId, 20000, 'error', 'Túi đồ sắp đầy', 'Bạn cần phải dư 5kg trong túi đồ hoặc nhiều hơn để tiến hành câu cá.')
    end

    if not PlayerData.InZone and not PlayerData.InBoat then return vlib:Notify(playerId, 20000, 'error', 'Không ở trong khu vực câu cá', 'Bạn cần phải ở trong khu vực câu cá để thực hiện hàn động này.') end
    local status, entity = IsPlayerInVehicle()
    if status then return vlib:Notify(playerId, 20000, 'error', 'Không thể thực hiện hành động', 'Bạn không thể câu cá khi đang ngồi trên phương tiện.') end

    local res = CheckItemDura('baitlura', false)
    if not res then return vlib:Notify(playerId, 12000, 'error', 'Không có Bait Lura', 'Bạn cần có ít nhất 1 hộp Bait Lura để tiến hành câu cá.') end

    if PlayerData.Fishing then return vlib:Notify(playerId, 20000, 'error', 'Không thể tiếp tục câu cá', 'Bạn đang trong quá trình câu cá.') end

    RequestAnimDict('amb@world_human_stand_fishing@idle_a') 
    while not HasAnimDictLoaded('amb@world_human_stand_fishing@idle_a') do 
        Citizen.Wait(100)
    end
    TaskPlayAnim(PlayerPedId(), 'amb@world_human_stand_fishing@idle_a', 'idle_b', 8.0, 8.0, -1, 1, 1, 0, 0, 0)
    SetEntityHeading(PlayerPedId(), PlayerData.Heading)

    TriggerServerEvent('fishing:server:RemoveBait', GetPlayerServerId(PlayerId()))

    vlib:SendClientMessage(playerId, 255, 255, 255, '~b~FISHING~w~: Ban đang ~b~tiến hành câu cá~w~, hãy chờ thông báo và sau đó bấm liên tục phím ~b~Space~w~ để giật cần câu.')
    vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Nếu bạn bấm phím ~b~Space~s~ khi chưa có thông báo thì sẽ thất bại.')
    vlib:Notify(playerId, 20000, 'hint', 'Bạn muốn dừng việc câu cá?', 'Để ngừng câu cá hãy sử dụng lệnh /stopfish.')

    PlayerData.Fishing = true
    PlayerData.FishingData = {
        Progress = true,
        Pressed = false,
        Seconds = 0,
    }
    Object.Entity = AttachEntityToPed('prop_fishing_rod_01', 60309, 0,0,0, 0,0,0)

        -- PlayerData.FishingData.Seconds = math.random(1000, 3000) -- 25 -30

    PlayerData.FishingData.Seconds = math.random(25, 30) -- giây
    local last = GetGameTimer()
    while PlayerData.FishingData.Progress and PlayerData.Fishing do
        local now = GetGameTimer()
        if now - last >= 1000 then
            PlayerData.FishingData.Seconds = PlayerData.FishingData.Seconds - 1
            -- print(('[DBG] còn %ds'):format(PlayerData.FishingData.Seconds))
            last = now
            if PlayerData.FishingData.Seconds <= 0 then
                PlayerData.FishingData.Progress = false
            end
        end
        if IsControlJustReleased(0, 22) then
            exports['vteam_2dtext']:Show2DText('~r~Thất bại')
            StopFishing()
            return
        end
        local results = CheckAFK()
        if results then return end
        Wait(0)
    end


    if PlayerData.Fishing then
    exports['vteam_2dtext']:Show2DText('~w~Chuẩn bị giật cần câu...')
    if LocalPlayer.state.PlayHours.Hours < 20 then
        PlaySoundFrontend(-1, "Hack_Success", "DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS", true)
    end
    PlayerData.FishingData.Pressed = true
    PlayerData.FishingData.Seconds = 5000
    print(PlayerData.FishingData.Seconds)

    -- chờ đúng 5s
    Wait(PlayerData.FishingData.Seconds)

    -- ✅ In TRƯỚC khi gọi để biết có nhảy vào call không
    -- print('[DBG] about to call rm_minigames:buttonMashing(6, 15)')
    -- print('[DBG] rm_minigames state:', GetResourceState('rm_minigames'))

    -- Dọn focus cũ đề phòng
    SetNuiFocus(false, false)

    -- ✅ Bọc pcall để bắt lỗi runtime trong export
    local success, result
    local done = false

    CreateThread(function()
        success, result = pcall(function()
            return exports['rm_minigames']:buttonMashing(6, 15)
            -- Nếu lib yêu cầu thêm "duration" -> ví dụ: buttonMashing(6, 15, 5000)
        end)
        done = true
    end)

    -- ✅ Watchdog timeout 15s: nếu minigame không trả về -> log lý do
    local untilTime = GetGameTimer() + 15000
    while not done and GetGameTimer() < untilTime do
        Wait(0)
    end

    if not done then
        -- print('^1[DBG] Minigame HANG (timeout 15s). Kiểm tra NUI errors của rm_minigames trong F8 (Console/Network). ^7')
        SetNuiFocus(false, false)
        exports['vteam_2dtext']:Show2DText('~r~Lỗi minigame')
        StopFishing()
        return
    end

    -- ✅ ĐÃ trả về (dù thành công hay exception)
    -- print('[DBG] rm_minigames pcall success=', success, ' result=', tostring(result))
    SetNuiFocus(false, false)

    if success and result == true then
        local status, entity = IsPlayerInVehicle()
        if status and GetEntityType(entity) == 2 then
            SetPlayerFish(true)
            PlayerData.Passed = (PlayerData.Passed or 0) + 1
        else
            SetPlayerFish(false)
        end
    else
        exports['vteam_2dtext']:Show2DText('~r~Missed')
        StopFishing()
    end
end

    
end)

RegisterCommand('stopfish', function(source)
    if not PlayerData.Fishing then return vlib:Notify(playerId, 20000, 'error', 'Không trong quá trình câu cá', 'Bạn chưa tiến hành quy trình câu cá để có thể thực hiện lệnh này.') end
    StopFishing()
end)

function StopFishing()
    RequestAnimDict('amb@world_human_stand_fishing@idle_a') 
    while not HasAnimDictLoaded('amb@world_human_stand_fishing@idle_a') do 
        Citizen.Wait(1) 
    end

    TaskPlayAnim(PlayerPedId(), 'amb@world_human_stand_fishing@idle_a', 'idle_b', 8.0, 8.0, -1, 1, 1, 0, 0, 0)
    Wait(3000)
    StopAnimTask(PlayerPedId(), 'amb@world_human_stand_fishing@idle_a','idle_b',2.0)

    PlayerData.Fishing = false
    DeleteObject(Object.Entity)
    DeleteEntity(Object.Entity)
    ClearPedSecondaryTask(PlayerPedId())
end


function SetPlayerFish(Boat)
    StopFishing()
    local results = RandomFish()

    if #results == 1 then
        GivePlayerFish(GetPlayerServerId(PlayerId()), results[1].item)
        exports['vteam_2dtext']:Show2DText('+1 '..results[1].name)
    else
        local random = 1
        if not results or type(#results) == 'number' or tonumber(#results) == 1 then
            random = 1
        else random = exports.core_function:Random(1, tonumber(#results))
        end
        results = results[random]
        GivePlayerFish(GetPlayerServerId(PlayerId()), results.item)
        exports['vteam_2dtext']:Show2DText('+1 '..results.name)
    end
end

function RandomFish()
    local Random = exports.core_function:Random(1, 100)
    -- print('Tỉ lệ Random')
    local FishFilter = {}
    table.insert(FishFilter, {item = "fish_scad", name = 'Cá nục'})
    for i, v in pairs(Config.ItemRewards) do
        -- print(('Random: %s - Tỉ lệ: %s of %s'):format(Random, v.rate, v.item))
        if Random <= v.rate then
            table.insert(FishFilter, {item = v.item, name = v.name})
        end 
    end
    -- print('Có thể sẽ ra:', json.encode(FishFilter))
    return FishFilter
end

function GivePlayerFish(playerId, FishItem)
    TriggerServerEvent('fishing:server:SetPlayerFish', playerId, FishItem)
    fishingTime = -1
end