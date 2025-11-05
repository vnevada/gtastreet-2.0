ESX = exports['es_extended']:getSharedObject()

RegisterServerEvent('vPutinseat:server:requestPutInVehicle')
AddEventHandler('vPutinseat:server:requestPutInVehicle', function(targetId, vehicleNetId, seatIndex)
    TriggerClientEvent('vPutinseat:client:getInVehicle', targetId, vehicleNetId, seatIndex)
end)

RegisterServerEvent('vPutinseat:server:requestTakeOutVehicle')
AddEventHandler('vPutinseat:server:requestTakeOutVehicle', function(targetId)
    TriggerClientEvent('vPutinseat:client:takeOutVehicle', targetId)
end)
