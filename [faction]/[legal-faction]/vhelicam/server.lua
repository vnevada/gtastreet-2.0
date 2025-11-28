
RegisterServerEvent('heli:light.up')
AddEventHandler('heli:light.up', function()

end)

RegisterServerEvent('heli:light.down')
AddEventHandler('heli:light.down', function()
end)

RegisterNetEvent('heli:updateSpotlight')
AddEventHandler('heli:updateSpotlight', function(netId, data)
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(vehicle) then
        Entity(vehicle).state:set('heliSpotlight', data, true)
    end
end)
