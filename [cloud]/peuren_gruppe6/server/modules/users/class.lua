Users = {
    Data = {},
    Identifiers = {},

    ---Save provided player data into the database
    ---@param id string
    ---@param type string
    ---@param data any
    Save = function(id, type, data)
        local result = lib.Database.FetchSync('SELECT `'..type..'` FROM `gruppe6_players` WHERE identifier = ?', { id })
        result = result[1]

        if not result then
            lib.Database.Insert('INSERT INTO `gruppe6_players` (identifier, `'..type..'`) VALUES (?, ?)', { 
                id,
                json.encode(data)
            })
        else
            lib.Database.ExecuteSync("UPDATE `gruppe6_players` SET "..type.." = ? WHERE identifier = ?", { json.encode(data), id })
        end

        return true
    end,

    ---Gets player identifier
    ---@param id number
    ---@return string
    GetIdentifier = function(id)
        local identifier = lib.Framework.GetIdentifier(id)
        if not identifier then
            identifier = Users.Identifiers[id]
        else
            Users.Identifiers[id] = identifier
        end
        return identifier
    end
}