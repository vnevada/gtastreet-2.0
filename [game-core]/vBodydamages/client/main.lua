if Config.Option.Bodydamages then
    Citizen.CreateThread(function()
        while true do
            local Sleep = 10000
            local IsLoaded = ESX.IsPlayerLoaded()
            if IsLoaded then
                SetPedSuffersCriticalHits(PlayerPedId(), false)
                for WeaponName, Value in pairs(Config.WeaponDefault) do
                    SetWeaponDamageModifier(WeaponName, Value)
                end
                for WeaponName, Value in pairs(Config.WeaponAddon) do
                    SetWeaponDamageModifier(WeaponName, Value)
                end
                Sleep = 50
            end
            Citizen.Wait(Sleep)
        end
    end)

    if Config.Bodydamages.Enable then
        TriggerEvent('chat:addSuggestion', '/damages', 'Kiểm tra cơ thể người chơi khác', {
            { name="playerId", help="Nhập ID của người chơi" },
        })
        RegisterCommand(Config.Bodydamages.Command, function(source, args)
            local serverId, pOnline = tonumber(args[1]), false
            if Client.Function.HasResource(Config.Lib) then
                if Config.Lib == 'ox_lib' then
                    local players = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 20, true)

                    for _, pData in pairs(players) do
                        if GetPlayerServerId(pData.id) == serverId then
                            pOnline = true
                            ShowPlayerDamages(serverId)
                        end
                    end

                    if not pOnline then return Notify(6000, 'error', 'Người chơi không tồn tại.') end
                    
                elseif Config.Lib == 'esx' then
                    local players = ESX.Game.GetPlayers()
                    for _, playerId in pairs(players) do
                        if GetPlayerServerId(playerId) == serverId then
                            pOnline = true
                            local pCoords = GetEntityCoords(PlayerPedId())
                            local tCoords = GetEntityCoords(GetPlayerPed(playerId))
                            local distance = #(pCoords - tCoords) 
                            if distance < 20 then
                                ShowPlayerDamages(serverId)
                            else
                                Notify(6000, 'error', 'Bạn không ở gần người chơi này.')
                            end
                        end
                    end
                    if not pOnline then return Notify(6000, 'error', 'Người chơi không tồn tại.') end
                end
            end
        end)
    end
end

if Config.Option.HelpUp then
    -- RegisterCommand(Config.HelpUp.Command, function(source)
    -- end)
end

-- RegisterCommand('ar', function(source)
--     SetPedArmour(PlayerPedId(), 100)
-- end)


AddEventHandler('gameEventTriggered', function (name, args)
    if name == 'CEventNetworkEntityDamage' then
        local hit, bone = GetPedLastDamageBone(args[1])
        local victim = GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[1]))
        local health = GetEntityHealth(args[1])
        local maxHealth = GetEntityMaxHealth(args[1])
        local armour = GetPedArmour(args[1])


        -- if args[7] == `WEAPON_RAMMED_BY_CAR` then
        --     health = GetEntityHealth(PlayerPedId()) - 10
        --     if maxHealth == 200 then
        --         if health > 115 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
        --         if health < 115 then SetEntityHealth(PlayerPedId(), 120) end
        --     else
        --         if health > 15 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
        --         if health < 15 then SetEntityHealth(PlayerPedId(), 20) end
        --     end
        --     TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])) or 0, `WEAPON_RAMMED_BY_CAR`, 'thân', '10.0')
        --     return
        -- elseif args[7] == `WEAPON_FALL` then
        --     health = health - 20
        --     if maxHealth == 200 then
        --         if health > 150 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
        --     else
        --         if health > 50 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
        --     end

        --     TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])) or 0, `WEAPON_FALL`, 'chân', 'Nghiêm trọng')
        --     return
        -- end

        for BoneText, Bones in pairs(Config.Bodypart) do
            for num, boneId in pairs(Bones) do
                if boneId == bone then
                    if GetPlayerServerId(PlayerId()) == victim then
                        local weaponHash = GetSelectedPedWeapon(GetPlayerPed(NetworkGetPlayerIndexFromPed(args[2])))
                        local damage = Client.Function.GetDamageFromHash(tonumber(weaponHash), BoneText)

                        -- if BoneText == 'head' then return SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId())) end

                        -- if Player(victim).state.isDead == true then
                        --     local player, Coords = lib.getClosestPlayer(GetEntityCoords(args[1]), 30)
                        --     if player and player ~= -1 and player ~= 0 then
                        --         TriggerServerEvent('vBodydamages:server:SetPlayerDamages', tonumber(weaponHash), bone, 'đã chết')
                        --         return exports.core_function:Notify(GetPlayerServerId(player), 5000, 'error', 'Người chơi đã chết!', 'Người chơi này đã chết, bạn không nên tấn công & gây sát thương lên họ.')
                        --     end
                        -- end
                        -- if LocalPlayer.state.Zombie then
                        --     if LocalPlayer.state.Zombie.Status then
                        --         if LocalPlayer.state.Zombie.Boss then
                        --             damage = math.floor(damage - ((damage * 55) / 1000))
                        --         else
                        --             damage = math.floor(damage - ((damage * 55) / 100))
                        --         end
                        --     end
                        -- end
                        -- print(damage)

                        -- local vHealth = GetEntityHealth(PlayerPedId())

                        if LocalPlayer.state.reduceDamage ~= nil then
                            if LocalPlayer.state.reduceDamage > 0 then
                                damage = math.floor(damage - ((damage * LocalPlayer.state.reduceDamage) / 100))
                            end
                        end

                        if Config.Option.Debug then
                            local Content = ('Damage: %s - Health: %s - Health when damage: %s'):format(damage, health, health - damage)
                            -- Client.Function.Debug(Content)
                        end

                        health = GetEntityHealth(PlayerPedId()) - damage

                        TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])), tonumber(weaponHash), bone, damage .. '.0')

                        if GetPedArmour(PlayerPedId()) > 0 then
                            if BoneText == 'torso' then
                                health = GetEntityHealth(PlayerPedId()) - (damage/3)
                                if GetPedArmour(PlayerPedId()) > 60 then
                                    health = GetEntityHealth(PlayerPedId()) - (damage/5)
                                end
                                SetPedArmour(PlayerPedId(), GetPedArmour(PlayerPedId()) - damage)
                                SetEntityHealth(PlayerPedId(), math.floor(health))
                            else
                                health = GetEntityHealth(PlayerPedId()) - damage
                                SetEntityHealth(PlayerPedId(), tonumber(health))
                            end
                        else
                            health = GetEntityHealth(PlayerPedId()) - damage
                            SetEntityHealth(PlayerPedId(), tonumber(health))
                        end
                    end
                end
            end
        end
    end
end)


-- AddEventHandler('gameEventTriggered', function(name, args)
--     if name ~= 'CEventNetworkEntityDamage' then return end

--     local victimPed = args[1]
--     local attackerPed = args[2]

--     if not DoesEntityExist(attackerPed) or not DoesEntityExist(victimPed) then return end

--     local victimId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(victimPed))
--     local attackerId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(attackerPed))

--     if victimId ~= GetPlayerServerId(PlayerId()) then return end

--     local bone = GetPedLastDamageBone(victimPed) or 0
--     local weaponHash = 0
--     if attackerPed and attackerPed ~= 0 then
--         weaponHash = GetSelectedPedWeapon(attackerPed)
--     end

--     local victimCoords = GetEntityCoords(victimPed)
--     local attackerCoords = GetEntityCoords(attackerPed)
--     local dist = #(victimCoords - attackerCoords)


--     TriggerServerEvent('vBodydamages:server:applyDamage', victimId, attackerId, weaponHash, bone, dist)
-- end)

RegisterNetEvent('vBodydamages:receiveDamage')
AddEventHandler('vBodydamages:receiveDamage', function(damage, bodyPart, attackerId, weaponHash)
    local ped = PlayerPedId()
    local health = GetEntityHealth(ped)

    -- Armor reduction for torso
    if bodyPart == 'torso' then
        local armor = GetPedArmour(ped)
        if armor > 0 then
            local reducedDamage = damage / 3
            if armor > 60 then
                reducedDamage = damage / 5
            end
            SetPedArmour(ped, math.max(armor - damage, 0))
            damage = reducedDamage
        end
    end

    SetEntityHealth(ped, math.floor(health - damage))

    print(('[Damage Applied] %s dmg to %s on %s from weapon %s')
        :format(damage, GetPlayerServerId(PlayerId()), bodyPart, weaponHash))
end)
