AddEventHandler('esx:playerDropped', function(playerId, reason)
    local data = Player(playerId).state.Investment
    local xPlayer = ESX.GetPlayerFromId(playerId)

	if xPlayer then
        if data then
            SendDiscordEmbed('red', ('%s không hoàn thành đầu tư %s (Reason: %s)'):format(xPlayer.getName(), data.type, reason or 'Exitting'))
            local PlayerData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})
            MySQL.insert('INSERT INTO investment_history (pID, type, profit, date, status) VALUES (?, ?, ?, ?, ?)', {PlayerData[1].id, data.type, data.profit, os.date("%X - %d/%m/%Y") or 'Không xác định', 'Không hoàn thành (EG)'})
        end
    end
end)
-- Citizen.CreateThread(function()
--     local response = MySQL.query.await('SELECT * FROM 0resmon_apartment_rooms')

--     for i, v in pairs(response) do
--         if not v.pid or v.pid == 0 then
--             PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {v.owner})
--             if PlayerData[1] then
--                 MySQL.query.await('UPDATE 0resmon_apartment_rooms SET pid = ? WHERE owner = ?', {PlayerData[1].id, v.owner})
--             end
--         end
--     end
-- end)