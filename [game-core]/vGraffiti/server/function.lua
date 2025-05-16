function UpdateGraffitiToAll()
    local response = MySQL.query.await('SELECT * FROM vGraffiti')

    for i, v in pairs(response) do
        if response[i].day1 < os.time() then response[i].alpha = 200 end
        if response[i].day2 < os.time() then response[i].alpha = 150 end
        if response[i].day3 < os.time() then response[i].alpha = 100 end
        if response[i].day4 < os.time() then response[i].alpha = 50 end
        if response[i].day5 < os.time() then
            MySQL.query.await('DELETE FROM vGraffiti WHERE id = ?', {response[i].id})
        end
    end

    for i, v in pairs(GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(v)
        if xPlayer and Player(v).state.playerName then
            TriggerClientEvent('vGraffiti:client:UpdateGraffiti', v)
        end
    end
end