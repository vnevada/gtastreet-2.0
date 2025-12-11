-- if Config.Option.Bodydamages then
-- 	Citizen.CreateThread(function()
-- 		while true do
-- 			local Sleep = 10000
-- 			local IsLoaded = ESX.IsPlayerLoaded()
-- 			if IsLoaded then
-- 				SetPedSuffersCriticalHits(PlayerPedId(), false)
-- 				for WeaponName, Value in pairs(Config.WeaponDefault) do
-- 					SetWeaponDamageModifier(WeaponName, Value)
-- 				end
-- 				for WeaponName, Value in pairs(Config.WeaponAddon) do
-- 					SetWeaponDamageModifier(WeaponName, Value)
-- 				end
-- 				Sleep = 1000
-- 			end
-- 			Citizen.Wait(Sleep)
-- 		end
-- 	end)

-- 	if Config.Bodydamages.Enable then
-- 		TriggerEvent('chat:addSuggestion', '/damages', 'Kiểm tra cơ thể người chơi khác', {
-- 			{ name="playerId", help="Nhập ID của người chơi" },
-- 		})
-- 		RegisterCommand(Config.Bodydamages.Command, function(source, args)
-- 			local serverId, pOnline = tonumber(args[1]), false
-- 			if Client.Function.HasResource(Config.Lib) then
-- 				if Config.Lib == 'ox_lib' then
-- 					local players = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 20, true)

-- 					for _, pData in pairs(players) do
-- 						if GetPlayerServerId(pData.id) == serverId then
-- 							pOnline = true
-- 							ShowPlayerDamages(serverId)
-- 						end
-- 					end

-- 					if not pOnline then return Notify(6000, 'error', 'Người chơi không tồn tại.') end
					
-- 				elseif Config.Lib == 'esx' then
-- 					local players = ESX.Game.GetPlayers()
-- 					for _, playerId in pairs(players) do
-- 						if GetPlayerServerId(playerId) == serverId then
-- 							pOnline = true
-- 							local pCoords = GetEntityCoords(PlayerPedId())
-- 							local tCoords = GetEntityCoords(GetPlayerPed(playerId))
-- 							local distance = #(pCoords - tCoords) 
-- 							if distance < 20 then
-- 								ShowPlayerDamages(serverId)
-- 							else
-- 								Notify(6000, 'error', 'Bạn không ở gần người chơi này.')
-- 							end
-- 						end
-- 					end
-- 					if not pOnline then return Notify(6000, 'error', 'Người chơi không tồn tại.') end
-- 				end
-- 			end
-- 		end)
-- 	end
-- end

if Config.Option.HelpUp then
	-- RegisterCommand(Config.HelpUp.Command, function(source)
	-- end)
end

-- RegisterCommand('ar', function(source)
--     SetPedArmour(PlayerPedId(), 100)
-- end)


-- AddEventHandler('gameEventTriggered', function (name, args)
-- 	if name == 'CEventNetworkEntityDamage' then
-- 		local hit, bone = GetPedLastDamageBone(args[1])
-- 		local victim = GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[1]))
-- 		local health = GetEntityHealth(args[1])
-- 		local maxHealth = GetEntityMaxHealth(args[1])
-- 		local armour = GetPedArmour(args[1])


-- 		-- if args[7] == `WEAPON_RAMMED_BY_CAR` then
-- 		--     health = GetEntityHealth(PlayerPedId()) - 10
-- 		--     if maxHealth == 200 then
-- 		--         if health > 115 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
-- 		--         if health < 115 then SetEntityHealth(PlayerPedId(), 120) end
-- 		--     else
-- 		--         if health > 15 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
-- 		--         if health < 15 then SetEntityHealth(PlayerPedId(), 20) end
-- 		--     end
-- 		--     TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])) or 0, `WEAPON_RAMMED_BY_CAR`, 'thân', '10.0')
-- 		--     return
-- 		-- elseif args[7] == `WEAPON_FALL` then
-- 		--     health = health - 20
-- 		--     if maxHealth == 200 then
-- 		--         if health > 150 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
-- 		--     else
-- 		--         if health > 50 then SetEntityHealth(PlayerPedId(), tonumber(health)) end
-- 		--     end

-- 		--     TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])) or 0, `WEAPON_FALL`, 'chân', 'Nghiêm trọng')
-- 		--     return
-- 		-- end

-- 		for BoneText, Bones in pairs(Config.Bodypart) do
-- 			for num, boneId in pairs(Bones) do
-- 				if boneId == bone then
-- 					if GetPlayerServerId(PlayerId()) == victim then
-- 						local weaponHash = GetSelectedPedWeapon(GetPlayerPed(NetworkGetPlayerIndexFromPed(args[2])))
-- 						local damage = Client.Function.GetDamageFromHash(tonumber(weaponHash), BoneText)

-- 						-- if BoneText == 'head' then return SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId())) end

-- 						-- if Player(victim).state.isDead == true then
-- 						--     local player, Coords = lib.getClosestPlayer(GetEntityCoords(args[1]), 30)
-- 						--     if player and player ~= -1 and player ~= 0 then
-- 						--         TriggerServerEvent('vBodydamages:server:SetPlayerDamages', tonumber(weaponHash), bone, 'đã chết')
-- 						--         return exports.core_function:Notify(GetPlayerServerId(player), 5000, 'error', 'Người chơi đã chết!', 'Người chơi này đã chết, bạn không nên tấn công & gây sát thương lên họ.')
-- 						--     end
-- 						-- end
-- 						-- if LocalPlayer.state.Zombie then
-- 						--     if LocalPlayer.state.Zombie.Status then
-- 						--         if LocalPlayer.state.Zombie.Boss then
-- 						--             damage = math.floor(damage - ((damage * 55) / 1000))
-- 						--         else
-- 						--             damage = math.floor(damage - ((damage * 55) / 100))
-- 						--         end
-- 						--     end
-- 						-- end
-- 						-- print(damage)

-- 						-- local vHealth = GetEntityHealth(PlayerPedId())

-- 						if LocalPlayer.state.reduceDamage ~= nil then
-- 							if LocalPlayer.state.reduceDamage > 0 then
-- 								damage = math.floor(damage - ((damage * LocalPlayer.state.reduceDamage) / 100))
-- 							end
-- 						end

-- 						if Config.Option.Debug then
-- 							local Content = ('Damage: %s - Health: %s - Health when damage: %s'):format(damage, health, health - damage)
-- 							-- Client.Function.Debug(Content)
-- 						end

-- 						health = GetEntityHealth(PlayerPedId()) - damage

-- 						TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2])), tonumber(weaponHash), bone, damage .. '.0')

-- 						if GetPedArmour(PlayerPedId()) > 0 then
-- 							if BoneText == 'torso' then
-- 								health = GetEntityHealth(PlayerPedId()) - (damage/3)
-- 								if GetPedArmour(PlayerPedId()) > 60 then
-- 									health = GetEntityHealth(PlayerPedId()) - (damage/5)
-- 								end
-- 								SetPedArmour(PlayerPedId(), GetPedArmour(PlayerPedId()) - damage)
-- 								SetEntityHealth(PlayerPedId(), math.floor(health))
-- 							else
-- 								health = GetEntityHealth(PlayerPedId()) - damage
-- 								SetEntityHealth(PlayerPedId(), tonumber(health))
-- 							end
-- 						else
-- 							health = GetEntityHealth(PlayerPedId()) - damage
-- 							SetEntityHealth(PlayerPedId(), tonumber(health))
-- 						end
-- 					end
-- 				end
-- 			end
-- 		end
-- 	end
-- end)




-- RegisterNetEvent('vBodydamages:receiveDamage')
-- AddEventHandler('vBodydamages:receiveDamage', function(damage, bone, attackerId, weaponHash, dist)
-- 	if Config.Option.Debug then
--     	print('Received Damage Event:', damage, bone, attackerId, weaponHash, dist)
-- 	end

--     local ped = PlayerPedId()
--     local health = GetEntityHealth(ped)
-- 	local armor  = GetPedArmour(ped)
--     local hasHelmet = false
-- 	local dmgApply = damage
-- 	local leftOverArmor = 0

-- 	local bodyPart
--     for partName, bones in pairs(Config.Bodypart) do
--         for _, boneId in pairs(bones) do
--             if boneId == bone then
--                 bodyPart = partName
--                 break
--             end
--         end
--         if bodyPart then break end
--     end
--     if not bodyPart then bodyPart = 'torso' end

--     if Config.ReduceDamage.Enable and bodyPart == 'torso' then
-- 		if Config.Option.Debug then print('Applying armor reduction for torso') end
        
-- 		if armor > 0 then
--             local reducedDamage = damage / Config.ReduceDamage.ArmourRateOnHit
--             if armor > 60 then
--                 reducedDamage = damage / Config.ReduceDamage.FreshArmourRateOnHit
--             end
			
-- 			if Config.Option.Debug then
-- 				print('current armour: ' ..armor.. 'Armor reduce amount: ', reducedDamage .. ' armour value after reduce: ' ..math.max(armor - reducedDamage, 0))
-- 			end

-- 			if reducedDamage - armor > 0 then
-- 				leftOverArmor = reducedDamage - armor
-- 				SetPedArmour(ped, 0, 0)
-- 				dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur + leftOverArmor
-- 			else
-- 				SetPedArmour(ped, math.floor(armor - reducedDamage, 0))
-- 				dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur
-- 			end
--         end
--     end

--     if Config.ReduceDamage.Enable and bodyPart == 'head' then
--         local helmet = GetPedPropIndex(ped, 0)
        
-- 		if Config.Option.Debug then print('Helmet index: ' ..helmet) end

--         for _, idx in ipairs(Config.ReduceDamage.Clothes.HelmetIndex) do
--             if helmet == idx then
--                 hasHelmet = true
--                 break
--             end
--         end

--         if hasHelmet then
--             if armor > 0 then
--                 local reducedDamage = damage / Config.ReduceDamage.HelmetRateOnHit
--                 if armor > 60 then
--                     reducedDamage = damage / Config.ReduceDamage.HelmetRateOnHit
--                 end

--                 if reducedDamage - armor > 0 then
-- 					leftOverArmor = reducedDamage - armor
-- 					SetPedArmour(ped, 0, 0)
-- 					dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur + leftOverArmor
-- 				else
-- 					SetPedArmour(ped, math.floor(armor - reducedDamage, 0))
-- 					dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur
-- 				end
--             end
--         end
--     end

--     SetEntityHealth(ped, math.floor(health - dmgApply))
-- 	TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(PlayerId()), attackerId, weaponHash, bone, dmgApply, dist)

    

-- 	if Config.Option.Debug then
-- 		local basedDamage = Config.WeaponDamages[weaponHash][bodyPart] or 0
-- 		print(('hasHelmet =%s, armor after dmg=%s'):format(tostring(hasHelmet), GetPedArmour(ped)))
-- 		print(('[Damage Applied] Base dmg %s apply Dmg %s to %s on %s from weapon %s')
--         	:format(basedDamage, dmgApply, GetPlayerServerId(PlayerId()), bodyPart, weaponHash))
-- 	end
-- end)








local BoneCache = {}
Citizen.CreateThread(function()
    for partName, bones in pairs(Config.Bodypart) do
        for _, boneId in pairs(bones) do
            BoneCache[boneId] = partName
        end
    end
end)

if Config.Option.Bodydamages then
    Citizen.CreateThread(function()
        while true do
            local Sleep = 5000
            local IsLoaded = ESX.IsPlayerLoaded()
            
            if IsLoaded then
                SetPedSuffersCriticalHits(PlayerPedId(), false)
                
                -- Apply modifiers
                for WeaponName, Value in pairs(Config.WeaponDefault) do
                    SetWeaponDamageModifier(WeaponName, Value)
                end
                for WeaponName, Value in pairs(Config.WeaponAddon) do
                    SetWeaponDamageModifier(WeaponName, Value)
                end
            else
                Sleep = 10000
            end
            Citizen.Wait(Sleep)
        end
    end)

    if Config.Bodydamages.Enable then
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


AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end

    local victimPed = args[1]
    local attackerPed = args[2]

    if not DoesEntityExist(attackerPed) or not DoesEntityExist(victimPed) then return end

    local victimId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(victimPed))
    local attackerId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(attackerPed))

    if victimId ~= GetPlayerServerId(PlayerId()) then return end

    local hit, bone = GetPedLastDamageBone(victimPed)

    local weaponHash = 0
    if attackerPed and attackerPed ~= 0 then
        weaponHash = GetSelectedPedWeapon(attackerPed)
    end

    local victimCoords = GetEntityCoords(victimPed)
    local attackerCoords = GetEntityCoords(attackerPed)
    local dist = #(victimCoords - attackerCoords)

    TriggerServerEvent('vBodydamages:applyDamage', victimId, attackerId, weaponHash, bone, dist)
end)

RegisterNetEvent('vBodydamages:receiveDamage')
AddEventHandler('vBodydamages:receiveDamage', function(damage, bone, attackerId, weaponHash, dist)
    
    local bodyPart = BoneCache[bone] or 'torso'

    local ped = PlayerPedId()
    local health = GetEntityHealth(ped)
    local armor  = GetPedArmour(ped)
    local hasHelmet = false
    local dmgApply = damage
    local leftOverArmor = 0

    if Config.ReduceDamage.Enable and bodyPart == 'torso' then
        if armor > 0 then
            local reducedDamage = damage / Config.ReduceDamage.ArmourRateOnHit
            if armor > 60 then
                reducedDamage = damage / Config.ReduceDamage.FreshArmourRateOnHit
            end
            
            if reducedDamage - armor > 0 then
                leftOverArmor = reducedDamage - armor
                SetPedArmour(ped, 0)
                dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur + leftOverArmor
            else
                SetPedArmour(ped, math.floor(armor - reducedDamage))
                dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur
            end
        end
    end

    if Config.ReduceDamage.Enable and bodyPart == 'head' then
        local helmet = GetPedPropIndex(ped, 0)

        for _, idx in ipairs(Config.ReduceDamage.Clothes.HelmetIndex) do
            if helmet == idx then
                hasHelmet = true
                break
            end
        end

        if hasHelmet then
            if armor > 0 then
                local reducedDamage = damage / Config.ReduceDamage.HelmetRateOnHit
                if armor > 60 then
                    reducedDamage = damage / Config.ReduceDamage.HelmetRateOnHit -- Note: Check if you meant FreshHelmetRateOnHit here in your config logic
                end

                if reducedDamage - armor > 0 then
                    leftOverArmor = reducedDamage - armor
                    SetPedArmour(ped, 0)
                    dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur + leftOverArmor
                else
                    SetPedArmour(ped, math.floor(armor - reducedDamage))
                    dmgApply = damage * Config.ReduceDamage.HealthRateOnHitArmouur
                end
            end
        end
    end


    SetEntityHealth(ped, math.floor(health - dmgApply))
    
    TriggerServerEvent('vBodydamages:server:SetPlayerDamages', GetPlayerServerId(PlayerId()), attackerId, weaponHash, bone, dmgApply, dist)

    if Config.Option.Debug then
        local basedDamage = Config.WeaponDamages[weaponHash] and Config.WeaponDamages[weaponHash][bodyPart] or 0
        print(('DEBUG: Part: %s | BaseDmg: %s | ApplyDmg: %s'):format(bodyPart, basedDamage, dmgApply))
    end
end)