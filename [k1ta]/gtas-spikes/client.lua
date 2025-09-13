RegisterNetEvent('c_setSpike')
AddEventHandler('c_setSpike', function()
    TriggerEvent("animation:PlayAnimation","layspike")
    Citizen.Wait(500)
    local h = GetEntityHeading(PlayerPedId())
    local positions = {}
    for i = 1, 3 do
        positions[i] = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, -1.5 + (3.5 * i), 0.15)
    end
    TriggerServerEvent("police:spikesLocation", positions, h)
    TriggerEvent("DoLongHudText","Bạn đã đặt Spike.", 1)
end)


local function loadSpikeModel(spike)
    RequestModel(spike)
    while not HasModelLoaded(spike) do
        Citizen.Wait(1)
    end
end

RegisterNetEvent('addSpikes')
AddEventHandler('addSpikes', function(positions, h)
    local spikeHash = `P_ld_stinger_s`
    loadSpikeModel(spikeHash)
    for i = 1, 3 do
        local obj = CreateObject(spikeHash, positions[i].x, positions[i].y, positions[i].z, false, true, false)
        PlaceObjectOnGroundProperly(obj)
        SetEntityHeading(obj, h)
        FreezeEntityPosition(obj, true)
        TriggerEvent("spikes:watch", positions[i].x, positions[i].y, positions[i].z, obj)
    end
end)

RegisterNetEvent('spikes:watch')
AddEventHandler('spikes:watch', function(x, y, z, obj)
    local spikeHash = `P_ld_stinger_s`
    local pos = vector3(x, y, z)
    local active = true
    Citizen.CreateThread(function()
        Citizen.Wait(10000)
        active = false
    end)
    while active do
        Citizen.Wait(0)
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)
        if veh and veh ~= 0 then
            local driver = GetPedInVehicleSeat(veh, -1)
            local speed = math.ceil(GetEntitySpeed(veh) * 2.236936)
            if driver and speed > 5 then
                local dims1, dims2 = GetModelDimensions(GetEntityModel(veh))
                local checks = {
                    GetOffsetFromEntityInWorldCoords(veh, dims1.x - 0.25,  0.25, 0.0),
                    GetOffsetFromEntityInWorldCoords(veh, dims2.x + 0.25,  0.25, 0.0),
                    GetOffsetFromEntityInWorldCoords(veh, dims1.x - 0.25, -0.85, 0.0),
                    GetOffsetFromEntityInWorldCoords(veh, dims2.x + 0.25, -0.85, 0.0)
                }
                local tyres = {0, 1, {2,4}, {3,5}}
                for idx, checkPos in ipairs(checks) do
                    if #(pos - checkPos) < 2.0 then
                        if idx <= 2 then
                            if not IsVehicleTyreBurst(veh, tyres[idx], true) then
                                if IsEntityTouchingEntity(veh, GetClosestObjectOfType(x, y, z, 5.0, spikeHash, false, false, false)) then
                                    SetVehicleTyreBurst(veh, tyres[idx], true, 1000.0)
                                end
                            end
                        else
                            for _, tyre in ipairs(tyres[idx]) do
                                if not IsVehicleTyreBurst(veh, tyre, true) then
                                    if IsEntityTouchingEntity(veh, GetClosestObjectOfType(x, y, z, 5.0, spikeHash, false, false, false)) then
                                        SetVehicleTyreBurst(veh, tyre, true, 1000.0)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    DeleteObject(obj)
    SetEntityAsNoLongerNeeded(obj)
end)
