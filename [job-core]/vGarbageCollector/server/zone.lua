local GarbageZone = {}

Citizen.CreateThread(function()
    GarbageZone = Config.GarbageZone

    for i, v in pairs(GarbageZone) do
        v.Garbage = 30
        v.Status = true
        v.TimeLeft = 3600
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        for i, v in pairs(GarbageZone) do
            if not v.Status then
                if v.TimeLeft > 0 then
                    v.TimeLeft -= 1
                else
                    v.TimeLeft = 3600
                    v.Status = true
                    v.Garbage = 30
                    v.Trashbox = {}
                end
            end
        end
        Wait(Sleep)
    end
end)

local allEvents = {
    ["GarbageCollector:server:UpdateGarbage"]   = false,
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

RegisterNetEvent('GarbageCollector:server:UpdateGarbage', function(zone)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GarbageZone) do
        if i == zone then
            v.Garbage = v.Garbage - 1
            break
        end
    end
end)

lib.callback.register('GarbageCollector:callback:GetZoneAvailable', function(source)
    local results = nil
    for i, v in pairs(GarbageZone) do
        if v.Status then
            results = i
            break
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:GetGarbageFromZone', function(source, zone)
    local results = nil
    for i, v in pairs(GarbageZone) do
        if i == zone then
            results = v.Garbage
            break
        end
    end
    return results
end)