local v = exports.core_function
local Config = { TackleDistance = 3.0 }
local TackleStatus, isTackling, isGettingTackled, PressedTarget, OfficierPressed = false, false, false, false, false
local targetTacke, lastTackleTime = nil, 0
local tackleLib, tackleAnim, tackleVictimAnim = 'missmic2ig_11', 'mic_2_ig_11_intro_goon', 'mic_2_ig_11_intro_p_one'

local function LoadAnimDict(dict)
    while not HasAnimDictLoaded(dict) do RequestAnimDict(dict) Wait(0) end
end

local function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextOutline()
    SetTextCentre(true)
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z + 0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local function GetClosestPlayer(coords)
    local players = GetActivePlayers()
    local closestDist, closestPly = -1, -1
    for i = 1, #players do
        local target = GetPlayerPed(players[i])
        if target ~= PlayerPedId() then
            local dist = #(GetEntityCoords(target) - coords)
            if closestDist == -1 or dist < closestDist then
                closestPly, closestDist = players[i], dist
            end
        end
    end
    return closestPly, closestDist
end

RegisterCommand('tackle', function()
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.factionType ~= 'gov' then 
        return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Government~w~.') 
    end
    TackleStatus = not TackleStatus
    if TackleStatus then
        v:SendClientMessage(playerId, 255, 255, 255, '~b~Tackle Mode:~s~ Bạn đang ở chế độ ~b~Tackle~s~, sử dụng [~b~Shift~s~ + ~b~E~s~] gần mục tiêu để khống chế họ.')
    else
        TriggerEvent('AdvancedTackle:client:ClearTackle', 'no')
        v:SendClientMessage(playerId, 255, 255, 255, '~b~Tackle Mode:~s~ Bạn đã ~r~tắt~s~ chế độ ~b~Tackle~s~.')
    end
end)

RegisterNetEvent('AdvancedTackle:client:SetPressed', function(officerId, boolen)
    OfficierPressed = boolen
    if boolen then
        if lib.skillCheck({'easy', 'easy', {areaSize = 60, speedMultiplier = 2}, 'easy'}, {'w', 's', 'a', 'd'}) then
            TriggerServerEvent('AdvancedTackle:server:SetPressed', officerId, GetPlayerServerId(PlayerId()), false, true)
        end
    end
end)

RegisterNetEvent('AdvancedTackle:client:ClearTackle', function(minigame)
    local ped = PlayerPedId()
    if PressedTarget then
        TriggerServerEvent('AdvancedTackle:server:SetPressed', GetPlayerServerId(PlayerId()), targetTacke, false, false)
        PressedTarget = false
    end
    targetTacke, isTackling, isGettingTackled = nil, false, false
    if IsEntityPlayingAnim(ped, 'amb@world_human_bum_wash@male@low@idle_a', 'idle_a', 3) then
        ClearPedTasks(ped)
    end
    if minigame == 'minigame' then
        LoadAnimDict('reaction@shove')
        TaskPlayAnim(ped, 'reaction@shove', "shoved_back", 8.0, -8.0, -1, 0, 0, 0, 0, 0)
        Wait(250)
        ClearPedSecondaryTask(ped)
    end
end)

RegisterNetEvent('AdvancedTackle:client:getTackled', function(target)
    isGettingTackled = true
    local ped = PlayerPedId()
    local targetPed = GetPlayerPed(GetPlayerFromServerId(target))
    LoadAnimDict(tackleLib)
    AttachEntityToEntity(ped, targetPed, 11816, 0.25, 0.5, 0.0, 0.5, 0.5, 180.0, false, false, false, false, 2, false)
    TaskPlayAnim(ped, tackleLib, tackleVictimAnim, 8.0, -8.0, 3000, 0, 0, 0, 0, 0)
    Wait(3000)
    DetachEntity(ped, true, false)
    SetPedToRagdoll(ped, 3000, 3000, 0, 0, 0, 0)
    isGettingTackled = false
end)

RegisterNetEvent('AdvancedTackle:client:playTackle', function()
    local ped = PlayerPedId()
    LoadAnimDict(tackleLib)
    TaskPlayAnim(ped, tackleLib, tackleAnim, 8.0, -8.0, 3000, 0, 0, 0, 0, 0)
    Wait(3000)
    isTackling = false
end)

Citizen.CreateThread(function()
    local dict = 'amb@world_human_bum_wash@male@low@idle_a'
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        if OfficierPressed then
            sleep = 0
            SetPedToRagdoll(ped, 1000, 1000, 0, 0, 0, 0)
        elseif TackleStatus then
            sleep = 5
            if LocalPlayer.state.factionCategory == 'police' then
                if IsControlPressed(0, 21) and IsControlPressed(0, 38) and not isTackling and not isGettingTackled and not IsPedInAnyVehicle(ped) then
                    local coords = GetEntityCoords(ped)
                    local closestPlayer, distance = GetClosestPlayer(coords)
                    if distance ~= -1 and distance <= Config.TackleDistance and not IsPedInAnyVehicle(GetPlayerPed(closestPlayer)) then
                        isTackling = true
                        targetTacke = GetPlayerServerId(closestPlayer)
                        TriggerServerEvent('AdvancedTackle:server:tryTackle', targetTacke)
                        Wait(1000)
                    end
                end
            end
            
            if targetTacke or PressedTarget then
                sleep = 0
                local targetPed = GetPlayerPed(GetPlayerFromServerId(targetTacke))
                if DoesEntityExist(targetPed) then
                    local tCoords = GetEntityCoords(targetPed)
                    if not PressedTarget then
                        Draw3DText(tCoords - vector3(0, 0, 1.0), '~w~Bam phim ~y~[E]~w~ de de len nguoi')
                        if IsControlPressed(0, 38) then
                            TriggerServerEvent('AdvancedTackle:server:SetPressed', GetPlayerServerId(PlayerId()), targetTacke, true, false)
                            LoadAnimDict(dict)
                            if not IsEntityPlayingAnim(ped, dict, 'idle_a', 3) then
                                ClearPedTasks(ped)
                                TaskPlayAnim(ped, dict, "idle_a", 8.0, -8.0, -1, 1, 0, 0, 0, 0)
                            end
                            PressedTarget = true
                        end
                    else
                        Draw3DText(tCoords - vector3(0, 0, 1.0), '~w~Dung ~y~/tackle~w~ de ngung de nguoi')
                        if #(GetEntityCoords(ped) - tCoords) > 1.5 then
                            TriggerEvent('AdvancedTackle:client:ClearTackle', 'no')
                        end
                    end
                else
                    targetTacke, PressedTarget = nil, false
                end
            end
        end
        Wait(sleep)
    end
end)