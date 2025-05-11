Client = {}
Client.Function = {}

Until = {}
Until.Function = {}

---@param name string resource name
---@return boolean
Until.Function.HasResource = function(name)
    return GetResourceState(name):find("start") ~= nil
end

GetSelf = function()
    local self = {}

    self.id     = GetPlayerServerId(PlayerId())
    self.ped    = PlayerPedId() or GetPlayerPed(-1)
    self.name   = LocalPlayer.state.playerName
    return self
end

---@param string string
---@return string
Trim = function(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

GetItemName = function(item)
    local itemNames = {}
    for k, _ in pairs(exports.ox_inventory:Items()) do
        itemNames[k] = _.label
    end
    return itemNames[item]
end

---@param string string
---@return string
Until.Function.FirstToUpper = function(string)
    return (string:gsub("^%l", string.upper))
end

---@param length number
---@return string
Client.Function.RandomString = function(length)
    local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    local randomString = ''

    charTable = {}
    for c in chars:gmatch"." do
        table.insert(charTable, c)
    end

    for i = 1, length do
        randomString = randomString .. charTable[math.random(1, #charTable)]
    end
    return randomString
end