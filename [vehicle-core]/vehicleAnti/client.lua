

-------------------- ANTI FLIP VEHICLE ---------------------------
Citizen.CreateThread(function()
    while true do
        local Sleep = 20000
        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
        if DoesEntityExist(vehicle) then
            if GetEntityRotation(vehicle).x > -180 and GetEntityRotation(vehicle).x < -150 or
            GetEntityRotation(vehicle).x > 165.0 then
                if GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() then
                    DisableControlAction(0, 59) -- leaning left/right
                    DisableControlAction(0, 60) -- leaning up/down
                    Wait(10)
                end
            end
        end
        Wait(Sleep)
    end
end)

-------------------- ANTI VEHICLE ON AIR ---------------------------
Citizen.CreateThread(function()
    while true do
        local Sleep = 20000
        local veh = GetVehiclePedIsIn(PlayerPedId(), false)
        if DoesEntityExist(veh) and not IsEntityDead(veh) then
            local model = GetEntityModel(veh)
            if not IsThisModelABoat(model) and not IsThisModelAHeli(model) and not IsThisModelAPlane(model) and IsEntityInAir(veh) then
                DisableControlAction(0, 59) -- leaning left/right
                DisableControlAction(0, 60) -- leaning up/down
                Wait(10)
            end
        end
        Wait(Sleep)
    end
end)