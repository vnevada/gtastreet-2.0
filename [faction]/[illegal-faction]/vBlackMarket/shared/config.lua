Config = {}

Config.Lib = 'ox_lib' -- [[ Available: ox_lib, esx ]]

Config.Permission   = false
Config.Inventory   = 'ox_inventory'   -- [[ Available: ox_inventory ]] *(Current only ox_inventory)
Config.Interaction = 'is_interaction' -- [[ Available: is_interaction, 3dText (if u dont have is_interaction) ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.Logs = {
    Enable = true,
    Hooks = {
        ['coords']   = 'https://discord.com/api/webhooks/1260191696830857216/zxey-J50Ow1NaqiJ6JMfCTmGSOTIdDCdXfzz1gkBn-SuvXzeZ9SCJd4dxT5SAlk_skMW',
        ['request']  = 'https://discord.com/api/webhooks/1260191838317449288/XMp7B2bM2dKW5NjstENYdLkR4qtfnGDR3Wx82rLzgFvMHM1ZGGeunrx013bYAnpylXxr',
        ['order']    = 'https://discord.com/api/webhooks/1261305420186914886/rEqg_MCuIUt9a2SDWjNyUxfLHJfaMRJN0ZGVPsii6B2tM87L9969fhWmb_qq7rfYfmMd',
        ['distance'] = 'https://discord.com/api/webhooks/1267848937306587186/ax5CtuzXa-BUOFxoO76zpnsm4f7ip0ydJY83XZSSnhJgIZvWbED2lQK7mdAdU8I84hx-'
    }
}

Config.DealerInfo = {
    Model       = 'a_m_m_og_boss_01',
    Hash        = `a_m_m_og_boss_01`,
    Animation   = {
        Dict = 'mini@strip_club@idles@bouncer@base',
        Clip = 'base'
    },
    Option = { -- Option From is_interaction
        {
            name = "BlackMarket",
            label = "Giao dịch Black Market",
            icon = 'fa-solid fa-cart-shopping',
            key = "E",
            duration = 100,
            onSelect = function()
                if Config.Permission then
                    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
                end
                
                PurchaseMenu()
            end
        },
    }
}