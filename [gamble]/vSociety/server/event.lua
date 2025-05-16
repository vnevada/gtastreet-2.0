
local allEvents = {
    -- ["PremiumAccount:server:SetPlayerPremium"]  = false,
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


-- RegisterNetEvent('PremiumAccount:server:SetPlayerPremium', function(item, count, durability)
--     local source = source
--     if Until.Function.HasResource(Config.TriggerSecurity) then
--         if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
--             if not exports[fiveguard_resource]:VerifyToken(source) then return end
--         end
--     end

--     if Until.Function.HasResource(Config.Inventory) then
--         if Config.Inventory == 'ox_inventory' then
--             local metadata = {}
--             if durability > 0 then
--                 metadata.durability = durability
--             end
--             exports.ox_inventory:AddItem(source, item, count, metadata)
--         else
--             -- Your code...
--         end
--     end
-- end)

