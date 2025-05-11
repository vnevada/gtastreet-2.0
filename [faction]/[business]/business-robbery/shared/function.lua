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
Until.Function.FirstToUpper = function(string)
    return (string:gsub("^%l", string.upper))
end

---@param string string
---@return string
Trim = function(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end