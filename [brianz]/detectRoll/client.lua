

local Tasknone = {
    [6] = true,
    [10] = true,
    [35] = true,
    [38] = true,
    [4] = true,
    [8] = true,
    [9] = true,
    [290] = true,
}

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(1000)
--         local ped = PlayerPedId()
--         if DoesEntityExist(ped) and not IsEntityDead(ped) then
--             for i = 0, 600 do -- check a big range of tasks
--                 if GetIsTaskActive(ped, i) and not Tasknone[i] then
--                     print("Active task:", i)
--                     if i == 3 then
--                         Citizen.Wait(500)
--                         TriggerEvent("onPlayerRoll")
--                     end
--                 end
--             end
--         end
--     end
-- end)


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        local ped = PlayerPedId()
        if DoesEntityExist(ped) and not IsEntityDead(ped) then
            if GetIsTaskActive(ped, 3) then 
                Citizen.Wait(500)
                TriggerEvent("onPlayerRoll")
            end
        end
    end
end)


RegisterNetEvent("onPlayerRoll")
AddEventHandler("onPlayerRoll", function()
    ApplyPassout(5000)
    print("Rolled")
end)

RegisterNetEvent("onPlayerRollEnd")
AddEventHandler("onPlayerRollEnd", function()
    print("Rolled End")
end)



function ApplyPassout(duration)
    local ped = PlayerPedId()

    ClearPedTasksImmediately(ped)
    SetPedCanRagdoll(ped, true)

    -- start ragdoll
    SetPedToRagdoll(ped, duration, duration, 0, false, false, false)

    Citizen.Wait(50) -- let ragdoll settle

    -- ped heading → forward vector
    local heading = math.rad(GetEntityHeading(ped))
    local forceX = math.sin(heading) * -1.5
    local forceY = math.cos(heading) * -1.5
    local forceZ = 1.5 -- upward

    -- apply multiple pulses of force
    Citizen.CreateThread(function()
        for i = 1, 2 do -- 2 frames of push (~40ms)
            ApplyForceToEntity(
                ped,
                1, -- force type
                forceX, forceY, forceZ,
                0.0, 0.0, 0.0,
                0, false, true, true, false, true
            )
            Citizen.Wait(20) -- 20ms between pulses
        end
    end)
    
    Citizen.Wait(duration)
    -- ClearPedTasksImmediately(ped)
end





-- local function loadAnim(dict)
--     RequestAnimDict(dict)
--     while not HasAnimDictLoaded(dict) do
--         Citizen.Wait(10)
--     end
-- end


-- function ApplyPassout(duration)
--     local ped = PlayerPedId()
--     local dict, anim = "missfam5_blackout", "pass_out"
--     loadAnim(dict)

--     ClearPedTasksImmediately(ped)
--     SetPedCanRagdoll(ped, true)
--     -- ClearPedTasks(ped)

--     -- calculate forward vector based on heading
--     local heading = math.rad(GetEntityHeading(ped))
--     local forceX = math.sin(heading) * 20.0 -- stronger push forward
--     local forceY = math.cos(heading) * 20.0
--     local forceZ = 2.0 -- little upward so they stumble

--     -- apply force after ragdoll starts
--     ApplyForceToEntity(
--         ped,
--         1, -- force type: 1 = force, 2 = torque
--         forceX, forceY, forceZ, -- direction/strength
--         0.0, 0.0, 0.0, -- offset (0 = center of ped)
--         0, false, true, true, false, true
--     )

--     -- SetPedToRagdollWithFall(ped, duration,  duration, 2, dirX, dirY, dirZ, groundHeight, grab1X, grab1Y, grab1Z, grab2X, grab2Y, grab2Z)
--     SetPedToRagdoll(ped, duration, duration, 0, false, false, false)
--     -- TaskPlayAnim(ped, dict, anim, 8.0, -8.0, duration, 1, 0, false, false, false)

--     -- FreezeEntityPosition(ped, true)
--     Citizen.Wait(duration)
--     -- FreezeEntityPosition(ped, false)
-- end

