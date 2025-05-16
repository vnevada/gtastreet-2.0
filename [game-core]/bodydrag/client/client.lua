function GetClosestPlayer()
    local players = GetPlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local ply = PlayerPedId()
    local plyCoords = GetEntityCoords(ply)
	--
    for index,value in ipairs(players) do
        local target = GetPlayerPed(value)
        if(target ~= ply) then
            local targetCoords = GetEntityCoords(GetPlayerPed(value), 0)
            local distance = GetDistanceBetweenCoords(targetCoords['x'], targetCoords['y'], targetCoords['z'], plyCoords['x'], plyCoords['y'], plyCoords['z'], true)
			print(target)
            if Config.ShowDistance > distance and IsPedDeadOrDying(target, 0) then
                closestPlayer = value
				break
            end
        end
    end
	--
    return closestPlayer
end

local Drag = {
	status 		= false,
	dragging 	= nil,
	anim		= false,
}

RegisterCommand('drag', function(source)
	local playerCoords = PlayerPedId()

	for i, player in pairs(ESX.Game.GetPlayers()) do
		if not IsPedDeadOrDying(playerCoords) and not Drag.status then
			local serverId 		= GetPlayerServerId(player)
			local playerCoords	= GetEntityCoords(playerCoords)
			local targetPed 	= GetPlayerPed(player)
			local targetCoords 	= GetEntityCoords(targetPed)

			if GetDistanceBetweenCoords(targetCoords, playerCoords, true) <= 10.0 then
				if IsPedDeadOrDying(targetCoords, 0) then
					if Player(serverId).state.Helpup or Player(serverId).state.Injured or Player(serverId).state.Dead then
						
						SetEntityInvincible(targetPed, true)
						if GetDistanceBetweenCoords(targetCoords, playerCoords, true) <= 3.0 then
							Drag.status = true
							Drag.dragging = GetPlayerServerId(player)
							--
							RequestAnimDict('combat@drag_ped@')
							while not HasAnimDictLoaded('combat@drag_ped@') do
								RequestAnimDict('combat@drag_ped@')
								Wait(0)
							end
							--
							local duration = 5700
							TaskPlayAnim(PlayerPedId(), 'combat@drag_ped@', 'injured_pickup_back_plyr', 2.0, 2.0, duration, 1, 0, false, false, false)
							TriggerServerEvent('bodydrag:server:attach', GetPlayerServerId(player))
							Citizen.Wait(duration)
							Drag.anim = true
							TaskPlayAnim(PlayerPedId(), 'combat@drag_ped@', 'injured_drag_plyr', 2.0, 2.0, -1, 1, 0, false, false, false)
						end
					end
				end
			end
		end
	end
end)

Citizen.CreateThread(function()
	local sleep = 5000
	while true do
		if Drag.status and Drag.anim then
			local playerPed = PlayerPedId()
			sleep = 4
			if IsControlPressed(0, 30) then
				SetEntityHeading(playerPed, GetEntityHeading(playerPed)+0.5)
			elseif IsControlPressed(0, 34) then
				SetEntityHeading(playerPed, GetEntityHeading(playerPed)-0.5)
			end
			if IsControlJustPressed(0, 47) then
				Drag.status = false
				Drag.anim = false
				RequestAnimDict('combat@drag_ped@')
				TaskPlayAnim(playerPed, 'combat@drag_ped@', 'injured_putdown_plyr', 2.0, 2.0, 5500, 1, 0, false, false, false)
				TriggerServerEvent('bodydrag:server:deattach', Drag.dragging)
				Drag.dragging = nil
			end
		else
			sleep = 1000
		end
		Citizen.Wait(sleep)
	end
end)

RegisterNetEvent('bodydrag:client:attach')
AddEventHandler('bodydrag:client:attach', function(who)
	local p1 = PlayerPedId()
	local p2 = GetPlayerPed(GetPlayerFromServerId(who))
	local coords = GetEntityCoords(p1)
	local coords2 = GetEntityCoords(p2)
	SetEntityCoordsNoOffset(p1, coords.x, coords.y, coords.z, false, false, false, true)
    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, GetEntityHeading(p2), true, false)
	SetEntityHeading(p1, GetEntityHeading(p2))
	SetEntityHealth(p1, GetPedMaxHealth(p1))
	
	AttachEntityToEntity(p1, p2, 11816, 0.0, 0.5, 0.0, GetEntityRotation(coords2), false, false, true, false, 2, false)
	LocalPlayer.state:set('isDrag', true, true)
	RequestAnimDict('combat@drag_ped@')
	while not HasAnimDictLoaded('combat@drag_ped@') do
		RequestAnimDict('combat@drag_ped@')
		Wait(0)
	end
	TaskPlayAnim(p1, 'combat@drag_ped@', 'injured_pickup_back_ped', 2.0, 2.0, -1, 1, 0, false, false, false)
	--TriggerEvent('playerSpawned', coords.x, coords.y, coords.z)
	Citizen.Wait(5700)
	TaskPlayAnim(p1, 'combat@drag_ped@', 'injured_drag_ped', 2.0, 2.0, -1, 1, 0, false, false, false)
	TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
end)

RegisterNetEvent('bodydrag:client:deattach')
AddEventHandler('bodydrag:client:deattach', function(who)
	local p1 = PlayerPedId()
	local p2 = GetPlayerPed(GetPlayerFromServerId(who))
	
	RequestAnimDict('combat@drag_ped@')
	TaskPlayAnim(p1, 'combat@drag_ped@', 'injured_putdown_ped', 2.0, 2.0, 5700, 1, 0, false, false, false)

	Citizen.Wait(5700)
	LocalPlayer.state:set('isDrag', false, true)
	DetachEntity(p1, true, true)
end)

function DrawText3D(x, y, z, text)
	SetTextScale(0.30, 0.30)
    SetTextFont(8)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetDrawOrigin(x,y,z, 0)
    DrawText(0.0, 0.0)
    local factor = (string.len(text)) / 370
    DrawRect(0.0, 0.0+0.0125, 0.017+ factor, 0.03, 255, 51, 51, 80)
    ClearDrawOrigin()
end

