local resourceName = 'es_extended'

SetTimeout(0, function()
    local ESX = exports[resourceName]:getSharedObject()

    GetPlayer = ESX.GetPlayerFromId

    if not ESX.GetConfig().OxInventory then
        function RemoveItem(playerId, item)
            local player = GetPlayer(playerId)

            if player then player.removeInventoryItem(item, 1) end
        end

        ---@param player table
        ---@param items string[] | { name: string, remove?: boolean, metadata?: string }[]
        ---@param removeItem? boolean
        ---@return string?
        function DoesPlayerHaveItem(player, items, removeItem)
            for i = 1, #items do
                local item = items[i]
                local itemName = item.name or item
                local data = player.getInventoryItem(itemName)

                if data?.count > 0 then
                    if removeItem or item.remove then
                        player.removeInventoryItem(itemName, 1)
                    end

                    return itemName
                end
            end
        end
    end
end)

function GetCharacterId(player)
    return player.identifier
end

function IsPlayerInGroup(player, filter)
    local Type = type(filter)

    if Type == 'string' then
        if Player(source).state.factionTag == filter then
            return Player(source).state.factionTag, Player(source).state.factionRank
        end
    else
        local tabletype = table.type(filter)

        local rank = Player(source).state.factionRank
        if type(Player(source).state.factionRank) == 'string' then
            rank = 1
        end

        if tabletype == 'hash' then
            local grade = filter[Player(source).state.factionTag]

            if grade and grade <= rank then
                return Player(source).state.factionTag, rank
            end
        elseif tabletype == 'array' then
            for i = 1, #filter do
                if Player(source).state.factionTag == filter[i] then
                    return Player(source).state.factionTag, rank
                end
            end
        end
    end
end
