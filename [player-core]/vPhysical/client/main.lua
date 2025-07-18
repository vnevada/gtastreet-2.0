local currentClipset = nil

function SetMovementClipset(ped, clipset, blend)
    if not clipset then
        return currentClipset = clipset
    end
    RequestAnimSet(clipset)
    while not HasAnimSetLoaded(clipset) do
        Wait(10)
    end
    SetPedMovementClipset(ped, clipset, blend or 1.0)
    currentClipset = clipset
end

function GetCurrentClipset()
    return currentClipset
end

RegisterNetEvent('vPhysical:client:UpdatePhysical', function(value)
    LocalPlayer.state:set('Physical', value or 50, true)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if LocalPlayer.state.Physical then
            local In = {
                Vehicle = GetVehiclePedIsIn(PlayerPedId(), false) > 0
                Job     = LocalPlayer.state.InJob
            }
            if GetEntitySpeed(PlayerPedId()) > 1.0 and not In.Vehicle then
                local value = LocalPlayer.state.Physical
                LocalPlayer.state:set('Physical', value - 1, true)
                Sleep = 30000
            end

            if GetEntitySpeed(PlayerPedId()) > 1.0 and In.Job then
                local value = LocalPlayer.state.Physical
                LocalPlayer.state:set('Physical', value - 3, true)
                Sleep = 30000
            end
            if LocalPlayer.state.Hunger < 1 or LocalPlayer.state.Thirst < 1 then
                local value = LocalPlayer.state.Physical
                LocalPlayer.state:set('Physical', value - 1, true)
                Sleep = 30000
            end
            if GetEntitySpeed(PlayerPedId()) == 0 and LocalPlayer.state.Hunger > 50 and LocalPlayer.state.Thirst > 50 then
                local value = LocalPlayer.state.Physical
                LocalPlayer.state:set('Physical', value + 2, true)
                Sleep = 30000
            end

            SetMovementClipset(PlayerPedId(), "move_m@drunk@verydrunk", 1.0)

            if LocalPlayer.state.Physical < 10 then
                SetRunSprintMultiplierForPlayer(PlayerId(), 0.5) -- Bình thường là 1.0
                if not GetCurrentClipset() then 
                    RequestAnimSet("move_m@drunk@verydrunk")
                    while not HasAnimSetLoaded("move_m@drunk@verydrunk") do
                        Wait(100)
                    end
                    SetPedMovementClipset(GetEntityCoords(PlayerPedId()), "move_m@drunk@verydrunk", 1.0)
                end
            else
                if GetCurrentClipset() then
                    SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
                    ResetPedMovementClipset(playerPed, 1.0)
                    SetPedMovementClipset(GetEntityCoords(PlayerPedId()), nil)
                end
            end

        end
        Wait(1000)
    end
end)

local isTired = false

RegisterCommand('testtired', function(source, args, rawCommand)
    local playerPed = PlayerPedId()
    if not isTired then
        -- Giảm tốc độ chạy
        SetRunSprintMultiplierForPlayer(PlayerId(), 0.5) -- Bình thường là 1.0
        isTired = true

        -- Animation thở dốc
        RequestAnimSet("move_m@drunk@verydrunk")
        while not HasAnimSetLoaded("move_m@drunk@verydrunk") do
            Wait(100)
        end
        SetPedMovementClipset(playerPed, "move_m@drunk@verydrunk", 1.0)
    else
        -- Reset về bình thường
        SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
        ResetPedMovementClipset(playerPed, 1.0)
        isTired = false
    end
end, false)