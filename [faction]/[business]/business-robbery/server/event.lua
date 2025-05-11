
local allEvents = {
    -- ["Miner:server:AddItem"]       = false,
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

-- RegisterNetEvent('Miner:server:AddItem', function(item, count)
--     local source = source
--     if Until.Function.HasResource(Config.TriggerSecurity) then
--         if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
--             if not exports[fiveguard_resource]:VerifyToken(source) then return end
--         end
--     end

--     local xPlayer = ESX.GetPlayerFromId(source)
    
--     if xPlayer then
--         exports.ox_inventory:AddItem(source, item, count or 1)
--     end
-- end)