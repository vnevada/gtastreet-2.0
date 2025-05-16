function DecimalToHex(value)
    if type(value) == "string" then
		value = tonumber(value);
	end
    -- print(value)
	nHexVal = ("%X"):format(value) 
	sHexVal = nHexVal.."";
	return sHexVal;
end

-- value = 76561198918085620
-- print(DecimalToHex(value))
-- Citizen.CreateThread(function()
--     local charData = MySQL.query.await('SELECT * FROM users', {})

--     for i = 1, #charData do
--         -- encode = json.encode(charData[i].SteamId64)
--         -- -- value = string.gsub(encode, '%.0', '')
--         -- value = string.gsub(value, '"', '')
--         -- print(value)
--         -- -- print(DecimalToHex(value), charData[i].firstname, charData[i].lastname)
--         print(DecimalToHex(charData[i].SteamId64), charData[i].SteamId64, string.format("%18.0f", charData[i].SteamId64))
--     end
-- end)

RegisterServerEvent('vLogin:server:KickPlayer', function(playerId, reason)
    DropPlayer(playerId or source, reason)
end)

RegisterServerEvent('vLogin:server:PlayerRelog', function()
    TriggerEvent('esx:playerLogout', source)
end)

-- AddEventHandler('playerConnecting', function()
--     local playerId = source
--     print(source, playerId)
--     print(GetPlayerIdentifierByType(source))
--     print(GetPlayerIdentifierByType(source, 'license'))
--     if not GetPlayerIdentifierByType(playerId, 'steam') then
--         DropPlayer(playerId, 'Bạn cần mở Steam trước khi tham gia vào máy chủ.')
--     end
-- end)

Citizen.CreateThread(function()
    -- -- print(tonumber("11000014D51D018",16))
    -- local charData = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {tostring(76561199257473048)})
    -- print(json.encode(charData))
    -- for i = 1, #charData do
    -- --     value = '110000145a0547c'
    -- --     encode = json.encode(charData[i].SteamId64)
    -- --     print(string.format("%.0f",charData[i].SteamId64))
    -- --     identifier = string.gsub(encode, '%.0', '')
    -- --     identifier = string.gsub(identifier, '"', '')
    -- --     print(charData[i].firstname, charData[i].lastname, tostring(charData[i].SteamId64), DecimalToHex(tonumber(identifier)), string.upper(value), DecimalToHex(tonumber(identifier)) == string.upper(value))
    -- end
end)

ESX.RegisterServerCallback('vLogin:server:GetPlayerCharacter', function(src, cb, playerId)
    print(GetPlayerIdentifierByType(src, 'license'))
    print(src, playerId)
    print(GetPlayerIdentifierByType(src, 'steam'))
    if not GetPlayerIdentifierByType(src, 'steam') then
        cb('noSteam')
        DropPlayer(src, 'Bạn cần mở Steam trước khi tham gia vào máy chủ.')
    else
        local steamId = GetPlayerIdentifierByType(src, 'steam')
        local value, d = string.gsub(steamId, 'steam:', '')
        local license = string.gsub(tostring(GetPlayerIdentifierByType(src, 'license')), 'license:', '')

        local charData = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', { tostring(tonumber(('%s'):format(value), 16)) })

        for i = 1, #charData do
            -- if DecimalToHex(tonumber(charData[i].SteamId64)) == string.upper(value) then
                -- print(charData[i].firstname, charData[i].lastname, string.find(charData[i].identifier, license))
                if charData[i].registered == 0 then
                    if not string.find(charData[i].identifier, license) then
            
                        encode = tostring(charData[i].SteamId64)
                        identifier = string.gsub(encode, '%.0', '')
                        identifier = string.gsub(identifier, '"', '')
    
                        if DecimalToHex(tonumber(charData[i].SteamId64)) == string.upper(value) then
                            local register, charSlot = 0, 1
                            local newCharData = MySQL.query.await('SELECT * FROM users', {})
                            for d = 1, #newCharData do
                                if string.find(newCharData[d].identifier, license) and charData[i].SteamId64 == newCharData[d].SteamId64 then
                                    charSlot = charSlot + 1
                                    if newCharData[d].firstname == charData[i].fistrname and charData[i].lastname == newCharData[d].lastname then
                                        register = newCharData[d].registered
                                    end
                                end
                            end
                            local newIdentifier = ('char%s:%s'):format(charSlot, license)
                            if register == 0 then
                                local accounts = {money = 0, black_money = 0, bank = 5000}
                                local defaultGroup = "user"
                                local inventory = {{name = "money", count = 5000, slot = 1}}
                                local job = "unemployed"
                                local metadata = {armor = 0, health = 200}
                                local position = { x = -154.338074, y = -973.922729, z = 269.135406}
                                local status    = {{label = "hunger", value = 100}, {label = "thirst", value = 100}}
                                local admin     = {rank = 0, name = "None"}
                                local jobdata   = {side = "Không có", main = "Không có"}
                                local faction   = {division = 0, name = "Không có", rank = 0, badgeNum = 0}
                                local gang      = {division = 0, name = "Không có", rank = 0}
                                local business  = {division = 0, name = "Không có", rank = 0}
                                local trucker   = {crateCount = 0}
                                local damages   = {}
                                MySQL.query.await('UPDATE users SET identifier = ?, registered = 1, is_dead = 0,\
                                                                    accounts = ?, `group` = ?, inventory = ?, `job` = ?, metadata = ?, position = ?,\
                                                                    status = ?, admin = ?, jobdata = ?, faction = ?, gang = ?, business = ?, trucker = ?,\
                                                                    damages = ?\
                                                                    WHERE id = ?', {
                                                newIdentifier,
                                                json.encode(accounts), defaultGroup, json.encode(inventory), job, json.encode(metadata), json.encode(position),
                                                json.encode(status), json.encode(admin), json.encode(jobdata), json.encode(faction), json.encode(gang),
                                                json.encode(business), json.encode(trucker), json.encode(damages),
                                                charData[i].id})
                            end
                        end
                    end
                else
                    if charData[i].vSecurity == 0 then
                        local license = string.gsub(tostring(GetPlayerIdentifierByType(src, 'license')), 'license:', '')
                        local lastSplit = string.find(charData[i].identifier, ':')
                        
                        if license ~= string.sub(charData[i].identifier, lastSplit+1, -1) then
                            local newIdentifier = ('char%s:%s'):format(math.random(50, 100)+math.random(1, 10), license)

                            local CharacterData = MySQL.query.await('SELECT * FROM users', {})
                            for v = 1, #CharacterData do
                                while CharacterData[v].identifier == newIdentifier do
                                    local newId = math.random(50, 100)+math.random(math.random(1, 10), math.random(1, 10)) or math.random(15, 30)
                                    print(newId)
                                    newIdentifier = ('char%s:%s'):format(newId, license)
                                end
                            end
                            MySQL.query.await('UPDATE users SET identifier = ? WHERE id = ?', {newIdentifier, charData[i].id})
                            -- DropPlayer(src, ('VTEAM SECURITY: Hệ thống vừa cập nhật lại Identifier cho nhân vật %s %s, vui lòng tham gia lại máy chủ.'):format(charData[i].firstname, charData[i].lastname))
                        end

                        local CharacterData = MySQL.query.await('SELECT * FROM users', {})
                        for v = 1, #CharacterData do
                            print(charData[i].firstname, charData[i].lastname)
                            if CharacterData[v].identifier == charData[i].identifier and CharacterData[v].firstname ~= charData[i].firstname then
                                local newIdentifier = ('char%s:%s'):format(math.random(50, 100)+math.random(1, 10), license)

                                while CharacterData[v].identifier == newIdentifier do
                                    print('newIdentifier', newIdentifier)
                                    Wait(100)
                                end
                                print('Final', newIdentifier)
                                MySQL.query.await('UPDATE users SET identifier = ? WHERE id = ?', {newIdentifier, charData[i].id})
                            end
                        end
                    else
                        if string.find(charData[i].identifier, license) == nil then
                            DropPlayer(src, ('VTEAM SECURITY: Hệ thống phát hiện Rockstar License của Computer này không trùng khớp với Rockstar License được liên kết với nhân vật %s %s.'):format(charData[i].firstname, charData[i].lastname))
                            return
                        end
                    end
                end
            -- end
        end

        Wait(100)
        local charData = MySQL.query.await('SELECT * FROM users', {})
        local CharacterData = {}
        local license = string.gsub(tostring(GetPlayerIdentifierByType(src, 'license')), 'license:', '')

        local steamId = GetPlayerIdentifierByType(src, 'steam')
        local value, d = string.gsub(steamId, 'steam:', '')

        for i = 1, #charData do
            local lastSplit = string.find(charData[i].identifier, ':')
            if license == string.sub(charData[i].identifier, lastSplit+1, -1) and DecimalToHex(tonumber(charData[i].SteamId64)) == string.upper(value) then
                table.insert(CharacterData, charData[i])
            end
        end

        cb({status = true, data = CharacterData})
    end
end)

RegisterServerEvent('vLogin:server:ConnectGame', function(playerId, identifier)
    TriggerEvent('esx:onPlayerJoined', playerId, identifier)
end)

ESX.RegisterServerCallback('vLogin:server:GetPlayerData', function(src, cb, identifier)
    local charData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {identifier})

    if charData[1].appearance == nil then
        cb({appearance = true, sex = charData[1].sex})
    else
        cb({sex = charData[1].sex})
    end
end)

ESX.RegisterServerCallback('vLogin:server:GetSexData', function(src, cb, identifier)
    local charData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {identifier})

    cb(charData)
end)