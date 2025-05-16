function GetItemName(item)
    local itemNames = {}
    for k, _ in pairs(exports.ox_inventory:Items()) do
        itemNames[k] = _.label
    end
    return itemNames[item]
end

function ItemValid(item)
    local results = false
    for i, v in pairs(Config.LogsItems) do
        if item == v then
            results = true
        end
    end
    return results
end