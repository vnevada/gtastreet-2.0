Client = {}
Client.Function = {}

Until = {}
Until.Function = {}

---@param name string resource name
---@return boolean
Until.Function.HasResource = function(name)
    return GetResourceState(name):find("start") ~= nil
end

---@param text string resource name
---@param coords table Vector3 (X, Y, Z)
---@return boolean
Client.Function.Draw3DText = function(text, coords)
    local onScreen, _x, _y = World3dToScreen2d(coords.x,coords.y,coords.z)
    local p = GetGameplayCamCoords()
    local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, coords.x,coords.y,coords.z, 1)
    local scale = (1 / distance) * (1.3)
    local fov = (1 / GetGameplayCamFov()) * 75
    local scale = scale * fov * (1.3)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(scale, scale)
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

---@param string string
---@return string
Until.Function.FirstToUpper = function(string)
    return (string:gsub("^%l", string.upper))
end

---@param string string
---@params toServer boolen
---@return string
Until.Function.Debug = function(string, toServer)
    if toServer then
        TriggerServerEvent('vInvestment:server:SendServerDebug', string)
    end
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

Until.Function.MapToPercent = function(money, percent)
    local nMoney = money - ((money * percent)/100)
    local reduced = ((money * percent)/100)
    return nMoney, reduced
end