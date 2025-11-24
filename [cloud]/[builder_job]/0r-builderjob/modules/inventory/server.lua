local Inventory = {}

---@param source number
---@param itemName string
---@param count number
---@return boolean
function Inventory.giveItem(source, itemName, count)
    local xPlayer = server.getPlayer(source)
    if shared.getFrameworkName() == "esx" then
        return xPlayer.addInventoryItem(itemName, count)
    elseif shared.getFrameworkName() == "qb" then
        return xPlayer.Functions.AddItem(itemName, count)
    elseif shared.getFrameworkName() == "qbx" then
        return xPlayer.Functions.AddItem(itemName, count)
    end
    return false
end

return Inventory
