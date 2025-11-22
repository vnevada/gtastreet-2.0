
RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT admin FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        local data = json.decode(results[1].admin)
        TriggerClientEvent('AdminCore:client:UpdateState', player, player, data)
    end)
end)

local jobs = {
    {job = "electricity"},
    {job = "gruppe6"},
    -- {job = "mechanic", society = "society_mechanic"},
}

for _, v in ipairs(jobs) do
    local j = v.job
    local s = v.society

    if not s then
        s = 'society_' .. j
    end

    TriggerEvent('esx_society:registerSociety', j, j, s, s, s, {
        type = 'private'
    })
    print(('[AdminCore] Registered society for job: %s'):format(j))
end
