-- server/roll_handler.lua
RegisterNetEvent("onPlayerRoll")
AddEventHandler("onPlayerRoll", function(data)
    local src = source
    print(("[server] player %d rolled: anim=%s dir=%s"):format(src, data.anim or "nil", data.direction or "unknown"))
end)