Config = {}

Config.InteractionPoints = {
    -- Ví dụ test:
    {
        coords = vector3(-257.85, -978.95, 31.2), -- Gần MRPD
        radius = 2.0,
        callback = function()
            exports['tom_interaction']:OpenInteractionMenu()
        end
    }
}
