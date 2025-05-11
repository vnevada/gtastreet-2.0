function GetPlayerInDirection(playerPed, dist)
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
    local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
	local a, b, c, d, results = GetRaycastResult(rayHandle)
    return results
end

function Draw3DText(coords, text)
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

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end

function MapToRGBColour(data)
    local color = string.gsub(data, 'rgb', '')
	color = string.gsub(color, '%(', '')
	color = string.gsub(color, '%)', '')

    local r, g, b = nil, nil, nil
    local count = 1
    for token in string.gmatch(color, "[^%s]+") do
        if r == nil and count == 1 then r = token:gsub(',', '') end
        if g == nil and count == 2 then g = token:gsub(',', '') end
        if b == nil and count == 3 then b = token:gsub(',', '') end
        count = count + 1  
    end
    local colour = {r = r, g = g, b = b}
    return colour
end