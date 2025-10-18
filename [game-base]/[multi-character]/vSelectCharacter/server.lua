

local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)


function HexToDecimal(hexString)
    local cleanedHexString = hexString:gsub("^steam:", "")
    local decimalNum = tonumber(cleanedHexString, 16)
    if decimalNum == nil then
        print(string.format("ERROR: Invalid hexadecimal string provided: %s", hexString))
        return nil
    end

    return math.floor(decimalNum)
end

function DecimalToHex(value)
        if not value then return end
    if type(value) == "string" then
		value = tonumber(value);
	end
    -- print(value)
    nHexVal = ("%X"):format(value) 
	sHexVal = nHexVal.."";
	return sHexVal;
end

function FormatDate(value)
    if type(value) ~= "number" or value == nil then
        print(string.format("ERROR: Invalid timestamp provided: %s. Expected a number.", tostring(value)))
        return nil
    end

    local unixTimestamp = value / 1000

    local formattedDate = os.date("%d/%m/%Y", unixTimestamp)

    if formattedDate == nil then
        print(string.format("ERROR: Failed to format date from timestamp %s. Timestamp might be out of range.", tostring(value)))
        return nil
    end

    return formattedDate
end

local SpawnCoords = {
    [1] = { 
        coords = vector4(-2094.67, -1014.90, 8.98, 270.0),
        cam = {
            pos = vec3(-2091.95, -1015.78, 9.49),
            rot = vec3(-1.46, 0.0, 72.12)
        }
    },
    [2] = { 
        coords = vector4(-2086.70, -1012.0, 8.57, 130.0),
        cam = {
            pos = vec3(-2088.79, -1013.90, 9.13),
            rot = vec3(-8.33, -0.00, -45.12)
        }
    },
    [3] = { 
        coords = vector4(-2090.70, -1022.0, 8.57, 345.0),
        cam = {
            pos = vec3(-2089.66, -1019.00, 9.12),
            rot = vec3(-4.64, 0.00, 161.28)
        }
    }
}

lib.callback.register('vSelectCharacter:callback:GetDataCharacters', function(source)

    local steamId = GetPlayerIdentifierByType(source, 'steam')
    if not steamId then 
        return DropPlayer(source, 'Bạn chưa mở Steam, hãy thoát FiveM và mở Steam trước khi vào máy chủ.')
    end
    local value, d = string.gsub(steamId, 'steam:', '')
    

    local license = string.gsub(tostring(GetPlayerIdentifierByType(source, 'license')), 'license:', '')
    if HexToDecimal(value) and type(HexToDecimal(value)) == 'number' then
        local GetData = MySQL.query.await('SELECT * FROM users WHERE steamid = ?', {tostring(HexToDecimal(value))})
        
        local CharData = {}
        for i, v in pairs(GetData) do
            if i < 4 then
                if v.registered == 0 and v.steamid or not v.identifier then
                    encode = tostring(v.steamid)
                    identifier = string.gsub(encode, '%.0', '')
                    identifier = string.gsub(identifier, '"', '')
                    if DecimalToHex(tonumber(v.steamid)) == string.upper(value) then
                        local newIdentifier = ('char%s:%s'):format(v.id or math.random(100, 200), license)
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
                        MySQL.query.await('UPDATE users SET identifier = ?, SteamId64 = ?, registered = 1, is_dead = 0,\
                                                            accounts = ?, `group` = ?, inventory = ?, `job` = ?, metadata = ?, position = ?,\
                                                            player_status = ?, admin = ?, jobdata = ?, faction = ?, gang = ?, business = ?, trucker = ?,\
                                                            damages = ?\
                                                            WHERE id = ?', {
                                        newIdentifier, v.steamid,
                                        json.encode(accounts), defaultGroup, json.encode(inventory), job, json.encode(metadata), json.encode(position),
                                        json.encode(status), json.encode(admin), json.encode(jobdata), json.encode(faction), json.encode(gang),
                                        json.encode(business), json.encode(trucker), json.encode(damages),
                                        v.id})
                    end
                end

                local model = `mp_m_freemode_01`
                if tostring(v.gender) == 'Nữ' then
                    model = `mp_f_freemode_01`
                end

                
                local remainTime

                if json.encode(GetData[i].ooc_prison) ~= '[]' then
                    local prison = json.decode(GetData[i].ooc_prison)
                    if prison.timeleft then
                        remainTime =  vCore.Util.secondsToHMS(prison.timeleft)
                    else
                        remainTime = "Expired"
                    end
                end

                TriggerClientEvent('vSelectCharacter:client:debug', v.identifier)
                CharData[i] = {
                    identifier = v.identifier,
                    name = ("%s %s"):format(v.firstname, v.lastname),
                    job = "Thất nghiệp",
                    dob = ("%s"):format(FormatDate(v.birthdate)),
                    gender = ('%s'):format(v.gender),
                    cid = ('%s'):format(v.id),
                    model = model,
                    coords = SpawnCoords[i].coords,
                    cam = SpawnCoords[i].cam,
                    jailtime = remainTime,
                }
            end
        end
        return CharData
    end
end)

lib.callback.register('vSelectCharacter:callback:GetDataCharacter', function(source, id)
    local data = MySQL.query.await('SELECT * FROM users WHERE id = ?', {id})
    return data
end)

lib.callback.register('vSelectCharacter:callback:GetPlayerData', function(source, identifier)
    local data = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {identifier})
    if data[1].appearance == nil then
        return {appearance = true, sex = data[1].gender}
    else
        return {sex = data[1].gender}
    end
end)