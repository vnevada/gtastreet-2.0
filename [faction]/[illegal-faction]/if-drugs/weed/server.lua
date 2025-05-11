local ox_inventory = exports.ox_inventory

-- ESX.RegisterUsableItem('vrow', function(source)
--     local weedCount = ox_inventory:GetItemCount(source, 'weed')
--     if weedCount < 1 then return SendError(source, 'Bạn ~r~không có búp cần~w~ để có thể cuốn.') end

--     TriggerClientEvent('DrugCore:client:RollingWeed', source, source)
-- end)

RegisterServerEvent('DrugCore:server:AddJoint', function(type)
    if ox_inventory:GetItemCount(source, type) >= 1 then
        ox_inventory:RemoveItem(source, type, 1)
        ox_inventory:RemoveItem(source, 'vrow', 1)
        ox_inventory:AddItem(source, 'joint', 1)
    else
        SendError(source, ('Bạn ~r~không có %s~w~ để có thể cuốn cần sa.'):format(type))
    end
end)


local allEvents = {
    ["DrugCore:server:SetEntityArmour"]     = false,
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

RegisterServerEvent('DrugCore:server:SetEntityArmour', function(entity, value)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    SetPedArmour(NetworkGetEntityFromNetworkId(entity), value)

end)