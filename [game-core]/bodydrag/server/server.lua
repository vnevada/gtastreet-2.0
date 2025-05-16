RegisterServerEvent('bodydrag:server:attach')
AddEventHandler('bodydrag:server:attach', function(playerId)
	TriggerClientEvent('bodydrag:client:attach', playerId, source)
end)

RegisterServerEvent('bodydrag:server:deattach')
AddEventHandler('bodydrag:server:deattach', function(playerId)
	TriggerClientEvent('bodydrag:client:deattach', playerId, source)
end)