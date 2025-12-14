Config = Config or {}

Config.Debug = true

-- usage: Debug('Player ID:', 123, 'has loaded.')
function Debug(...)
    if Config.Debug then
        print('^3[DEBUG]^7', ...)
    end
end

Config.Actors = {
    {
        id = 'mechanic_mike', -- Unique DB Name
        name = 'Mechanic Mike', -- Display label (optional)
        model = 's_m_m_autoshop_01',
        coords = vector4(120.0, -300.0, 45.0, 180.0),
        options = {
            {
                label = 'Trade Parts',
                icon = 'box',
                event = 'ActorInteract:client:openShop',
                args = { npcId = 'mechanic_mike', shopType = 'parts' }
            },
            {
                label = 'Talk (+Rep)',
                icon = 'comment',
                event = 'ActorInteract:client:chat',
                args = { npcId = 'mechanic_mike', type = 'gossip' }
            }
        }
    },
    {
        id = 'hospital_nurse',
        model = 's_f_y_scrubs_01',
        coords = vector4(117.01, -298.70, 45.64, 164.19),
        options = {
            {
                label = 'Heal Me ($100)',
                icon = 'heart',
                serverEvent = 'ActorInteract:server:healPlayer',
                args = { npcId = 'hospital_nurse', shopType = 'parts' }
            }
        }
    }
}