RegisterNetEvent('megaphone:applySubmix')
AddEventHandler('megaphone:applySubmix', function(state)
    local src = source
    TriggerClientEvent('megaphone:updateSubmixStatus', -1, state, src)
end)
