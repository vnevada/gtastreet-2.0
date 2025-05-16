function SetPlayerInPrison()
    SetEntityCoords(PlayerPedId(), Config.Coords.x, Config.Coords.y, Config.Coords.z)
    FreezeEntityPosition(PlayerPedId(), true)

    for i, v in pairs(Config.Gates) do
        local object = CreateObject(`prop_fncsec_03c`, v.x, v.y, v.z, false, false, false)
        FreezeEntityPosition(object, true)
        SetEntityRotation(object, v.rx, v.ry, v.rz)
    end
    FreezeEntityPosition(PlayerPedId(), false)

    if Config.VirtualWorld then
        TriggerNetEvent('vOOCPrison:server:SetPlayerRoutingBucket', GetPlayerServerId(PlayerId()))
    end
end

function ReleasePlayer()
    LocalPlayer.state:set('OOCPrison', false, true)
    LocalPlayer.state:set('OOCTimeLeft', 0, true)
    SetEntityCoords(PlayerPedId(), -53.650, -1351.911, 29.32)
    SetEntityHeading(PlayerPedId(), 177.503)
    TriggerNetEvent('vOOCPrison:server:ReleasePlayer')
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.OOCPrison then
                local pCoords = GetEntityCoords(PlayerPedId())
                local jCoords = vec3(Config.Coords.x, Config.Coords.y, Config.Coords.z)
                local dist    = #(pCoords - jCoords)
                if dist > 20 then
                    SetEntityCoords(PlayerPedId(), jCoords)
                    SetPlayerInPrison()
                    Sleep = 0
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

local OOCCal = {
    status = false,
    time   = 0,
    default = 900,
    result = nil,
}

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.OOCPrison and not OOCCal.status then
                local timeLeft = LocalPlayer.state.OOCTimeLeft
                if timeLeft > 0 then
                    LocalPlayer.state:set('OOCTimeLeft', timeLeft - 1, true)
                else
                    ReleasePlayer()
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.OOCPrison then
                if OOCCal.time < OOCCal.default and not OOCCal.status then
                    OOCCal.time += 1
                else
                    if not OOCCal.status then
                        OOCCal.status = true
                        OOCCal.time = 0
                        SetPlayerOOCCal()
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function SetPlayerOOCCal()
    local playerId = GetPlayerServerId(PlayerId())
    local random_1 = math.random(1, 50)
    local random_2 = math.random(1, 50)
    result = random_1 + random_2
    exports['core_function']:SendClientMessage(playerId, 255, 255, 255, ('~s~(( ~b~OOC Question~s~: ~b~%s~s~ + ~b~%s~s~ = ? - ~b~/oocquest [đáp án]~s~ để tiếp tục tính thời gian ở tù OOC ))'):format(random_1, random_2))
end

RegisterCommand('oocquest', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    if not OOCCal.status then return end
    local pass = tonumber(args[1])

    if result == pass then
        exports['core_function']:Notify(playerId, 6000, 'success', 'OOC Prison', 'Thành công giải bài toán')
        OOCCal.status = false
    else
        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~s~(( ~r~Bạn đã nhập sai~s~, bây giờ hãy thực hiện lại bài toán mới ))')
        SetPlayerOOCCal()
    end
end)