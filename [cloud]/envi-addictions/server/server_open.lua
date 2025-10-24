function ServerSideDispatch(coords, reason)
    -- Add your Server Side Dispatch (if needed)
    if reason == 'overdose' then
        -- Overdose Dispatch Here
    elseif reason == 'escaped_rehab' then
        -- Escaped Rehab Dispatch Here
    end
end

AddEventHandler('inventory:usedItem', function(item, source)  -- QS Inventory Auto-Item-Used Support
    local src = source
    exports['envi-addictions']:UsedItem(src, item)
end)

if Bridge.Inventory == 'tgiann-inventory' then
    local hookId = exports["tgiann-inventory"]:RegisterHook('usingItem', function(payload)  -- Tgiann Inventory Auto-Item-Used Support
        if not payload then return end
        if not payload.source then return end
        local src = payload.source
        local item = payload.item.name
        exports['envi-addictions']:UsedItem(src, item)
    end)
end