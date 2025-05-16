local v = exports.core_function

RegisterNetEvent('PlayerStatus:client:UpdateStateBag', function(hunger, thirst, name)
    LocalPlayer.state:set('Hunger', hunger, true)
    LocalPlayer.state:set('Thirst', thirst, true)
    LocalPlayer.state:set('playerName', name, true)
end)

RegisterNetEvent('PlayerStatus:client:GetSource', function(playerId)
    TriggerServerEvent('PlayerStatus:server:UpdateSource', playerId, LocalPlayer.state.Hunger, LocalPlayer.state.Thirst)
end)

CreateThread(function()
    while true do
        local Sleep = 130000
        if LocalPlayer.state.Starving then
            Sleep = Sleep + 60000
        end
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if LocalPlayer.state.onAppearance == 0 or not LocalPlayer.state.onAppearance then
                if not LocalPlayer.state.isAFK and not LocalPlayer.state.UsingHeroine then
                    if LocalPlayer.state.Hunger then
                        if LocalPlayer.state.Hunger > 0 then
                            hunger = LocalPlayer.state.Hunger
                            LocalPlayer.state:set('Hunger', hunger - 1, true)
                        end
                    end
                end 
            end
        end
        Wait(Sleep)
    end
end)

CreateThread(function()
    while true do
        local Sleep = 120000
        if LocalPlayer.state.Starving then
            Sleep = Sleep + 60000
        end
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if LocalPlayer.state.onAppearance == 0 or not LocalPlayer.state.onAppearance then
                if not LocalPlayer.state.isAFK and not LocalPlayer.state.UsingHeroine then
                    if LocalPlayer.state.Thirst then
                        if LocalPlayer.state.Thirst > 0 then
                            thirst = LocalPlayer.state.Thirst
                            LocalPlayer.state:set('Thirst', thirst - 1, true)
                        end 
                    end
                end 
            end
        end
        Wait(Sleep)
    end
end)

CreateThread(function()
    while true do
        Wait(10000)
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if not LocalPlayer.state.isAFK and not LocalPlayer.state.Starving and not LocalPlayer.state.UsingHeroine then
                if LocalPlayer.state.Hunger <= 0 or LocalPlayer.state.Thirst <= 0 then
                    if GetEntityHealth(PlayerPedId()) > (GetEntityMaxHealth(PlayerPedId()) - 80) then
                        SetEntityHealth(PlayerPedId(), GetEntityHealth(PlayerPedId()) - 1)
                    end
                end  
            end
        end
    end
end)

RegisterNetEvent('PlayerStats:client:UpdatePlayerHunger', function(source, value)
    Hunger = LocalPlayer.state.Hunger
    if (Hunger + value) > 100 then
        LocalPlayer.state:set('Hunger', 100, true)
    else
        LocalPlayer.state:set('Hunger', Hunger + value, true)
    end
end)

RegisterNetEvent('PlayerStats:client:UpdatePlayerThirsty', function(source, value)
    thirst = LocalPlayer.state.Thirst
    if (thirst + value) > 100 then
        LocalPlayer.state:set('Thirst', 100, true)
    else
        LocalPlayer.state:set('Thirst', thirst + value, true)
    end
end)

exports('usingCola', function(data, slot)
    -- -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang uống nước',
                anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
                prop = { model = 'prop_ecola_can', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },    
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 20)
            else end
		end
	end)
end)

exports('usingWater', function(data, slot)
    -- -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang uống nước',
                anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
                prop = { model = 'prop_ld_flow_bottle', pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 10)
            else end
		end
	end)
end)

exports('usingBurger', function(data, slot)
    print(json.encode(data))
    for i, v in pairs(data) do
        print(i, json.encode(v))
    end
    -- -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_cs_burger_01', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 13)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('usingCoffee', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
            ExecuteCommand('e coffee')
			if lib.progressBar({
				duration = 2500,
				label = 'Đang uống Coffee',
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 15)
                ExecuteCommand('e coffee')
            else end
		end
	end)
end)

exports('usingDonus', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_cs_burger_01', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 20)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -2)
            else end
		end
	end)
end)

exports('usingLeningrad', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh cuốn...',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_bs_burger2', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 35)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -5)
            else end
		end
	end)
end)

exports('usingCahoikemtrung', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn...',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)


exports('onigiri', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('dabao', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn đá bào',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 5)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 15)
            else end
		end
	end)
end)



exports('bread', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_bs_burger2', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 23)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -5)
            else end
		end
	end)
end)

exports('breadmeat', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_bs_burger2', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 35)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -5)
            else end
		end
	end)
end)

exports('hotdog', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_cs_hotdog_01', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 25)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('sandwich', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_sandwich_01', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 25)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -5)
            else end
		end
	end)
end)

exports('milkbox', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang uống sữa',
                anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
                prop = { model = 'prop_cs_milk_01', pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 13)
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 8)
            else end
		end
	end)
end)

exports('hacao', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('tieulongbao', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('suicao', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
		end
	end)
end)

exports('mily', function(data, slot)
    -- if data.durability < 1 then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Vật phẩm đã hết hạn sử dụng.', '') end
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if lib.progressBar({
				duration = 2500,
				label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
				useWhileDead = false,
				canCancel = true,
			}) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 25)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 5)
            else end
		end
	end)
end)



local usingBandage = 0
local healing = 0

RegisterNetEvent('PlayerStats:client:PlayerUsingBandage', function(value, data)
    local playerId = GetPlayerServerId(PlayerId())

    if data.flag then healing = data.flag end
    if data.money then
        if exports.ox_inventory:GetItemCount('money') < data.money then return v:SendErrorMessage(playerId, 'Bạn ~r~không có đủ tiền~w~ để hồi phục sức khỏe.') end
        v:FinePlayerCash(playerId, tonumber(data.money))
    end

    usingBandage = value or 50

    if data.flag == 'bandage' then
        ExecuteCommand('ame dang su dung Bandage.')
    end

end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            local playerId = GetPlayerServerId(PlayerId())
            local health = GetEntityHealth(PlayerPedId())
            if usingBandage > 0 then
                usingBandage = usingBandage - 1
                if healing == 'hospitalHealing' then
                    if health < (GetEntityMaxHealth(PlayerPedId()) - 40) then
                        if health + 3 > 160 then
                            SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()) - 40)
                        else
                            SetEntityHealth(PlayerPedId(), health + 3)
                        end
                    else
                        usingBandage = 0
                        hospitalHealing = false
                    end
                elseif healing == 'bandage' then
                    if health < (GetEntityMaxHealth(PlayerPedId()) - 50) then
                        if health + 3 > 150 then
                            SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()) - 50)
                        else
                            SetEntityHealth(PlayerPedId(), health + 1)
                        end
                    else
                        usingBandage = 0
                    end
                end
            end
        end
    end
end)