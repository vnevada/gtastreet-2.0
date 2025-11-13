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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            ExecuteCommand('e coffee')
            if exports.vProgressbar:progressBar({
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
exports('zestaorange', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            ExecuteCommand('e coffee')
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang uống Nước Cam Zesta',
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 20)
                ExecuteCommand('e coffee')
            else end
        end
    end)
end)

exports('usingDonus', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
exports('milktea', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang uống sữa',
                anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
                prop = { model = 'prop_cs_milk_01', pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 10)
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 20)
            else end
        end
    end)
end)
exports('hacao', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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

exports('tacobeef', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 45)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -20)
            else end
        end
    end)
end)
exports('burgerchicken', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 40)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -20)
            else end
        end
    end)
end)
exports('hotdogtaco', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 20)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -10)
            else end
        end
    end)
end)
exports('pizzacapricciosa', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -20)
            else end
        end
    end)
end)
exports('donut2', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 20)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -10)
            else end
        end
    end)
end)
exports('burrito', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 50)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -30)
            else end
        end
    end)
end)
exports('chickensalad', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 80)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -70)
            else end
        end
    end)
end)

exports('spaghettimeat', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 60)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -50)
            else end
        end
    end)
end)

exports('grilledsalmon', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 70)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -50)
            else end
        end
    end)
end)

exports('sweet_beef', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 90)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -90)
            else end
        end
    end)
end)

exports('steak', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 90)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -100)
            else end
        end
    end)
end)
exports('orange_chicken', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'prop_food_burg1', pos = vec3(0.13, 0.05, 0.02), rot = vec3(-50.0, 16.0, 60.0) },
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 100)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -90)
            else end
        end
    end)
end)

exports('tieulongbao', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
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

---------------------------------- test đồ ăn mới ------------
exports('doritos_coolranch', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_doritos_coolranch', bone = 57005,  pos = vec3(0.165000, 0.075000, -0.060000), rot = vec3(-66.722038, 0.000000, -10.967999)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('trollired', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_trolli_fruitpunch', bone = 57005,  pos = vec3(0.165000, 0.075000, -0.060000), rot = vec3(-66.722038, 0.000000, -10.967999)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('trolliblue', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_trolli', bone = 57005,  pos = vec3(0.165000, 0.075000, -0.060000), rot = vec3(-66.722038, 0.000000, -10.967999)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)

exports('jif', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_jif', bone = 57005,  pos = vec3(0.130000, 0.030000, -0.030000), rot = vec3(-65.710037, 74.235046, 20.380001)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)

exports('prignles_og', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_prignles_og', bone = 57005,  pos = vec3(0.110000, -0.030000, -0.060000), rot = vec3(-73.048035, 0.000000, -20.558001)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('sweettarts', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_sweettarts', bone = 57005,  pos = vec3(0.130000, 0.030000, -0.040000), rot = vec3(-107.672058, 0.000000, -109.282059)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('sweedishfish', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_sweedishfish', bone = 57005,  pos = vec3(0.165000, 0.075000, -0.060000), rot = vec3(-66.722038, 0.000000, -10.967999)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('whoppers', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_whoppers', bone = 57005,  pos = vec3(0.130000, 0.030000, -0.040000), rot = vec3(-107.672058, 0.000000, -109.282059)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('ferrero', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'brum_ferrero', bone = 57005,  pos = vec3(0.140000, 0.060000, 0.010000), rot = vec3(-133.640076, -3.246000, -425.226257)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('gummy', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'fractalcanfood@animation', clip = 'canfood_clip' },
                prop = { model = 'brum_nerdsgummyclustersrainbow', bone = 57005,  pos = vec3(0.130000, 0.030000, -0.030000), rot = vec3(-103.344055, -4.328000, -462.014282)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('milkduds', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'brum_milkduds', bone = 57005,  pos = vec3(0.120000, 0.070000, 0.020000), rot = vec3(18.393999, -85.478043, -80.068039)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('hottamales', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'brum_hottamales', bone = 57005,  pos = vec3(0.110000, 0.050000, 0.020000), rot = vec3(-15.364004, 55.365005, 39.618996)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('gobstopper', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'brum_gobstopper', bone = 57005,  pos = vec3(0.130000, 0.000000, 0.000000), rot = vec3(-182.714066, 44.204998, 47.152000)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
            else end
        end
    end)
end)
exports('dots', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            if exports.vProgressbar:progressBar({
                duration = 2500,
                label = 'Đang ăn bánh',
                anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
                prop = { model = 'brum_dots', bone = 57005,  pos = vec3(0.130000, 0.000000, 0.000000), rot = vec3(-182.714066, 44.204998, 47.152000)},
                useWhileDead = false,
                canCancel = true,
            }) then
                TriggerEvent('PlayerStats:client:UpdatePlayerHunger', GetPlayerServerId(PlayerId()), 30)
                TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), -4)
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