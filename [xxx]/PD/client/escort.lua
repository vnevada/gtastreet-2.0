local isEscorted = false
local escorter = nil
local dict = "anim@move_m@prisoner_cuffed"
local anim = "walk"

local function IsBehindUsingBone(targetPed, sourcePed)
    local boneIndex = GetPedBoneIndex(targetPed, 23553) -- SKEL_Spine0
    local boneCoords = GetWorldPositionOfEntityBone(targetPed, boneIndex)
    local srcCoords = GetEntityCoords(sourcePed)

    local dirToYou = srcCoords - boneCoords
    dirToYou = dirToYou / #(dirToYou)

    local targetForward = GetEntityForwardVector(targetPed)
    local dot = targetForward.x * dirToYou.x + targetForward.y * dirToYou.y + targetForward.z * dirToYou.z

    return dot < -0.8 
end

local function GetClosestPlayer(radius)
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local players = GetActivePlayers()
    local closest = nil
    local closestDistance = radius or 3.0

    for _, playerId in pairs(players) do
        if playerId ~= PlayerId() then
            local targetPed = GetPlayerPed(playerId)
            if DoesEntityExist(targetPed) then
                local dist = #(playerCoords - GetEntityCoords(targetPed))
                if dist < closestDistance then
                    closest = playerId
                    closestDistance = dist
                end
            end
        end
    end

    if closest then
        return GetPlayerServerId(closest), GetPlayerPed(closest)
    end

    return nil, nil
end

local function GetClosestBehindTarget(radius)
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local players = GetActivePlayers()
    local closest = nil
    local closestDistance = radius or 3.0

    for _, playerId in pairs(players) do
        if playerId ~= PlayerId() then
            local targetPed = GetPlayerPed(playerId)
            if DoesEntityExist(targetPed) then
                local targetCoords = GetEntityCoords(targetPed)
                local distance = #(playerCoords - targetCoords)
                if distance < closestDistance then
                    if IsBehindUsingBone(targetPed, playerPed) then
                        closest = playerId
                        closestDistance = distance
                    end
                end
            end
        end
    end

    if closest then
        return GetPlayerServerId(closest), GetPlayerPed(closest)
    end

    return nil, nil
end

RegisterCommand("escort", function()
    local targetId, targetPed = GetClosestBehindTarget(3.0)

    if not targetId or not DoesEntityExist(targetPed) then
        return lib.notify({title = 'PD', description = 'Không có người chơi phía trước để escort!', type = 'error'})
    end

    local stateBag = Entity(targetPed).state
    if not stateBag or not stateBag.isCuffed then
        return lib.notify({title = 'PD', description = 'Người chơi này chưa bị còng!', type = 'error'})
    end

    if stateBag.isEscorted then
        return lib.notify({title = 'PD', description = 'Người này đã đang được dắt đi!', type = 'error'})
    end

    TriggerServerEvent("pd:server:startEscort", targetId)
end, false)

RegisterCommand("unescort", function()
    local targetId, targetPed = GetClosestPlayer(3.0)

    if not targetId or not DoesEntityExist(targetPed) then
        return lib.notify({title = 'PD', description = 'Không tìm thấy người chơi gần để thả.', type = 'error'})
    end

    TriggerServerEvent("pd:server:stopEscort", targetId)
end, false)


RegisterNetEvent("pd:client:startEscort", function(serverId)
    if isEscorted then return end

    if not exports["PD"]:IsHandcuffed() then
        return lib.notify({title = 'PD', description = 'Bạn chưa bị còng, không thể bị dắt đi!', type = 'error'})
    end

    local player = GetPlayerFromServerId(serverId)
    if not player then return end

    local copPed = GetPlayerPed(player)
    if not DoesEntityExist(copPed) then return end

    local myPed = PlayerPedId()
    isEscorted = true
    escorter = copPed
    Entity(PlayerPedId()).state:set("isEscorted", true, true)
    -- Gửi lại server để ghi nhận ai đang escort mình
    TriggerServerEvent("pd:server:setEscorter", serverId)

    -- Gắn vào cảnh sát
    AttachEntityToEntity(myPed, copPed, 11816, 0.38, 0.4, 0.0, 0.0, 0.0, 0.0, false, false, true, true, 2, true)

    -- Tải anim
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    RequestAnimDict("mp_arresting")
    while not HasAnimDictLoaded("mp_arresting") do Wait(10) end

    -- Bắt đầu bằng anim đi
    TaskPlayAnim(myPed, dict, anim, 8.0, -8.0, -1, 1, 0.0, false, false, false)

    -- Gửi yêu cầu cảnh sát chơi anim tay
    TriggerServerEvent("pd:server:playEscortAnim", serverId)

    -- Theo dõi di chuyển của cảnh sát để điều chỉnh anim
    CreateThread(function()
        local lastPos = GetEntityCoords(escorter)
        while isEscorted do
            local currentPos = GetEntityCoords(escorter)
            local moved = #(currentPos - lastPos) > 0.02

            if moved then
                if not IsEntityPlayingAnim(myPed, dict, anim, 3) then
                    TaskPlayAnim(myPed, dict, anim, 8.0, -8.0, -1, 1, 0.0, false, false, false)
                end
            else
                if not IsEntityPlayingAnim(myPed, "mp_arresting", "idle", 3) then
                    TaskPlayAnim(myPed, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
                end
            end

            lastPos = currentPos
            Wait(150)
        end
    end)
end)

RegisterNetEvent("pd:client:stopEscort", function()
    if not isEscorted then return end

    local myPed = PlayerPedId()

    DetachEntity(myPed, true, false)
    ClearPedTasksImmediately(myPed)

    if exports["PD"]:IsHandcuffed() then
        RequestAnimDict("mp_arresting")
        while not HasAnimDictLoaded("mp_arresting") do Wait(10) end
        TaskPlayAnim(myPed, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
    end

    isEscorted = false
    escorter = nil
    Entity(PlayerPedId()).state:set("isEscorted", false, true)
end)

RegisterNetEvent("pd:client:playEscortAnim", function()
    local ped = PlayerPedId()
    local dict = "amb@world_human_drinking@coffee@female@base"
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TaskPlayAnim(ped, dict, "base", 8.0, 8.0, -1, 49, 0, false, false, false)
end)

RegisterNetEvent("pd:client:stopEscortAnim", function()
    ClearPedTasks(PlayerPedId())
end)
