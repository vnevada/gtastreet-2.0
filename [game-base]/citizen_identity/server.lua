local ox = exports.ox_inventory

RegisterServerEvent('CitizenIdentity:server:CreateIdentity', function(playerId, mugshot)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local data = response[1]

    local identity = ('001708%s%s'):format(data.id, math.random(100, 999))
    if string.len(identity) > 12 then identity = identity:sub(2) end

    local sex = 'Nam'
    if data.sex == 'f' then sex = 'Nữ' end

    ox:AddItem(playerId, 'idcard', 1, {
        description = ('%s - %s %s'):format(identity, data.firstname, data.lastname),
        mugshot     = mugshot,
        identity    = identity,
        firstName   = data.firstname,
        lastName    = data.lastname,
        dateOfBirth = data.dateofbirth,
        sex         = sex,
        fullName    = ('%s %s'):format(data.firstname, data.lastname),
        dateOfReg   = os.date('%d/%m/%Y')
    })
    exports.ox_inventory:RemoveItem(playerId, 'money', 100)
end)

RegisterServerEvent('CitizenIdentity:server:ShowPlayerId', function(playerId, data)
    TriggerClientEvent('CitizenIdentity:client:ShowPlayerId', playerId, data)
end)


local ox_inventory = exports.ox_inventory

ESX.RegisterUsableItem('idcard', function(source)
    local count = ox_inventory:GetItemCount(source, 'idcard')
    if count < 1 then return SendError(source, 'Bạn ~r~không có ID Card~w~.') end
    TriggerClientEvent('CitizenIdentity:client:UsingItem', source)
end)
