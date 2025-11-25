-- Server side is now minimal because State Bags handle the heavy lifting automatically via OneSync.

RegisterServerEvent('heli:light.up')
AddEventHandler('heli:light.up', function()
    -- Optional: Sound sync logic could go here if needed
end)

RegisterServerEvent('heli:light.down')
AddEventHandler('heli:light.down', function()
end)

-- Ensure State Bags are allowed (standard FiveM setting usually allows this)
RegisterNetEvent('heli:updateSpotlight')
AddEventHandler('heli:updateSpotlight', function(netId, data)
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(vehicle) then
        Entity(vehicle).state:set('heliSpotlight', data, true)
    end
end)
