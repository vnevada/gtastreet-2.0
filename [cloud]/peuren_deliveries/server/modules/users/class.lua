Users = {
    Data = {},
    Identifiers = {},

    ---Save provided player data into the database
    ---@param source number
    ---@param rank any
    Save = function(source, rank)
        if not source then return nil end

        local id = Users.GetIdentifier(source)
        if not id then return end
        
        local result = lib.Database.FetchSync('SELECT ranks FROM `delivery_players` WHERE identifier = ?', {id})
        result = result[1]

        local ranks = rank or Ranks.Get(source)

        if not result then
            lib.Database.Insert('INSERT INTO `delivery_players` (identifier, ranks) VALUES (?, ?)', { id, json.encode(ranks) })
        else 
            lib.Database.ExecuteSync("UPDATE delivery_players SET ranks = ? WHERE identifier = ?", { json.encode(ranks), id })
        end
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