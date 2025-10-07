local isCuffed = false
local cuffObject = nil
local isGettingCuffed = false

local function LoadAnim(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
end

local function PlayAnim(dict, anim, duration, flag)
    LoadAnim(dict)
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, duration or -1, flag or 49, 0, false, false, false)
end

local function AttachCuffObject()
    local ped = PlayerPedId()
    local model = `police_cuffs`
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(10) end
    cuffObject = CreateObject(model, 0, 0, 0, true, true, true)
    AttachEntityToEntity(cuffObject, ped, GetPedBoneIndex(ped, 0x49D9),
        0.0, 0.07, 0.03,
        10.0, 115.0, -65.0,
        true, true, false, true, 1, true
    )
end

local function DetachCuffObject()
    if DoesEntityExist(cuffObject) then
        DeleteEntity(cuffObject)
        cuffObject = nil
    end
end

CreateThread(function()
    local dict, anim, flags = "mp_arresting", "idle", 49
    while true do
        local sleep = 1000
        
        if isCuffed and not isGettingCuffed then
            sleep = 5
            local ped = PlayerPedId()
            if not IsEntityPlayingAnim(ped, dict, anim, 3) then
                PlayAnim(dict, anim, -1, flags)
            end
        end
        Wait(sleep)
    end
end)



RegisterNetEvent("clientCuff:setCuffed", function(state)
    local ped = PlayerPedId()
    isCuffed = state
    Entity(PlayerPedId()).state:set("isCuffed", state, true)

    if state then
        AttachCuffObject()
        SetEnableHandcuffs(ped, true)
        SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        DisablePlayerFiring(ped, true)
        SetPedCanPlayGestureAnims(ped, false)
        lib.notify({title = 'PD', description = 'Bạn đã bị còng!', type = 'error'})
    else
        PlayAnim("mp_arresting", "b_uncuff", 2000, 33)
        Wait(2000)
        ClearPedTasks(ped)
        SetEnableHandcuffs(ped, false)
        DisablePlayerFiring(ped, false)
        SetPedCanPlayGestureAnims(ped, true)
        DetachCuffObject()
        lib.notify({title = 'PD', description = 'Bạn đã được tháo còng!', type = 'success'})
    end
end)

RegisterNetEvent("clientCuff:playAggressiveCuff", function(heading)
    local ped = PlayerPedId()
    isGettingCuffed = true
    SetEntityHeading(ped, heading)
    Wait(10)
    PlayAnim("mp_arrest_paired", "crook_p2_back_left", 2000, 33)
    Wait(2000)
    isGettingCuffed = false
end)

RegisterNetEvent("clientCuff:playCuffAnimPolice", function()
    PlayAnim("mp_arrest_paired", "cop_p2_back_left", 2000, 33)
end)

RegisterNetEvent("clientCuff:playUncuffAnimPolice", function()
    PlayAnim("mp_arresting", "a_uncuff", 2000, 33)
end)

local function IsBehindUsingBone(targetPed, sourcePed)
    local boneIndex = GetPedBoneIndex(targetPed, 23553)
    local boneCoords = GetWorldPositionOfEntityBone(targetPed, boneIndex)
    local srcCoords = GetEntityCoords(sourcePed)
    local dirToYou = srcCoords - boneCoords
    dirToYou = dirToYou / #(dirToYou)
    local targetForward = GetEntityForwardVector(targetPed)
    local dot = targetForward.x * dirToYou.x + targetForward.y * dirToYou.y + targetForward.z * dirToYou.z
    return dot < -0.8
end

local function GetClosestBehindTarget(radius)
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local players = GetActivePlayers()
    local closest, closestDistance = nil, radius or 3.0
    for _, playerId in pairs(players) do
        if playerId ~= PlayerId() then
            local targetPed = GetPlayerPed(playerId)
            if DoesEntityExist(targetPed) then
                local distance = #(playerCoords - GetEntityCoords(targetPed))
                if distance < closestDistance and IsBehindUsingBone(targetPed, playerPed) then
                    closest = playerId
                    closestDistance = distance
                end
            end
        end
    end
    return closest and GetPlayerServerId(closest), closest and GetPlayerPed(closest)
end

RegisterCommand("cuff", function()
    lib.callback('cuff:canUseCuffCommand', false, function(allowed)
        if not allowed then
            return lib.notify({title = 'PD', description = 'Bạn không phải là cảnh sát!', type = 'error'})
        end
        local targetId, targetPed = GetClosestBehindTarget(3.0)
        if not targetId or not DoesEntityExist(targetPed) then
            return lib.notify({title = 'PD', description = 'Không có người chơi gần bạn để còng!', type = 'warning'})
        end
        local heading = GetEntityHeading(PlayerPedId())
        TriggerServerEvent("clientCuff:syncCuff", targetId, heading)
    end)
end, false)

RegisterCommand("uncuff", function()
    lib.callback('cuff:canUseCuffCommand', false, function(allowed)
        if not allowed then
            return lib.notify({title = 'PD', description = 'Bạn không phải là cảnh sát!', type = 'error'})
        end
        local targetId, targetPed = GetClosestBehindTarget(3.0)
        if not targetId or not DoesEntityExist(targetPed) then
            return lib.notify({title = 'PD', description = 'Không có người chơi gần bạn để tháo còng!', type = 'warning'})
        end
        TriggerServerEvent("clientCuff:syncUncuff", targetId)
    end)
end, false)

exports("IsHandcuffed", function()
    return isCuffed
end)
