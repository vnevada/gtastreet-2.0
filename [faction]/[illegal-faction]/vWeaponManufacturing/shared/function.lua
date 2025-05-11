Client = {}
Client.Function = {}

---@param name string resource name
---@return boolean
Client.Function.HasResource = function(name)
    return GetResourceState(name):find("start") ~= nil
end

---@param text string resource name
---@param coords table Vector3 (X, Y, Z)
---@return boolean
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