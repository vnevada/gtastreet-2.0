
function GetPlayerIdentifierByType(src, idType)
    if not src then return nil end
    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        local identifier = GetPlayerIdentifier(src, i)
        if identifier:sub(1, #idType + 1) == idType .. ":" then
            return identifier
        end
    end
    return nil
end

exports("GetIdentifier", GetPlayerIdentifierByType)


-- Event to get identifiers
RegisterNetEvent("identifier:getIdentifiers")
AddEventHandler("identifier:getIdentifiers", function()
    local src = source -- source is always valid here
    local license = exports.identifier:GetIdentifier(src, "license") or "N/A"
    local discord = exports.identifier:GetIdentifier(src, "discord") or "N/A"

    -- Send back to client
    TriggerClientEvent("identifier:receiveIdentifiers", src, license, discord)
end)





-- server.lua of another resource
-- local license = exports.identifier:GetIdentifier(source, "license")
-- print("License:", license)

-- local discord = exports.identifier:GetIdentifier(source, "discord")
-- print("Discord:", discord)
