local Lock = {
    status = false,
    time = 60,
    up = 0.0008,
    alpha = 255,
    coords = vector3(0.0,0.0,0.0)
}

local Unlock = {
    status = false,
    time = 60,
    up = 0.0008,
    alpha = 255,
    coords = vector3(0.0,0.0,0.0)
}

-- RegisterKeyMapping('doorpd', 'Police: Door Lock', 'keyboard', '')

-- RegisterCommand('doorpd', function(source)
--     if LocalPlayer.state.factionCategory == 'police' then
--         TriggerServerEvent('PoliceDoor:server:UseDoor', GetPlayerServerId(PlayerId()))        
--     end
-- end)

Citizen.CreateThread(function()
    local doors = GlobalState.doors
    if not doors then return end
    for i, v in pairs(doors) do
        AddDoorToSystem(v.DoorHash, v.ModelHash, v.Coords)
        DoorSystemSetDoorState(v.DoorHash, v.Locked)
    end
end)

RegisterNetEvent('PoliceDoors:client:UpdateDoors', function(name, state)
    for i, v in pairs(GlobalState.doors) do
        print(v.name == name, v.name, name)
        if v.name == name then
            print(v.DoorHash, v.name)
            DoorSystemSetDoorState(v.DoorHash, state)
            if #(v.Coords - GetEntityCoords(PlayerPedId())) < 5.0 then
                if state then
                    Lock.status = false
                    Wait(200)
                    Lock.status = true
                    Lock.coords = v.Coords
                else
                    Unlock.status = false
                    Wait(200)
                    Unlock.status = true
                    Unlock.coords = v.Coords
                end
            end
        end
    end
end)

function DrawVehicleLock(coords, text, alpha)
    SetTextColour(255,255,255,alpha)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        if Lock.status then
            if Lock.time > 0 then
                Lock.time = Lock.time - 1
                Lock.coords = Lock.coords + vector3(0.0,0.0, Lock.up)
                Lock.alpha = Lock.alpha - 3
                Lock.up = Lock.up + 0.0008
                DrawVehicleLock(Lock.coords, 'Door: ~r~Locked~w~', Lock.alpha)
                
            else
                Lock.status = false
                Lock.status = false
                Lock.time = 60
                Lock.up = 0.0008
                Lock.alpha = 255
                Lock.coords = vector3(0.0,0.0,0.0)
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        if Unlock.status then
            if Unlock.time > 0 then
                Unlock.time = Unlock.time - 1
                Unlock.coords = Unlock.coords + vector3(0.0,0.0, Unlock.up)
                Unlock.alpha = Unlock.alpha - 3
                Unlock.up = Unlock.up + 0.0008
                DrawVehicleLock(Unlock.coords, 'Doors: ~g~Unlocked~w~', Unlock.alpha)
            else
                Unlock.status = false
                Unlock.status = false
                Unlock.time = 60
                Unlock.up = 0.0008
                Unlock.alpha = 255
                Unlock.coords = vector3(0.0,0.0,0.0)
            end
        end
    end
end)
