
------------------------------ ROLLING WEED ------------------------------

local playerRolling = false

RegisterNetEvent('DrugCore:client:RollingWeed', function(type)
    ExecuteCommand('ame dang cuon can sa...')
    playerRolling = true
    if not IsPedInAnyVehicle(PlayerPedId(), false) then
        TaskStartScenarioInPlace(PlayerPedId(), 'PROP_HUMAN_PARKING_METER', 0, true)
    end
    if lib.progressBar({
        duration = 20000,
        label = 'Đang cuốn điếu',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
            sprint = true,
        },
    }) then
        TriggerServerEvent('DrugCore:server:AddJoint', type)
        ClearPedTasks(PlayerPedId())
        playerRolling = false
    else
        ClearPedTasks(PlayerPedId())
        playerRolling = false
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(300)
        if playerRolling and not IsPedInAnyVehicle(PlayerPedId(), false) then
            if not IsPedUsingScenario(PlayerPedId(), 'PROP_HUMAN_PARKING_METER') then
                TaskStartScenarioInPlace(PlayerPedId(), 'PROP_HUMAN_PARKING_METER', 0, true)
            end
        end
    end
end)

exports('ogkush_weed', function(data, slot)
    if exports.ox_inventory:GetItemCount('vrow') < 1 then return exports.core_function:Notify(cache.serverId, 6000, 'error', 'Bạn không có giấy cuốn để cuốn cần sa.') end 
    -- exports.ox_inventory:useItem(data, function(data) 
    local metadata
        local item = exports.ox_inventory:GetSlotWithItem('ogkush_weed')
		if data then
            if item.metadata.durability < 1 then return exports.core_function:SendErrorMessage(cache.serverId, 'Búp này ~r~đã hư~w~, không thể sử dụng để cuốn điếu.') end

            TriggerEvent('DrugCore:client:RollingWeed', 'ogkush_weed')
		end
	-- end)
end)

exports('haze_weed', function(data, slot)
    if exports.ox_inventory:GetItemCount('vrow') < 1 then return exports.core_function:Notify(cache.serverId, 6000, 'error', 'Bạn không có giấy cuốn để cuốn cần sa.') end 
    -- exports.ox_inventory:useItem(data, function(data) 
    local metadata
        local item = exports.ox_inventory:GetSlotWithItem('haze_weed')
		if data then
            if item.metadata.durability < 1 then return exports.core_function:SendErrorMessage(cache.serverId, 'Búp này ~r~đã hư~w~, không thể sử dụng để cuốn điếu.') end

            TriggerEvent('DrugCore:client:RollingWeed', 'haze_weed')
		end
	-- end)
end)

------------------------------ USE ------------------------------
exports('joint', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('DrugCore:client:UseJoint')
		end
	end)
end)

RegisterNetEvent('DrugCore:client:UseJoint', function()
    local addiction = GetPlayerAddiction(GetPlayerServerId(PlayerId()))
    
    for i, effect in pairs(Config.DrugEffect['weed']) do
        if effect.level == addiction then
            LocalPlayer.state:set('UsingWeed', effect.sec, true)
        end
    end
    
    SetPlayerUsed(1)
    SetDrugEffect()
    ExecuteCommand('e joint')
end)


Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if not LocalPlayer.state.isInjured and not LocalPlayer.state.isDead then
            if LocalPlayer.state.UsingWeed then
                if LocalPlayer.state.UsingWeed > 0 then
                    local useTime = LocalPlayer.state.UsingWeed
                    LocalPlayer.state:set('UsingWeed', useTime - 1, true)
        
                    local playerHealth = GetEntityHealth(PlayerPedId())
                    if playerHealth < GetEntityMaxHealth(PlayerPedId()) then
                        SetEntityHealth(PlayerPedId(), playerHealth + 1)
                    end
                end
            end
        end
    end
end)

exports('meth', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			TriggerEvent('DrugCore:client:UseMethamphetamine')
		end
	end)
end)

RegisterNetEvent('DrugCore:client:UseMethamphetamine', function()
    local addiction = GetPlayerAddiction()

    for i, effect in pairs(Config.DrugEffect['methamphetamine']) do
        if effect.level == addiction then
            LocalPlayer.state:set('UsingMethamphetamine', effect.sec, true)
        end
    end

    SetPlayerUsed(1)
    -- SetDrugEffect()
    TriggerEvent('vDrug:client:SetDrugEffect')
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if not LocalPlayer.state.isInjured and not LocalPlayer.state.isDead then

            if LocalPlayer.state.UsingMethamphetamine then
                if LocalPlayer.state.UsingMethamphetamine > 0 then
                    local useTime = LocalPlayer.state.UsingMethamphetamine
                    LocalPlayer.state:set('UsingMethamphetamine', useTime - 1, true)

                    local playerArmour = GetPedArmour(PlayerPedId())
                    if playerArmour < 60 then
                        -- SetPedArmour(PlayerPedId(), playerArmour + 1)
                        if GetConvar('fiveguard_enable', 'true') == 'true' then
                            exports["fiveguard"]:ExecuteServerEvent("DrugCore:server:SetEntityArmour", PedToNet(PlayerPedId()), playerArmour + 1)
                        else TriggerServerEvent("DrugCore:server:SetEntityArmour", ObjToNet(PlayerPedId()), playerArmour + 1)
                        end
                    end
                end
            end
        end
    end
end)