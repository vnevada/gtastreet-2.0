local v = exports.core_function

local carry = {
	InProgress = false,
	targetSrc = -1,
	type = "",
	personCarrying = {
		animDict = "missfinale_c2mcs_1",
		anim = "fin_c2_mcs_1_camman",
		flag = 49,
	},
	personCarried = {
		animDict = "nm",
		anim = "firemans_carry",
		attachX = 0.27,
		attachY = 0.15,
		attachZ = 0.63,
		flag = 33,
	}
}

local function GetClosestPlayer(radius)
    local players = GetActivePlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    for _,playerId in ipairs(players) do
        local targetPed = GetPlayerPed(playerId)
        if targetPed ~= playerPed then
            local targetCoords = GetEntityCoords(targetPed)
            local distance = #(targetCoords-playerCoords)
            if closestDistance == -1 or closestDistance > distance then
                closestPlayer = playerId
                closestDistance = distance
            end
        end
    end
	if closestDistance ~= -1 and closestDistance <= radius then
		return closestPlayer
	else
		return nil
	end
end

local function ensureAnimDict(animDict)
    if not HasAnimDictLoaded(animDict) then
        RequestAnimDict(animDict)
        while not HasAnimDictLoaded(animDict) do
            Wait(0)
        end        
    end
    return animDict
end

RegisterCommand("carry",function(source, args)
	if not carry.InProgress then
		local closestPlayer = GetClosestPlayer(3)
		if closestPlayer then
			local targetSrc = GetPlayerServerId(closestPlayer)
			if targetSrc ~= -1 then
				ESX.TriggerServerCallback('CarryPeople:server:GetPlayerStatus', function(cb)
					if cb.res then
						ensureAnimDict(carry.personCarrying.animDict)
						carry.type = "carrying"
						carry.InProgress = true
						carry.targetSrc = targetSrc
						TriggerServerEvent("CarryPeople:sync",targetSrc)
					else
						v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Người này ~r~bị thương~w~ hoặc ~r~không trong trạng thái đã chết~w~.')
					end
				end, GetPlayerServerId(closestPlayer))
			else
				v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~cần phải đứng gần ai đó~w~ để thực hiện lệnh này.')
			end
		else
			v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~cần phải đứng gần ai đó~w~ để thực hiện lệnh này.')
		end
	else
		carry.InProgress = false
		ClearPedSecondaryTask(PlayerPedId())
		DetachEntity(PlayerPedId(), true, false)
		TriggerServerEvent("CarryPeople:stop",carry.targetSrc)
		carry.targetSrc = 0
	end
end,false)

function IsPlayerCarried()
	return carry.type, carry.InProgress
end

RegisterNetEvent("CarryPeople:syncTarget")
AddEventHandler("CarryPeople:syncTarget", function(targetSrc)
	local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSrc))
	carry.InProgress = true
	ensureAnimDict(carry.personCarried.animDict)
	AttachEntityToEntity(PlayerPedId(), targetPed, 0, carry.personCarried.attachX, carry.personCarried.attachY, carry.personCarried.attachZ, 0.5, 0.5, 180, false, false, false, false, 2, false)
	carry.type = "beingcarried"
end)

RegisterNetEvent("CarryPeople:cl_stop")
AddEventHandler("CarryPeople:cl_stop", function()
	carry.InProgress = false
	ClearPedSecondaryTask(PlayerPedId())
	DetachEntity(PlayerPedId(), true, false)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if carry.InProgress then
            if carry.type == "beingcarried" then
                if not IsEntityPlayingAnim(PlayerPedId(), carry.personCarried.animDict, carry.personCarried.anim, 3) then
                    TaskPlayAnim(PlayerPedId(), carry.personCarried.animDict, carry.personCarried.anim, 8.0, -8.0, 100000, carry.personCarried.flag, 0, false, false, false)
                end
                -- Nếu muốn: khóa luôn 1 số phím cho người bị vác
                -- DisableControlAction(0, 22, true) -- JUMP
            elseif carry.type == "carrying" then
                if not IsEntityPlayingAnim(PlayerPedId(), carry.personCarrying.animDict, carry.personCarrying.anim, 3) then
                    TaskPlayAnim(PlayerPedId(), carry.personCarrying.animDict, carry.personCarrying.anim, 8.0, -8.0, 100000, carry.personCarrying.flag, 0, false, false, false)
                end
                -- Khóa chạy + vài phím liên quan
                DisableControlAction(0, 21,  true) -- SPRINT (Shift)
                DisableControlAction(0, 22,  true) -- JUMP (Space)
                DisableControlAction(0, 23,  true) -- ENTER VEHICLE (F)
                DisableControlAction(0, 24,  true) -- ATTACK (LMB)
                DisableControlAction(0, 25,  true) -- AIM (RMB)
                -- Tuỳ chọn: hạn tốc độ di chuyển tránh strafe nhanh
                -- SetPedMoveRateOverride(PlayerPedId(), 0.8)
            end
            Sleep = 5
        end
        Wait(Sleep)
    end
end)