function HexToDecimal(hexString)
    local cleanedHexString = hexString:gsub("^steam:", "")
    local decimalNum = tonumber(cleanedHexString, 16)
    if decimalNum == nil then
        print(string.format("ERROR: Invalid hexadecimal string provided: %s", hexString))
        return nil
    end

    return math.floor(decimalNum)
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
    local value, d = string.gsub(steamId, 'steam:', '')

    if HexToDecimal(value) and type(HexToDecimal(value)) == 'number' then
        local GetData = MySQL.query.await('SELECT * FROM users WHERE steamid = ?', {tostring(HexToDecimal(value))})

        local CharData = {}
        for i, v in pairs(GetData) do

            local model = `mp_m_freemode_01`
            if v.gender == 'Nữ' then
                model = `mp_f_freemode_01`
            end

            CharData[i] = {
                name = ("%s %s"):format(v.firstname, v.lastname),
                job = "Thất nghiệp",
                dob = ("%s"):format(FormatDate(v.birthdate)),
                gender = ('%s'):format(v.gender),
                cid = ('%s'):format(v.id),
                model = model,
                coords = SpawnCoords[i].coords,
                cam = SpawnCoords[i].cam,
            }
        end
        print(CharData[1].firstname)
        return CharData
    end
end)

lib.callback.register('vSelectCharacter:callback:GetDataCharacter', function(source, id)
    local data = MySQL.query.await('SELECT * FROM users WHERE id = ?', {id})
    print(json.encode(data))
    return data
end)