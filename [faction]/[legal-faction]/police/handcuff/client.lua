local v = exports.core_function

RegisterNetEvent('handcuff:client:SCM', function(playerId, msg)
    v:SendClientMessage(playerId, 255, 255, 255,  msg)
end)

function GetPlayerClosetPlayer(playerId, distance)
    local player = ESX.Game.GetPlayers()
    for i = 1, #player do
        if GetPlayerServerId(player[i]) == playerId then
            local targetPed = GetPlayerPed(player[i])
            local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
            local dist      = #(GetEntityCoords(targetPed) - GetEntityCoords(playerPed))
            if dist < distance then
                GetPlayerServerId(player[i])
                break
            end
        end
    end
end

RegisterNetEvent('handcuff:client:SetPlayerHandCuff', function(targetId, state)
    if state == 'cuff' then
        LocalPlayer.state:set('handCuff', true, true)
        SetEnableHandcuffs(PlayerPedId(), true)
        if GetEntityModel(ped) == femaleHash then -- mp female
            SetPedComponentVariation(ped, 7, 25, 0, 0)
        elseif GetEntityModel(ped) == maleHash then -- mp male
            SetPedComponentVariation(ped, 7, 41, 0, 0)
        end
        TriggerServerEvent('InteractSound:server:PlayWithinDistance', GetEntityCoords(PlayerPedId()), 3, 'handcuff', 0.4)

        while LocalPlayer.state.handCuff do
            SetPedStealthMovement(PlayerPedId(), true, "")
            DisableControlAction(0,288,true) -- disable Z
            DisableControlAction(0,289,true) -- disable Z
            DisableControlAction(0,20,true) -- disable Z
            DisableControlAction(0,11,true) -- disable sprint
            DisableControlAction(0,22,true) -- disable Jump
            DisableControlAction(0,24,true) -- disable attack
            DisableControlAction(0,25,true) -- disable aim
            DisableControlAction(0,47,true) -- disable weapon
            DisableControlAction(0,58,true) -- disable weapon
            DisableControlAction(0,263,true) -- disable melee
            DisableControlAction(0,264,true) -- disable melee
            DisableControlAction(0,257,true) -- disable melee
            DisableControlAction(0,140,true) -- disable melee
            DisableControlAction(0,141,true) -- disable melee
            DisableControlAction(0,142,true) -- disable melee
            DisableControlAction(0,143,true) -- disable melee
            DisableControlAction(0,75,true) -- disable exit vehicle
            DisableControlAction(27,75,true) -- disable exit vehicle
            Citizen.Wait(5)
        end

    elseif state == 'uncuff' then
        LocalPlayer.state:set('handCuff', false, true)
        SetEnableHandcuffs(PlayerPedId(), false)
        TriggerServerEvent('InteractSound:server:PlayWithinDistance', GetEntityCoords(PlayerPedId()), 3, 'handcuff', 0.4)
    end
end)

function GetPlayerInDirection(playerPed, dist)
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
    local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
	local a, b, c, d, results = GetRaycastResult(rayHandle)
    local player = ESX.Game.GetPlayers()
    for i = 1, #player do
        if GetPlayerPed(player[i]) == results then
            return GetPlayerServerId(player[i])
        end
    end
end

RegisterCommand('handcuff', function(source)
    if LocalPlayer.state.factionCategory == 'police' then
        local playerPed = PlayerPedId()
        local targetId, closestDistance = ESX.Game.GetClosestPlayer(GetEntityCoords(playerPed))

        if closestDistance < 5 then
            if targetId ~= -1 then
                TriggerServerEvent('handcuff:server:debug', GetPlayerServerId(PlayerId()), GetPlayerServerId(targetId))
            end
        end
    end
end)


local dict = "mp_arresting"
local anim = "idle"
local flags = 49

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000   
        if LocalPlayer.state.handCuff and not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 3) then
            Sleep = 1000
            RequestAnimDict('mp_arresting')
            while not HasAnimDictLoaded('mp_arresting') do  Citizen.Wait(1) end

            TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8, -1, flags, 0, 0, 0, 0)
        elseif not LocalPlayer.state.handCuff and IsEntityPlayingAnim(PlayerPedId(), dict, anim, 3) then
            ClearPedTasksImmediately(PlayerPedId())
        end
        Citizen.Wait(Sleep)
    end
end)

-- Citizen.CreateThread(function() 
--     while true do
--         local Sleep = 5000
--         if LocalPlayer.state.handCuff then
--             SetPedStealthMovement(PlayerPedId(), true, "")
--             DisableControlAction(0,288,true) -- disable Z
--             DisableControlAction(0,289,true) -- disable Z
--             DisableControlAction(0,20,true) -- disable Z
--             DisableControlAction(0,11,true) -- disable sprint
--             DisableControlAction(0,22,true) -- disable Jump
--             DisableControlAction(0,24,true) -- disable attack
--             DisableControlAction(0,25,true) -- disable aim
--             DisableControlAction(0,47,true) -- disable weapon
--             DisableControlAction(0,58,true) -- disable weapon
--             DisableControlAction(0,263,true) -- disable melee
--             DisableControlAction(0,264,true) -- disable melee
--             DisableControlAction(0,257,true) -- disable melee
--             DisableControlAction(0,140,true) -- disable melee
--             DisableControlAction(0,141,true) -- disable melee
--             DisableControlAction(0,142,true) -- disable melee
--             DisableControlAction(0,143,true) -- disable melee
--             DisableControlAction(0,75,true) -- disable exit vehicle
--             DisableControlAction(27,75,true) -- disable exit vehicle
--             Sleep = 5
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)