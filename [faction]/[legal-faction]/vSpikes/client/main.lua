
local spikemodel = "P_ld_stinger_s"
local nearSpikes = false

lib.onCache('seat', function(seat)
    while seat ~= false do
        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)

        if vehicle ~= 0 then
            if GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() then
                local vCoords = GetEntityCoords(vehicle, false)
                local spikes = GetClosestObjectOfType(vCoords.x, vCoords.y, vCoords.z, 80.0, GetHashKey(spikemodel), 1, 1, 1)
                local spikePos = GetEntityCoords(spikes, false)
                local distance = Vdist(vCoords.x, vCoords.y, vCoords.z, spikePos.x, spikePos.y, spikePos.z)

                if spikes ~= 0 then
                    nearSpikes = true
                else
                    nearSpikes = false
                end
            else
                nearSpikes = false
            end
        else
            nearSpikes = false
        end

        Citizen.Wait(0)
    end
end)

lib.onCache('seat', function(seat)
    while seat ~= false do
        if nearSpikes then
            local tires = {
                {bone = "wheel_lf", index = 0},
                {bone = "wheel_rf", index = 1},
                {bone = "wheel_lm", index = 2},
                {bone = "wheel_rm", index = 3},
                {bone = "wheel_lr", index = 4},
                {bone = "wheel_rr", index = 5}
            }

            for a = 1, #tires do
                local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                local tirePos = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, tires[a].bone))
                local spike = GetClosestObjectOfType(tirePos.x, tirePos.y, tirePos.z, 15.0, GetHashKey(spikemodel), 1, 1, 1)
                local spikePos = GetEntityCoords(spike, false)
                local distance = Vdist(tirePos.x, tirePos.y, tirePos.z, spikePos.x, spikePos.y, spikePos.z)

                if distance < 1.8 then
                    if not IsVehicleTyreBurst(vehicle, tires[a].index, true) or IsVehicleTyreBurst(vehicle, tires[a].index, false) then
                        SetVehicleTyreBurst(vehicle, tires[a].index, false, 1000.0)

                        local State = Entity(spike).state.Spikes
                        if State then
                            TriggerServerEvent('vSpikes:server:TakeSpikes', State.CreatedBy, State.Tag, false)
                        else
                            TriggerServerEvent('vSpikes:server:TakeSpikes', nil, nil, false)
                        end

                    end
                end
            end
        end

        Citizen.Wait(0)
    end
end)

exports('PlaceSpike', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			CreateSpikes(3)
		end
	end)
end)

exports('PlaceSpikeLong', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			CreateSpikes(5)
		end
	end)
end)


function CreateSpikes(value)
    local Tag = GetPlayerServerId(PlayerId())..math.random(1000)
    local spawnCoords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 2.0, 0.0)
    for a = 1, value do
        local spike = CreateObject(GetHashKey(spikemodel), spawnCoords.x, spawnCoords.y, spawnCoords.z, 1, 1, 1)
        Wait(5)
        TriggerServerEvent('vSpikes:server:UpdateSpike', ObjToNet(spike), NetworkGetNetworkIdFromEntity(spike), Tag)
        local netid = NetworkGetNetworkIdFromEntity(spike)
        SetNetworkIdExistsOnAllMachines(netid, true)
        SetNetworkIdCanMigrate(netid, false)
        SetEntityHeading(spike, GetEntityHeading(PlayerPedId()))
        PlaceObjectOnGroundProperly(spike)
        spawnCoords = GetOffsetFromEntityInWorldCoords(spike, 0.0, 4.0, 0.0)
    end
end

Citizen.CreateThread(function()

    ESX.Streaming.RequestModel(`P_ld_stinger_s`)

    while true do
        local Sleep = 10000
        if LocalPlayer.state.factionCategory == 'police' then
            Sleep = 2000
            local object = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 5)
            
            if object then
                if GetEntityModel(object) == `P_ld_stinger_s` then
                    local State = Entity(object).state.Spikes
                    if State then
                        Draw2DText(0.5, 0.85, '~b~Spike Information')
                        Draw2DText(0.5, 0.85, ('~n~~w~Được đắt ra bởi: ~y~%s'):format(State.CreatedName))
                        Draw2DText(0.5, 0.85, '~n~~n~~c~Hãy bấm phím ~y~E~c~ để thu Spikes')
                        if IsControlPressed(0, 38) then
                            TriggerServerEvent('vSpikes:server:TakeSpikes', State.CreatedBy, State.Tag, true)
                            Wait(1000)
                        end
                    else
                        Draw2DText(0.5, 0.85, '~b~Spike Information')
                        Draw2DText(0.5, 0.85, '~n~~w~Được đắt ra bởi: ~r~Không xác định')
                        Draw2DText(0.5, 0.85, '~n~~n~~c~Hãy bấm phím ~y~E~c~ để thu Spikes')
                        if IsControlPressed(0, 38) then
                            TriggerServerEvent('vSpikes:server:TakeSpikes', nil, nil, true)
                            Wait(1000)
                        end
                    end
                end
                Sleep = 0
            end
            
        end
        Wait(Sleep)
    end
end)