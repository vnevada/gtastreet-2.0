local self = GetSelf()

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

function Draw2DText(x, y, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.3, 0.3)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    EndTextCommandDisplayText(x, y)
end

function Draw3DText(coords, string)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function PlayerInMining()
    Results = false
    for i, v in pairs(Config.MiningCoords) do
        local Coords    = vec3(v.x, v.y, v.z)
        local pCoords   = GetEntityCoords(PlayerPedId())
        local Dist      = #(pCoords - Coords)

        if Dist < 10 then
            if Dist < 3 then
                Results = true
            end
        end 
    end
    return Results
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if IsPlayerCave() then
            Sleep = 1000

            for i, v in pairs(Config.MiningCoords) do
                local Coords    = vec3(v.x, v.y, v.z)
                local pCoords   = GetEntityCoords(PlayerPedId())
                local Dist      = #(pCoords - Coords)

                if Dist < 10 then
                    if Dist < 2 then
                        Draw3DText(Coords, '~w~Khu vực ~y~khai thác~w~ khoáng sản')
                    else
                        DrawMarker(1, Coords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 0.75, 0.75, 0.75, 255, 210, 64, 100, false, true, 2, false, nil, nil, false)
                    end
                    Sleep = 1
                end
            end

        end
        Citizen.Wait(Sleep)
    end
end)

function CheckAFK()
    local results = false
    if LocalPlayer.state.isAFK then
        vlib:Notify(self.id, 6000, 'error', 'Đào không thành công', 'Bạn đang trong trạng thái AFK.')
    end
    return results
end

function StartMining(type)
    if type == 'pickaxe' then
        local success = exports['rm_minigames']:buttonMashing(5, 10)
        if success then
            local model = `prop_tool_pickaxe`
            ESX.Streaming.RequestModel(model)
            local Axe = CreateObject(model, GetEntityCoords(PlayerPedId()), true, false, false)
            AttachEntityToEntity(Axe, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.09, 0.03, -0.02, -78.0, 13.0, 28.0, false, true, true, true, 0, true)
            DisableCamCollisionForObject(Axe)
            DisableCamCollisionForEntity(Axe)

            local dict = "amb@world_human_hammering@male@base"
            local anim = "base"
            ESX.Streaming.RequestAnimDict(dict)

            local results = CheckAFK()
            if results then return end
    
            local hunger, thirst = LocalPlayer.state.Hunger, LocalPlayer.state.Thirst
            LocalPlayer.state:set('Hunger', hunger - Config.Degrade.Hunger, true)
            LocalPlayer.state:set('Thirst', thirst - Config.Degrade.Thirsty, true)
            SetPlayerStamina(PlayerId(), 0)

            local Mining = 0
            while Mining < 1000 do
                Mining += 100
                UseParticleFxAssetNextCall("core")
                TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, -1, 2, 0, false, false, false)
                Wait(200)
                local pickcoords = GetOffsetFromEntityInWorldCoords(Axe, -0.4, 0.0, 0.7)
                local dust = StartNetworkedParticleFxNonLoopedAtCoord("ent_dst_rocks", pickcoords.x, pickcoords.y, pickcoords.z, 0.0, 0.0, 0.0, 0.4, 0.0, 0.0, 0.0)
                Wait(350)
            end
            
            ClearPedTasksImmediately(PlayerPedId())

            DeleteObject(Axe)
            SetModelAsNoLongerNeeded(model)
            RemoveAnimDict('melee@hatchet@streamed_core')
            
            MiningRewards()
        else
            return
        end
    end
end

function MiningRewards()
    local random = math.random(100) -- math.random(#Config.CleaningRewards)

    local item, min, max = nil, 1, 1
    for i, v in pairs(Config.MiningRewards) do
        if random < v.Chance then
            item = v.Item
            min, max = v.Min, v.Max
        end
    end

    while not item do
        item = Config.MiningRewards[math.random(#Config.MiningRewards)].Item
        Citizen.Wait(500)
    end

    local count = math.random(min, max)
    TriggerNetEvent('Miner:server:AddItem', item, count)
end

function CleaningRewards()
    local random = math.random(100) -- math.random(#Config.CleaningRewards)

    local chance = 0
    local loop = 0
    local data = {}

    local item, min, max = nil, 1, 1

    local scarce = math.random(10)

    for i, v in pairs(Config.CleaningRewards) do
        if random < v.Chance then
            if v.Scarce and scarce < 9 then
                item = v.Item
                min, max = v.Min, v.Max

                if chance == v.Chance then
                    loop += 1
                    table.insert(data, #data+1, v.Item)
                else loop = 0
                end
                chance = v.Chance
            else
                item = v.Item
                min, max = v.Min, v.Max

                if chance == v.Chance then
                    loop += 1
                    table.insert(data, #data+1, v.Item)
                else loop = 0
                end
                chance = v.Chance
            end
        end
    end

    local cc = 0
    while not item do
        cc += 1
        item = Config.CleaningRewards[math.random(#Config.CleaningRewards)].Item
        print('Not Item, Restore Item = ', item, '- Số lần:', cc)
        Citizen.Wait(500)
    end
    
    local count = 0
    while loop > 1 do
        if scarce >= 9 then
            data= {}
            for i, v in pairs(Config.CleaningRewards) do
                if not v.Scarce then
                    table.insert(data, (#data or 0)+1, v.Item)
                    min, max = 1, 2
                    loop = 0
                end
            end
        else
            item = data[math.random(#data)] or Config.CleaningRewards[math.random(#Config.CleaningRewards)].Item
            min, max = 1, 2
            loop = 0
        end
        count += 1

        if count >= 5 then
            item = 'copper_raw'
            min, max = 1, 1
            loop = 0
        end
        print('Not Item, Loop - Restore Item = ', item, '- Số lần:', count)
        Wait(100)
    end

    local count = math.random(min, max)
    TriggerNetEvent('Miner:server:AddItem', item, count)
end