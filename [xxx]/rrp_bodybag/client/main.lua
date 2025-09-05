local command_name = "bodybag"

ESX = exports["es_extended"]:getSharedObject()

local PlayerData = {}
local bodyBag, attached = nil, false
local bagModelHash = nil

CreateThread(function()
    if ESX and ESX.IsPlayerLoaded ~= nil then
        while not ESX.IsPlayerLoaded() do Wait(100) end
    elseif ESX then
        while ESX.GetPlayerData().job == nil do Wait(100) end
    end
    if ESX then PlayerData = ESX.GetPlayerData() end
end)

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob', function(job)
    if not PlayerData then PlayerData = {} end
    PlayerData.job = job
end)


local function notify(msg)
    TriggerEvent('chat:addMessage', { args = { '^1Bodybag: ', msg } })
end


local function isDeadByStateServerId(serverId)
    local st = serverId and Player(serverId) and Player(serverId).state
    return st and st.Dead and st.Dead.Status == true or false
end


local function targetSeemsDead(closestClientIndex, serverId)

    if isDeadByStateServerId(serverId) then return true end
    local ped = GetPlayerPed(closestClientIndex)
    if DoesEntityExist(ped) and (IsEntityDead(ped) or IsPedFatallyInjured(ped)) then
        return true
    end
    return false
end

local function isAliveByStateLocal()
    local st = LocalPlayer and LocalPlayer.state
    local dead = st and st.Dead
    return not (dead and dead.Status == true)
end

local function isAllowed()
    if not Config.restrict_job then return true end
    return LocalPlayer and LocalPlayer.state and LocalPlayer.state.factionDuty == true
end


RegisterCommand(command_name, function(_, args)
    if not Config.use_command then return end
    if not isAllowed() then
        notify('Bạn cần ON DUTY để sử dụng.')
        return
    end


    if args[1] then
        local targetId = tonumber(args[1])
        if targetId then

            TriggerServerEvent('RRP_BODYBAG:Trigger', targetId)
        end
        return
    end

    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
    if closestPlayer == -1 or closestDistance > 3.0 then
        notify('Không có ai gần trong 3m.')
        return
    end

    local serverId = GetPlayerServerId(closestPlayer)
    if not serverId then
        notify('Không lấy được server id của người gần nhất.')
        return
    end

    if not targetSeemsDead(closestPlayer, serverId) then
        notify('Người gần nhất chưa ở trạng thái tử vong.')
        return
    end

    TriggerServerEvent('RRP_BODYBAG:Trigger', serverId)
end, false)

function PutInBodybag()
    local playerPed = PlayerPedId()

    local dead = LocalPlayer.state.Dead
    local canBag = dead and dead.Status == true

    if canBag and not attached then
        SetEntityVisible(playerPed, false, false)

        bagModelHash = GetHashKey(Config.bag_model or 'xm_prop_body_bag')
        RequestModel(bagModelHash)
        while not HasModelLoaded(bagModelHash) do Wait(0) end

        local p = GetEntityCoords(playerPed)
        bodyBag = CreateObject(bagModelHash, p.x, p.y, p.z, true, true, true)
        AttachEntityToEntity(bodyBag, playerPed, 0, -0.2, 0.75, -0.2, 0.0, 0.0, 0.0, false, false, false, false, 20, false)
        attached = true
    end
end

RegisterNetEvent('RRP_BODYBAG:PutInBag', PutInBodybag)

CreateThread(function()
    while true do
        Wait(Config.freq_bag_off or 250)
        if attached and isAliveByStateLocal() then
            local playerPed = PlayerPedId()
            if DoesEntityExist(bodyBag) then
                DetachEntity(bodyBag, true, true)
                DeleteEntity(bodyBag)
            end
            SetEntityVisible(playerPed, true, true)
            if bagModelHash then
                SetModelAsNoLongerNeeded(bagModelHash)
                bagModelHash = nil
            end
            bodyBag = nil
            attached = false
        end
    end
end)
