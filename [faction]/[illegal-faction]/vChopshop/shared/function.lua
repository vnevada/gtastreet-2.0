Client = {}
Client.Function = {}

Until = {}
Until.Function = {}

---@param name string resource name
---@return boolean
Client.Function.HasResource = function(name)
    return GetResourceState(name):find("start") ~= nil
end

---@param text string resource name
---@param coords table Vector3 (X, Y, Z)
---@return draw3Dtext
Client.Function.Draw3DText = function(text, coords)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

---@param amount number format number 1000 to 1,000
---@return number
Client.Function.FormatNumber = function(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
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

Trim = function(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end
