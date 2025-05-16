local ox = exports.ox_inventory

RegisterServerEvent('CitizenLicenses:server:CreateLicenses', function(playerId, mugshot)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local data = response[1]

    local sex = 'Nam'
    if data.sex == 'f' then sex = 'Nữ' end

    local time = os.time(os.date('*t')) + 2629743 * 1
    ox:AddItem(playerId, 'licenses', 1, {
        description = ('%s %s'):format(data.firstname, data.lastname),
        mugshot     = mugshot,
        firstName   = data.firstname,
        lastName    = data.lastname,
        dateOfBirth = data.dateofbirth,
        sex         = sex,
        car         = 'Y',
        eCar        = os.date("%d/%m/%Y", time),
        boat        = 'N',
        plane       = 'N',
        PF          = 'N',
        dateOfReg   = os.date('%d/%m/%Y')
    })
    -- exports.ox_inventory:RemoveItem(playerId, 'money', 100)
end)

RegisterServerEvent('CitizenLicenses:server:ShowPlayerId', function(playerId, data)
    TriggerClientEvent('CitizenLicenses:client:ShowPlayerId', playerId, data)
end)

local ox_inventory = exports.ox_inventory

ESX.RegisterUsableItem('licenses', function(source)
    local count = ox_inventory:GetItemCount(source, 'licenses')
    if count < 1 then return SendError(source, 'Bạn ~r~không có Licenses~w~.') end
    TriggerClientEvent('CitizenLicenses:client:UsingItem', source)
end)
