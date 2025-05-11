local v = exports.core_function
Config                            	= {}
Config.TackleDistance				= 3.0
-- 2018 Henric 'Kekke' Johansson

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local TackleStatus              = false

local isTackling				= false
local isGettingTackled			= false

local tackleLib					= 'missmic2ig_11'
local tackleAnim 				= 'mic_2_ig_11_intro_goon'
local tackleVictimAnim			= 'mic_2_ig_11_intro_p_one'

local lastTackleTime			= 0
local isRagdoll					= false
local ragdollTime               = 0
local PressedTarget             = false
local OfficierPressed           = false
local targetTacke               = nil
local pressedTime               = 0

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(500)
		if isRagdoll or OfficierPressed then
			SetPedToRagdoll(PlayerPedId(), 1000, 1000, 0, 0, 0, 0)
		end
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
		if isRagdoll then
            if ragdollTime > 0 then ragdollTime = ragdollTime - 1
            else isRagdoll = false
                SetPedCanRagdoll(PlayerPedId(), false)
            end
		end

        if targetTacke and TackleStatus then
            if pressedTime > 0 then
                pressedTime = pressedTime - 1
            else 
                if not PressedTarget then targetTacke = nil end
            end
        end
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1)
        if targetTacke and TackleStatus then
            if pressedTime > 0 and pressedTime < 5 then
                if IsControlPressed(0, Keys['E']) and not PressedTarget then
                    TriggerServerEvent('AdvancedTackle:server:SetPressed', GetPlayerServerId(PlayerId()), targetTacke, true, false)

                    local dict = 'amb@world_human_bum_wash@male@low@idle_a'
                    while not HasAnimDictLoaded(dict) do Wait(0) RequestAnimDict(dict) end

                    if not IsEntityPlayingAnim(PlayerPedId(), dict, 'idle_a', 1) then
                        ClearPedTasks(PlayerPedId())
                        TaskPlayAnim(PlayerPedId(), dict, "idle_a", 8.0, -8.0, -1, 1, 0, false, false, false)
                    end
                    PressedTarget = true
                end
            end
        end
	end
end)


RegisterCommand('tackle', function()
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Government~w~.') end
    if not TackleStatus then
        TackleStatus = true
        v:SendClientMessage(playerId, 255, 255, 255, '~b~Tackle Mode:~s~ Bạn đang ở chế độ ~b~Tackle~s~, sử dụng [~b~Shift~s~ + ~b~E~s~] gần mục tiêu để khống chế họ.')
    else
        TriggerEvent('AdvancedTackle:client:ClearTackle', 'no')
        TackleStatus = false
        v:SendClientMessage(playerId, 255, 255, 255, '~b~Tackle Mode:~s~ Bạn đã ~r~tắt~s~ chế độ ~b~Tackle~s~.')
    end
end)

RegisterNetEvent('AdvancedTackle:client:SetPressed', function(officerId, boolen)
    OfficierPressed = boolen 
    if boolen then
        local success = lib.skillCheck({'easy', 'easy', {areaSize = 60, speedMultiplier = 2}, 'easy'}, {'w', 's', 'a', 'd'})
        if success then
            TriggerServerEvent('AdvancedTackle:server:SetPressed', officerId, GetPlayerServerId(PlayerId()), false, true)
        end
    end
end)

RegisterNetEvent('AdvancedTackle:client:ClearTackle', function(minigame)
    if PressedTarget then
        TriggerServerEvent('AdvancedTackle:server:SetPressed', GetPlayerServerId(PlayerId()), targetTacke, false, false)
        PressedTarget = false
    end
    targetTacke = nil
    isTackling				= false
    isGettingTackled			= false
    local dict = 'amb@world_human_bum_wash@male@low@idle_a'
    if IsEntityPlayingAnim(PlayerPedId(), dict, 'idle_a', 1) then
        ClearPedTasks(PlayerPedId())
    end

    if minigame == 'minigame' then
        local dict2 = 'reaction@shove'
        while not HasAnimDictLoaded(dict2) do Wait(0) RequestAnimDict(dict2) end
        TaskPlayAnim(PlayerPedId(), dict2, "shoved_back", 8.0, -8.0, -1, 0, 0, false, false, false)
        Wait(250)
        ClearPedSecondaryTask(PlayerPedId())
    else
        targetTacke = nil
        isTackling				= false
        isGettingTackled	    = false
    end
end)

RegisterNetEvent('AdvancedTackle:client:getTackled')
AddEventHandler('AdvancedTackle:client:getTackled', function(target)
	isGettingTackled = true

	local playerPed = PlayerPedId()
	local targetPed = GetPlayerPed(GetPlayerFromServerId(target))

	RequestAnimDict(tackleLib)

	while not HasAnimDictLoaded(tackleLib) do
		Citizen.Wait(10)
	end

	AttachEntityToEntity(PlayerPedId(), targetPed, 11816, 0.25, 0.5, 0.0, 0.5, 0.5, 180.0, false, false, false, false, 2, false)
	TaskPlayAnim(playerPed, tackleLib, tackleVictimAnim, 8.0, -8.0, 3000, 0, 0, false, false, false)

	Citizen.Wait(3000)
	DetachEntity(PlayerPedId(), true, false)

	isRagdoll = true
    SetPedCanRagdoll(PlayerPedId(), true)
    ragdollTime = 3
	isGettingTackled = false
end)

RegisterNetEvent('AdvancedTackle:client:playTackle')
AddEventHandler('AdvancedTackle:client:playTackle', function()
	local playerPed = PlayerPedId()

	RequestAnimDict(tackleLib)

	while not HasAnimDictLoaded(tackleLib) do
		Citizen.Wait(10)
	end

	TaskPlayAnim(playerPed, tackleLib, tackleAnim, 8.0, -8.0, 3000, 0, 0, false, false, false)
    pressedTime = 10
    while pressedTime == 0 do
	    isTackling = false
        break
    end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1)
        if TackleStatus then
            if targetTacke and not PressedTarget then
                local coords = GetEntityCoords(GetPlayerPed(GetPlayerFromServerId(targetTacke)))
                Draw3DText(coords-vector3(0.0,0.0, 1.0), '~w~Bam phim ~y~[E]~w~ de de len nguoi')
            end
            
            if PressedTarget then
                local coords = GetEntityCoords(GetPlayerPed(GetPlayerFromServerId(targetTacke)))
                Draw3DText(coords-vector3(0.0,0.0, 1.0), '~w~Dung ~y~/tackle~w~ de ngung de nguoi')

                local dict = 'amb@world_human_bum_wash@male@low@idle_a'
                while not HasAnimDictLoaded(dict) do Wait(0) RequestAnimDict(dict) end
                if not TackleStatus or #(GetEntityCoords(PlayerPedId()) - coords) > 1.5 then
                    TriggerEvent('AdvancedTackle:client:ClearTackle', 'no')
                end
            end
        end
	end
end)

function GetClosestPlayer()
    local players = GetActivePlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local ply = PlayerPedId()
    local plyCoords = GetEntityCoords(ply, 0)

    for index,value in ipairs(players) do
        local target = GetPlayerPed(value)
        if(target ~= ply) then
            local targetCoords = GetEntityCoords(GetPlayerPed(value), 0)
            local distance = GetDistanceBetweenCoords(targetCoords['x'], targetCoords['y'], targetCoords['z'], plyCoords['x'], plyCoords['y'], plyCoords['z'], true)
            if(closestDistance == -1 or closestDistance > distance) then
                closestPlayer = value
                closestDistance = distance
            end
        end
    end

    return closestPlayer, closestDistance
end

-- Main thread
Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
        if LocalPlayer.state.factionCategory == 'police' then
            Sleep = 1
            if TackleStatus and IsControlPressed(0, Keys['LEFTSHIFT']) and IsControlPressed(0, Keys['E']) and not isTackling then
                Citizen.Wait(10)
                local closestPlayer, distance = GetClosestPlayer();

                if distance ~= -1 and distance <= Config.TackleDistance and not isTackling and not isGettingTackled and not IsPedInAnyVehicle(GetPlayerPed(-1)) and not IsPedInAnyVehicle(GetPlayerPed(closestPlayer)) then
                    isTackling = true
                    lastTackleTime = GetGameTimer()
                    targetTacke  = GetPlayerServerId(closestPlayer)
                    TriggerServerEvent('AdvancedTackle:server:tryTackle', GetPlayerServerId(closestPlayer))
                end
            end
        end
        Citizen.Wait(Sleep)
	end
end)