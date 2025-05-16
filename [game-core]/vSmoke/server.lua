RegisterNetEvent("vSmoke:server:eff_smokes")
AddEventHandler("vSmoke:server:eff_smokes", function(entity)
    local xPlayer = ESX.GetPlayerFromId(source)
    local pCoords   = xPlayer.getCoords()
    local playerCoords = vec3(pCoords.x, pCoords.y, pCoords.z)

    for i, v in pairs(GetPlayers()) do
        local xTarget = ESX.GetPlayerFromId(v)
        if xTarget then
            local xCoords   = xTarget.getCoords()
            local targetCoords = vector3(xCoords.x, xCoords.y, xCoords.z)
            local dist      = #(targetCoords - playerCoords)
            if dist < 10 then
                TriggerClientEvent("vSmoke:client:c_eff_smokes", v, entity)
            end
        end
    end
end)

local allEvents = {
    ["vSmoke:server:UpdateDurability"]   = false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)


RegisterServerEvent('vSmoke:server:UpdateDurability', function(slot, durability)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local ox_inventory = exports.ox_inventory
 
    ox_inventory:SetDurability(source, slot, durability)
end)