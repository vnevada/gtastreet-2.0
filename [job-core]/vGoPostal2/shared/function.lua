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
    self.ped    = PlayerPedId()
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

---@param amount number format number 1000 to 1,000
---@return number
Until.Function.FormatNumber = function(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

---@param length number random number length
---@return string
Until.Function.RandomString = function(length)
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