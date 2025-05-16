local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local inv = exports.ox_inventory

local Object = {
    Entity = nil
}

local PlayerData = {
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
                    print(response)
                    if response then
                        results = true
                    end
                    print('results', results)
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

    local res = CheckItemDura('baitlura', true)
    if not res then return vlib:Notify(playerId, 12000, 'error', 'Không có Bait Lura', 'Bạn cần có ít nhất 1 Bait Lura để tiến hành câu cá.') end

    if PlayerData.Fishing then return vlib:Notify(playerId, 20000, 'error', 'Không thể tiếp tục câu cá', 'Bạn đang trong quá trình câu cá.') end

    RequestAnimDict('amb@world_human_stand_fishing@idle_a') 
    while not HasAnimDictLoaded('amb@world_human_stand_fishing@idle_a') do 
        Citizen.Wait(100)
    end
    TaskPlayAnim(PlayerPedId(), 'amb@world_human_stand_fishing@idle_a', 'idle_b', 8.0, 8.0, -1, 1, 1, 0, 0, 0)
    SetEntityHeading(PlayerPedId(), PlayerData.Heading)

    -- TriggerServerEvent('fishing:server:RemoveBait', GetPlayerServerId(PlayerId()))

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

    PlayerData.FishingData.Seconds = math.random(20000, 25000) -- 25 -30
    -- if PlayerData.InBoat then PlayerData.FishingData.Seconds = math.random(17000, 25000) end

    local count = 1
    while PlayerData.FishingData.Progress and PlayerData.Fishing do
        if IsControlJustReleased(0, 22) then
            exports['vteam_2dtext']:Show2DText('~r~Fail')
            StopFishing()
            return
        end

        local results = CheckAFK()
        if results then return end

        -- count += 9
        -- print('Debug', count)

        if PlayerData.FishingData.Seconds > 0 then
            PlayerData.FishingData.Seconds -= 10
        else
            PlayerData.FishingData.Progress = false
        end

        Citizen.Wait(1)
    end

    if PlayerData.Fishing then
        exports['vteam_2dtext']:Show2DText('~w~Chuan bi giat can cau...')
        if LocalPlayer.state.PlayHours.Hours < 20 then
            PlaySoundFrontend(-1, "Hack_Success", "DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS", true)
        end
        PlayerData.FishingData.Pressed = true
        PlayerData.FishingData.Seconds = 5000

        Wait(PlayerData.FishingData.Seconds)
        local success = exports['rm_minigames']:buttonMashing(6, 15)
        if success then
            status, entity = IsPlayerInVehicle()
            if status and GetEntityType(entity) == 2 then
                SetPlayerFish(true)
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

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         local IsLoaded = ESX.IsPlayerLoaded()
-- 		if IsLoaded then
--             if InZone then
--                 Sleep = 500
--                 if Fishing and not fishingPressed then
--                     Sleep = 10
--                     local randomFishing = 0
--                     if player_InsideBoatZone then
--                         randomFishing = math.random(35000, 60000)
--                     else randomFishing = math.random(45000, 60000) -- 45 60
--                     end
--                     Wait(randomFishing)
--                     if Fishing then
--                         if LocalPlayer.state.PlayHours.Hours < 20 then
--                             PlaySoundFrontend(-1, "Hack_Success", "DLC_HEIST_BIOLAB_PREP_HACKING_SOUNDS", true)
--                         end
--                         fishingPressed = true
--                         local random = math.random(1, 2)
--                         if random == 1 then fishingTime = 5000
--                         elseif random == 2 then fishingTime = 5000
--                         end
--                         exports['vteam_2dtext']:Show2DText('~w~Chuan bi giat can cau...')
--                     end
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         local IsLoaded = ESX.IsPlayerLoaded()
-- 		if IsLoaded then
--             if InZone then
--                 Sleep = 5
--                 if Fishing and not fishingPressed then
--                     if IsControlJustReleased(0, 22) then
--                         exports['vteam_2dtext']:Show2DText('~r~Fail')
--                         StopFishing()
--                     end
--                 end
--                 if fishingPressed then
--                     if fishingTime > 0 then
--                         local success = exports['rm_minigames']:buttonMashing(5, 15)
--                         if success then
--                             local onBoat = nil
--                             for i, vehId in ipairs(ESX.Game.GetVehicles()) do
--                                 local vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(vehId))
--                                 if vehicleName == 'TROPIC' or vehicleName == 'TUG' or vehicleName == 'SUNTRAP' or vehicleName == 'TORO' then
--                                     local vehicleCoords = GetEntityCoords(vehId)
--                                     local playerCoords = GetEntityCoords(PlayerPedId())
--                                     local dist = #(vehicleCoords - playerCoords)
--                                     if dist < 5 then
--                                         onBoat = vehicleName
--                                     end
--                                 end
--                             end
--                             if onBoat then
--                                 SpecialFishZone = GetFishZoneData()
--                                 specialFish = false
--                                 for i = 1, #SpecialFishZone, 1 do
--                                     local playerPed = PlayerPedId()
--                                     local coords = GetEntityCoords(playerPed)
--                                     local specialFishCoords = vector3(SpecialFishZone[i].posX, SpecialFishZone[i].posY, SpecialFishZone[i].posZ)
--                                     local distance = #(coords - specialFishCoords)
--                                     if distance < 10.0 then
--                                         if SpecialFishZone[i].status == 1 then
--                                             specialFish = true
--                                         end
--                                         break
--                                     end
--                                 end
--                                 if specialFish then
--                                     SetPlayerSpecialFish(playerId, onBoat)
--                                 else
--                                     SetPlayerFish(onBoat)
--                                 end
--                             else
--                                 SetPlayerFish()
--                             end
--                         else
--                             exports['vteam_2dtext']:Show2DText('~r~Missed')
--                             StopFishing()  
--                         end
--                     else
--                         if fishingTime == 0 then exports['vteam_2dtext']:Show2DText('~r~Missed') end
--                         StopFishing()
--                     end
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(50)
--         if fishingTime > 49 then
--             fishingTime = fishingTime - 50
--         end
--     end
-- end)

function SetPlayerFish(Boat)
    if Boat then
        -- print('% cua ' .. GetPlayerName(cache.playerId) .. ' se duoc thay doi vi ho dang su dung thuyen de cau ca')
        if PlayerData.FishingRod == Rod.Casual then
            local fish = Basic_GetCasualFish('onBoat')
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
        elseif PlayerData.FishingRod == Rod.Mid then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 80  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 81 and typeRandom <= 100 then      fish = Basic_GetMidFish()
            end
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
        elseif PlayerData.FishingRod == Rod.Top then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 80  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 81 and typeRandom <= 94 then      fish = Basic_GetMidFish()
            elseif typeRandom >= 95 and typeRandom <= 100 then      fish = Basic_GetTopFish()
            end
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            GivePlayerFish(playerId, fish.item)
        end
    else
        local fish = Basic_GetCasualFish('nonBoat')
        GivePlayerFish(playerId, fish.item)
        exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
        StopFishing()
    end
end

function SetPlayerFishOnFoot(rod)
    local name, item = '', ''
    if rod == Rod.Casual then
        local fishRandom = math.random(0, 109)
        if fishRandom >= 0 and fishRandom <= 5 then -- Chinook Salmon
            name = 'Cá hoi Chinook'
            item = 'chinooksalmon'
        elseif fishRandom >= 6 and fishRandom <= 11 then -- Striped Bass
            name = 'Cá vuoc van'
            item = 'stripedbass'
        elseif fishRandom >= 12 and fishRandom <= 17 then -- Calico Bass
            name = 'Cá chem'
            item = 'calicobass'
        elseif fishRandom >= 18 and fishRandom <= 23 then -- Largemouth Bass
            name = 'Cá vuoc mieng rong'
            item = 'largemouthbass'
        elseif fishRandom >= 24 and fishRandom <= 28 then -- Salmon
            name = 'Cá hoi'
            item = 'salmon'
        elseif fishRandom >= 29 and fishRandom <= 34 then -- Steelhead
            name = 'Cá hoi van'
            item = 'steelhead'
        elseif fishRandom >= 35 and fishRandom <= 45 then -- Brook Trout
            name = 'Cá hoi suoi'
            item = 'brooktrout'
        elseif fishRandom >= 46 and fishRandom <= 71 then -- American Shad
            name = 'Cá trích My'
            item = 'americanshad'
        elseif fishRandom >= 72 and fishRandom <= 82 then -- Pink Salmon
            name = 'Cá hoi hong'
            item = 'pinksalmon'
        elseif fishRandom >= 83 and fishRandom <= 108 then -- Bluegill
            name = 'Cá mang xanh'
            item = 'bluegill'
        elseif fishRandom == 109 then -- Puffer Fish
            name = 'Cá nóc'
            item = 'pufferfish'
        end
    elseif rod == Rod.Mid then
        local fishRandom = math.random(0, 106)
        if fishRandom >= 0 and fishRandom <= 5 then -- Chinook Salmon
            name = 'Cá hoi Chinook'
            item = 'chinooksalmon'
        elseif fishRandom >= 6 and fishRandom <= 11 then -- Striped Bass
            name = 'Cá vuoc van'
            item = 'stripedbass'
        elseif fishRandom >= 12 and fishRandom <= 22 then -- Calico Bass
            name = 'Cá chem'
            item = 'calicobass'
        elseif fishRandom >= 23 and fishRandom <= 33 then -- Largemouth Bass
            name = 'Cá vuoc mieng rong'
            item = 'largemouthbass'
        elseif fishRandom >= 34 and fishRandom <= 40 then -- Salmon
            name = 'Cá hoi'
            item = 'salmon'
        elseif fishRandom >= 41 and fishRandom <= 51 then -- Steelhead
            name = 'Cá hoi van'
            item = 'steelhead'
        elseif fishRandom >= 52 and fishRandom <= 62 then -- Brook Trout
            name = 'Cá hoi suoi'
            item = 'brooktrout'
        elseif fishRandom >= 63 and fishRandom <= 78 then -- American Shad
            name = 'Cá trích My'
            item = 'americanshad'
        elseif fishRandom >= 79 and fishRandom <= 89 then -- Pink Salmon
            name = 'Cá hoi hong'
            item = 'pinksalmon'
        elseif fishRandom >= 90 and fishRandom <= 105 then -- Bluegill
            name = 'Cá mang xanh'
            item = 'bluegill'
        elseif fishRandom == 106 then -- Puffer Fish
            name = 'Cá nóc'
            item = 'pufferfish'
        end
    elseif rod == Rod.Top then
        local fishRandom = math.random(0, 105)
        if fishRandom >= 0 and fishRandom <= 10 then -- Chinook Salmon
            name = 'Cá hoi Chinook'
            item = 'chinooksalmon'
        elseif fishRandom >= 11 and fishRandom <= 21 then -- Striped Bass
            name = 'Cá vuoc van'
            item = 'stripedbass'
        elseif fishRandom >= 22 and fishRandom <= 32 then -- Calico Bass
            name = 'Cá chem'
            item = 'calicobass'
        elseif fishRandom >= 33 and fishRandom <= 43 then -- Largemouth Bass
            name = 'Cá vuoc mieng rong'
            item = 'largemouthbass'
        elseif fishRandom >= 44 and fishRandom <= 54 then -- Salmon
            name = 'Cá hoi'
            item = 'salmon'
        elseif fishRandom >= 55 and fishRandom <= 64 then -- Steelhead
            name = 'Cá hoi van'
            item = 'steelhead'
        elseif fishRandom >= 65 and fishRandom <= 74 then -- Brook Trout
            name = 'Cá hoi suoi'
            item = 'brooktrout'
        elseif fishRandom >= 75 and fishRandom <= 84 then -- American Shad
            name = 'Cá trích My'
            item = 'americanshad'
        elseif fishRandom >= 85 and fishRandom <= 94 then -- Pink Salmon
            name = 'Cá hoi hong'
            item = 'pinksalmon'
        elseif fishRandom >= 95 and fishRandom <= 104 then -- Bluegill
            name = 'Cá mang xanh'
            item = 'bluegill'
        elseif fishRandom == 105 then -- Puffer Fish
            name = 'Cá nóc'
            item = 'pufferfish'
        end
    end
    return name, item
end

function Basic_GetCasualFish(nonBoat)
    local fish = {name = nil, item = nil}
    if nonBoat == 'nonBoat' then
        fish.name, fish.item = SetPlayerFishOnFoot(PlayerData.FishingRod)
        print(fish.name, fish.item)
    elseif nonBoat ~= 'nonBoat' then
        local fishRandom = math.random(1, 100)
        if fishRandom >= 1 and fishRandom <= 10 then -- Chinook Salmon
            fish.name = 'Cá hoi Chinook'
            fish.item = 'chinooksalmon'
        elseif fishRandom >= 11 and fishRandom <= 20 then -- Striped Bass
            fish.name = 'Cá vuoc van'
            fish.item = 'stripedbass'
        elseif fishRandom >= 21 and fishRandom <= 30 then -- Calico Bass
            fish.name = 'Cá chem'
            fish.item = 'calicobass'
        elseif fishRandom >= 31 and fishRandom <= 40 then -- Largemouth Bass
            fish.name = 'Cá vuoc mieng rong'
            fish.item = 'largemouthbass'
        elseif fishRandom >= 41 and fishRandom <= 50 then -- Salmon
            fish.name = 'Cá hoi'
            fish.item = 'salmon'
        elseif fishRandom >= 51 and fishRandom <= 60 then -- Steelhead
            fish.name = 'Cá hoi van'
            fish.item = 'steelhead'
        elseif fishRandom >= 61 and fishRandom <= 70 then -- Brook Trout
            fish.name = 'Cá hoi suoi'
            fish.item = 'brooktrout'
        elseif fishRandom >= 71 and fishRandom <= 80 then -- American Shad
            fish.name = 'Cá trích My'
            fish.item = 'americanshad'
        elseif fishRandom >= 81 and fishRandom <= 90 then -- Pink Salmon
            fish.name = 'Cá hoi hong'
            fish.item = 'pinksalmon'
        elseif fishRandom >= 91 and fishRandom <= 100 then -- Bluegill
            fish.name = 'Cá mang xanh'
            fish.item = 'bluegill'
        end
    end
    return fish
end

function Basic_GetMidFish()
    local fishRandom = math.random(1, 100)
    local fish = {name = nil, item = nil}
    if fishRandom >= 1 or fishRandom <= 50 then -- Lingcod
        fish.name = 'Cá mú bông'
        fish.item = 'lingcod'
    elseif fishRandom >= 51 and fishRandom <= 75 then -- Striped Bass
        fish.name = 'Cá cam'
        fish.item = 'yellowtailamberjack'
    elseif fishRandom >= 76 and fishRandom <= 100 then -- White Seabass
        fish.name = 'Cá du'
        fish.item = 'whiteseabass'
    end
    return fish
end

function Basic_GetTopFish()
    local fishRandom = math.random(1, 100)
    local fish = {name = nil, item = nil}
    if fishRandom >= 1 or fishRandom <= 50 then -- Shark 
        fish.name = 'Cá map con'
        fish.item = 'shark'
    elseif fishRandom >= 51 and fishRandom <= 100 then -- Striped Bass
        fish.name = 'Cá ngu dai duong'
        fish.item = 'tuna'
    end
    return fish
end

function SetPlayerSpecialFish(playerId, Boat)
    if Boat == 'TROPIC' or Boat == 'TUG' or Boat == 'SUNTRAP' or Boat == 'TORO' then
        -- print('% cua ' .. GetPlayerName(cache.playerId) .. ' se duoc thay doi vi ho dang su dung thuyen TROPIC de cau ca (SPECIAL ZONE)')
        if PlayerData.FishingRod == Rod.Casual then
            local fish = Basic_GetCasualFish()
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        elseif PlayerData.FishingRod == Rod.Mid then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 50  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 51 and typeRandom <= 100 then      fish = Basic_GetMidFish()
            end
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        elseif PlayerData.FishingRod == Rod.Top then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 50  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 51 and typeRandom <= 88 then      fish = Basic_GetMidFish()
            elseif typeRandom >= 89 and typeRandom <= 100 then      fish = Basic_GetTopFish()
            end
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        end
    else
        -- print(('% cua %s se duoc thay doi vi ho dang su dung thuyen TUG (SPECIAL ZONE)'):format(GetPlayerName(playerId)))
        if PlayerData.FishingRod == Rod.Casual then
            local fish = Basic_GetCasualFish()
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        elseif PlayerData.FishingRod == Rod.Mid then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 44  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 45 and typeRandom <= 100 then      fish = Basic_GetMidFish()
            end
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        elseif PlayerData.FishingRod == Rod.Top then
            local typeRandom = math.random(1, 100)
            local fish = {}
            if     typeRandom >= 1  and typeRandom <= 44  then      fish = Basic_GetCasualFish()
            elseif typeRandom >= 45 and typeRandom <= 84 then      fish = Basic_GetMidFish()
            elseif typeRandom >= 99 and typeRandom <= 100 then      fish = Basic_GetTopFish()
            end
            GivePlayerFish(playerId, fish.item)
            exports['vteam_2dtext']:Show2DText('+1 '..fish.name)
            StopFishing()
        end
    end
end

function GivePlayerFish(playerId, FishItem)
    TriggerServerEvent('fishing:server:SetPlayerFish', playerId, FishItem)
    fishingTime = -1
end