local allEvents = {
    -- ["vFixbug:server:SetPlayerRoutingBucket"] = false,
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

-- RegisterNetEvent('vFixbug:server:SetPlayerRoutingBucket', function()
--     local source = source
--     if GetConvar('fiveguard_enable', 'true') == 'true' then
--         if not exports[fiveguard_resource]:VerifyToken(source) then return end
--     end
--     SetPlayerRoutingBucket(source, 0)
-- end)