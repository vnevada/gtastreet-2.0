
-- Script optimisation
local Wait = Wait
local GetEntityCoords = GetEntityCoords

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local spikeModel = joaat('p_ld_stinger_s')
local spawnedSpikes, closestSpike = {}, nil

function GetProperGroundCoord(obj, position, heading, offset)
    local object = CreateObject(obj, position.x, position.y, position.z, false)
    SetEntityVisible(object, false)
    SetEntityHeading(object, heading)
    PlaceObjectOnGroundProperly(object)
    position = GetEntityCoords(object)
    DeleteObject(object)
    return vector4(position.x, position.y, position.z + (offset or 0.0), heading)
end

RegisterNetEvent('spikes:client:Add', function()
    local playerId = GetPlayerServerId(PlayerId())
    local ped = PlayerPedId()
    local spikeCoords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 3.0, 0.0)
    local spikeHeading = GetEntityHeading(ped)
    TriggerServerEvent('spikes:server:Add', playerId, GetProperGroundCoord(spikeModel, spikeCoords,  spikeHeading))
    TriggerServerEvent('spikes:server:Add', playerId, GetProperGroundCoord(spikeModel, GetOffsetFromEntityInWorldCoords(ped, 0.0, 6.5, 0.0), spikeHeading))
    TriggerServerEvent('spikes:server:Add', playerId, GetProperGroundCoord(spikeModel, GetOffsetFromEntityInWorldCoords(ped, 0.0, 10.0, 0.0), spikeHeading))
end)

RegisterNetEvent('spikes:client:Remove', function(data)
    TriggerServerEvent('spikes:server:Remove', ObjToNet(data.entity), true)
end)

RegisterNetEvent('spikes:client:Sync', function(spikes)
    spawnedSpikes = spikes
end)

lib.onCache('seat', function(seat)
    while seat ~= false do
        local pos = GetEntityCoords(cache.ped, true)
        local current, dist

        for spikeID, spike in pairs(spawnedSpikes) do
            if current == nil then
                dist = #(pos - vector3(spike.position.x, spike.position.y, spike.position.z))
                current = spikeID
            elseif current then
                if #(pos - vector3(spike.position.x, spike.position.y, spike.position.z)) < dist then
                    current = spikeID
                end
            end
            closestSpike = current
        end
        Wait(0)
    end
end)

lib.onCache('seat', function(seat)
    while seat ~= false do
        local ped = cache.ped
        local coords = GetEntityCoords(ped)
        local vehicle = cache.vehicle

        if closestSpike and spawnedSpikes[closestSpike] then
           local spikePos = vector3(spawnedSpikes[closestSpike].position.x, spawnedSpikes[closestSpike].position.y, spawnedSpikes[closestSpike].position.z)

            if #(spikePos - coords) <= 10 then
                local tires = {
                    {bone = "wheel_lf", index = 0},
                    {bone = "wheel_rf", index = 1},
                    {bone = "wheel_lm", index = 2},
                    {bone = "wheel_rm", index = 3},
                    {bone = "wheel_lr", index = 4},
                    {bone = "wheel_rr", index = 5},
                }

                for a = 1, #tires do
                    local tirePos = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, tires[a].bone))
                    if #(tirePos - spikePos) < 1.8 then
                        if not IsVehicleTyreBurst(vehicle, tires[a].index, true) or IsVehicleTyreBurst(vehicle, tires[a].index, false) then
                            SetVehicleTyreBurst(vehicle, tires[a].index, 0, 100.0)

                            for _, k in pairs(spawnedSpikes) do
                                if spawnedSpikes[_].byID == spawnedSpikes[closestSpike].byID then
                                    TriggerServerEvent("spikes:server:Remove", _, false)
                                end
                            end
                        end
                    end
                end
            end
        end

        Wait(5)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if LocalPlayer.state.factionCategory == 'police' then
            local checked = false
            local removeSpike = false
            for _, k in pairs(spawnedSpikes) do
                local spikespos = vector3(spawnedSpikes[_].position.x, spawnedSpikes[_].position.y, spawnedSpikes[_].position.z)
                local dist = #(spikespos - GetEntityCoords(PlayerPedId()))
                if dist < 15 then
                    checked = true
                    Sleep = 5
                    exports['core_function']:ShowNotice('Bam phim ~g~E~w~ de thu Spike')
                    if IsControlPressed(1, Keys['E']) then
                        for sID, k in pairs(spawnedSpikes) do
                            if spawnedSpikes[_].byID == spawnedSpikes[sID].byID then
                                removeSpike = true
                                TriggerServerEvent("spikes:server:Remove", _, false)
                            end
                        end
                    end
                end
            end
            if removeSpike then
                TriggerServerEvent("spikes:server:AddPlayerSpike", GetPlayerServerId(PlayerId()))
                Wait(1000)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

