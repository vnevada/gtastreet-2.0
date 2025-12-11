local ESX = exports['es_extended']:getSharedObject()
local ox_inventory = exports.ox_inventory


-- /givegear 1 heist_gloves
RegisterCommand('givegear', function(source, args)
    local admin = source
    local targetId = tonumber(args[1])
    local presetName = args[2]

    if not targetId or not presetName then
        return print('Usage: /givegear [id] [preset_name]')
    end

    if not Config.Presets[presetName] then
        return print('Error: That preset name does not exist in Config.lua')
    end

    local outfit = Config.Presets[presetName]

    local metadata = {
        type = presetName,         -- The key to look up in Config
        label = outfit.label,      -- Overwrites the item label in inventory
        description = outfit.description
    }

    ox_inventory:AddItem(targetId, 'clothing_item', 1, metadata)
    print('Gave ' .. outfit.label .. ' to ID ' .. targetId)

end, true)