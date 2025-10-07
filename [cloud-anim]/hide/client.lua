RegisterCommand("playanim", function(source, args)
    local ped = PlayerPedId()

    if #args < 2 then
        print("Usage: /playanim <dict> <anim>")
        return
    end

    local dict = args[1]
    local anim = args[2]

    -- Request the animation dictionary
    RequestAnimDict(dict)
    local timeout = 0
    while not HasAnimDictLoaded(dict) and timeout < 100 do
        Wait(50)
        timeout = timeout + 1
    end

    if not HasAnimDictLoaded(dict) then
        print("❌ Failed to load anim dict:", dict)
        return
    end

    -- Play the animation
    TaskPlayAnim(ped, dict, anim, 8.0, -8.0, -1, 49, 0, false, false, false)
    print("✅ Playing anim:", dict, anim)
end)
