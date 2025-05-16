local allEvents = {
    ["VehicleToolkit:server:UpdateDurability"]   = false,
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

RegisterServerEvent('VehicleToolkit:server:UpdateDurability', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local ox_inventory = exports.ox_inventory
 
    print(data.metadata.durability-5)
    ox_inventory:SetDurability(source, data.slot, data.metadata.durability-5)
end)

RegisterServerEvent('VehicleToolkit:server:RepairVehicle', function(plate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    
    TriggerClientEvent('VehicleToolkit:server:RepairVehicle', -1, plate)
end)
