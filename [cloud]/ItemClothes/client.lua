local exports = exports




-- 3. Main Function
local function useClothing(data, slot)
    if not slot.metadata or not slot.metadata.type then return end
    
    local presetName = slot.metadata.type
    local outfitData = Config.Presets[presetName]
    if not outfitData then return end

    local ped = cache.ped
    local gender = GetPedGender(ped)
    local defaults = GetPedDefaults(ped)

    if not gender or not defaults then 
        lib.notify({ type = 'error', description = 'Invalid character model.' })
        return 
    end

    local componentsToSet = outfitData[gender]
    if not componentsToSet then 
        lib.notify({ type = 'error', description = 'No outfit data for your gender.' })
        return 
    end

    -- CHECK STATUS: Is the player already wearing this FULL outfit?
    local isWearingEverything = true
    for compId, gear in pairs(componentsToSet) do
        local currentDrawable = GetPedDrawableVariation(ped, compId)
        local currentTexture = GetPedTextureVariation(ped, compId)
        
        if currentDrawable ~= gear.drawable or currentTexture ~= gear.texture then
            isWearingEverything = false
            break
        end
    end

    if lib.progressBar({
        duration = 1500,
        label = (isWearingEverything and 'Removing ' or 'Equipping ') .. outfitData.label,
        anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
        disable = { move = false, car = true }
    }) then
        
        if isWearingEverything then
            -- UNEQUIP: Revert ALL components in the list to Default
            for compId, _ in pairs(componentsToSet) do
                local def = defaults[compId] or { drawable = 0, texture = 0 }
                SetPedComponentVariation(ped, compId, def.drawable, def.texture, 0)
            end
            lib.notify({ type = 'inform', description = 'Outfit removed.' })
        else
            -- EQUIP:
            for compId, gear in pairs(componentsToSet) do
                SetPedComponentVariation(ped, compId, gear.drawable, gear.texture, 0)
            end
            lib.notify({ type = 'success', description = 'Outfit equipped.' })
        end

    end
end

exports('useClothing', useClothing)






function GetPedGender(ped)
    local modelHash = GetEntityModel(ped)
    if modelHash == GetHashKey('mp_m_freemode_01') then return 'male'
    elseif modelHash == GetHashKey('mp_f_freemode_01') then return 'female'
    else return nil end
end


function GetPedDefaults(ped)
    local modelHash = GetEntityModel(ped)
    if modelHash == GetHashKey('mp_m_freemode_01') then return Config.Defaults['mp_m_freemode_01']
    elseif modelHash == GetHashKey('mp_f_freemode_01') then return Config.Defaults['mp_f_freemode_01']
    else return nil end
end