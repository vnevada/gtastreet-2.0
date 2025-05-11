local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local DealerInfo = {
    Status = true,
    Entity = nil,
    Coords = nil
}

RegisterNetEvent('vBlackMarket:client:LoadDealerData', function(DealerData)
    DealerInfo.Status = DealerData.Status
    DealerInfo.Coords = DealerData.Coords
    DealerInfo.Cooldown = DealerData.Cooldown
    if DealerInfo.Entity then
        RemoveNPC(DealerInfo.Entity)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if DealerInfo.Coords then
            if DealerInfo.Cooldown <= 0 then
                local bmCoords = vec3(DealerInfo.Coords.x, DealerInfo.Coords.y, DealerInfo.Coords.z)
                local pDistance = #(GetEntityCoords(PlayerPedId()) - bmCoords)
                if pDistance < 50 then
                    if not DealerInfo.Entity then
                        DealerInfo.Entity = CreateNPC(Config.DealerInfo.Model, DealerInfo.Coords, false)
                    else
                        local Entity = lib.getNearbyPeds(bmCoords, 1)
                        local EntitySpawned = false
                        for i, v in pairs(Entity) do
                            if GetEntityModel(v.ped) == Config.DealerInfo.Hash then
                                EntitySpawned = true
                            end
                        end
                        if not EntitySpawned then 
                            RemoveNPC(DealerInfo.Entity)
                            DealerInfo.Entity = CreateNPC(Config.DealerInfo.Model, DealerInfo.Coords, false)
                        else
                            local nDistance = #(GetEntityCoords(DealerInfo.Entity) - bmCoords)
                            if nDistance > 5 then
                                DealerInfo.Entity = CreateNPC(Config.DealerInfo.Model, DealerInfo.Coords, false)
                            end
                        end
                    end
                else
                    if DealerInfo.Entity then
                        RemoveNPC(DealerInfo.Entity)
                    end
                end
            else
                if DealerInfo.Entity then
                    if DealerInfo.Cooldown > 0 then
                        RemoveNPC(DealerInfo.Entity)
                    end
                end
            end
        else
            local response = lib.callback.await('vBlackMarket:callback:GetDealderData')
            TriggerEvent('vBlackMarket:client:LoadDealerData', response)
        end
        Wait(Sleep)
    end
end)

local DistanceLogs = 0

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if DealerInfo.Coords then
            if DistanceLogs <= 0 then
                if DealerInfo.Cooldown <= 0 then
                    local bmCoords = vec3(DealerInfo.Coords.x, DealerInfo.Coords.y, DealerInfo.Coords.z)
                    local pDistance = #(GetEntityCoords(PlayerPedId()) - bmCoords)
                    local lDist, color = 20, 'yellow'
                    if LocalPlayer.state.AdminRank then lDist = 50 color = 'red' end
                    if pDistance < lDist then
                        TriggerServerEvent('vBlackMarket:server:SendDiscordEmbed', 'distance', color, ('%s đang ở gần Black Market (%0.1f distance)'):format(LocalPlayer.state.playerName, pDistance))
                        DistanceLogs = 10000
                    end
                end
            else
                if DistanceLogs > 0 then
                    DistanceLogs -= 1500
                end
            end
        end
        Wait(Sleep)
    end
end)

function GetClientDebug()
    print(('[Black Market Debug] - [DealerInfo] Status: %s - Entity: %s - Coords: %s'):format(DealerInfo.Status, DealerInfo.Entity, DealerInfo.Coords))
    print(('[Black Market Debug] - [DealerInfo] Cooldown: %s giây'):format(DealerInfo.Cooldown or 'Clear'))
end

GetCoords = function()
    local bmCoords = nil
    if DealerInfo.Status then
        bmCoords = vec3(DealerInfo.Coords.x, DealerInfo.Coords.y, DealerInfo.Coords.z)
    end
    return bmCoords
end