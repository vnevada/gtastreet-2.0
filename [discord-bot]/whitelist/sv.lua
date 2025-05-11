local WhitelistStatus = false

-- Citizen.CreateThread(function()
--     SteamHex = 'steam:1100001334501f0'
--     if WhitelistStatus then
--         local whitelist = false
--         MySQL.Async.fetchAll('SELECT * FROM whitelist', {}, function(results)
--             print(#results)
--             for i = 1, #results do
--                 -- print(i, tostring(results[i].SteamID) == tostring(SteamHex), tostring(results[i].SteamID), tostring(SteamHex))
--                 if tostring(results[i].SteamID) == tostring(SteamHex) then
--                     whitelist = true
--                     break
--                 end
--             end
--         end)
--         Wait(100)
--         if not whitelist then
--             -- print(xPlayer.getName(), 'đã tham gia vào máy chủ mà không có Whitelist')
--             return print("🌙 GTA:Street - Bạn chưa được thêm vào Whitelist của máy chủ, hãy liên hệ tieulongbao, Cartier hoặc Morgan...")
--         else
--             print(('đã tham gia vào máy chủ có Whitelist (%s)'):format(SteamHex))
--         end 
--     end
-- end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    SteamHex = GetPlayerIdentifierByType(player, 'steam')
    if WhitelistStatus then
        local whitelist = false
        MySQL.Async.fetchAll('SELECT * FROM whitelist', {}, function(results)
            for i = 1, #results do
                if tostring(results[i].SteamID) == tostring(SteamHex) then
                    whitelist = true
                    break
                end
            end
        end)
        Wait(100)
        if not whitelist then
            print(xPlayer.getName(), 'đã tham gia vào máy chủ mà không có Whitelist')
            return xPlayer.kick("🌙 GTA:Street - Bạn chưa được thêm vào Whitelist của máy chủ, hãy liên hệ tieulongbao, Cartier hoặc Morgan...")
        else
            print(xPlayer.getName(), ('đã tham gia vào máy chủ có Whitelist (%s)'):format(SteamHex))
        end 
    end
end)


ESX.RegisterServerCallback('Whitelist:server:AddID', function(src, cb, data)
    local xPlayer = ESX.GetPlayerFromId(src)

    MySQL.insert.await('INSERT INTO whitelist (SteamID, AddBy) VALUES (?, ?)', {
        data, xPlayer.getName()
    })
    cb(true)

end)

ESX.RegisterServerCallback('Whitelist:server:RemoveID', function(src, cb, data)
    MySQL.Async.fetchAll('DELETE FROM whitelist WHERE SteamID = ?', {data})
    cb(true)
end)

ESX.RegisterServerCallback('Whitelist:server:GetData', function(src, cb)
    data = MySQL.query.await('SELECT * FROM whitelist', {})
    cb(data)
end)