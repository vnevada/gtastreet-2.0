-- peuren_lib/client/target/tom_interaction.lua
-- Bridge lib.Target -> tom_interaction (Phase 1: chỉ cover AddEntity/RemoveEntityZone cho Dealer)

return function()
    local AnchorStore = {}  -- [entity] = { __all = {ids...}, [name] = {ids...} }

    local function ensureEntity(ent)
        if ent and not DoesEntityExist(ent) and NetworkDoesEntityExistWithNetworkId(ent) then
            ent = NetworkGetEntityFromNetworkId(ent)
        end
        return ent
    end

    local function addForEntity(ent, options, distance)
        ent = ensureEntity(ent)
        if not ent or not DoesEntityExist(ent) then
            print('[tom_bridge] skip AddEntity: entity invalid', ent)
            return nil
        end
        AnchorStore[ent] = AnchorStore[ent] or { __all = {} }

        local ids = {}
        for _, v in ipairs(options or {}) do
            local label = v.label or v.name or "Interact"
            local rad   = distance or v.distance or 2.0

            -- TẮT LOS tạm để dễ test. Khi ok thì đổi true lại.
            local id = exports.tom_interaction:AddEAnchorAtEntity(ent, label, {
                radius         = rad,
                maxVisibleDist = rad + 3.0,
                requireLos     = false,
                prompt         = "[E] " .. label,
                callback       = function()
                    local data = { entity = ent }
                    if v.canInteract and v.canInteract(data) == false then return end
                    if v.onSelect then v.onSelect(data) end
                end
            })

            print('[tom_bridge] AddEAnchorAtEntity -> id', id, 'label', label, 'radius', rad)
            if id then
                table.insert(ids, id)
                table.insert(AnchorStore[ent].__all, id)
                if v.name then
                    AnchorStore[ent][v.name] = AnchorStore[ent][v.name] or {}
                    table.insert(AnchorStore[ent][v.name], id)
                end
            end
        end
        return ids
    end

    local Target = {}

    Target.AddEntity = function(entities, options, distance)
        print('[tom_bridge] AddEntity called. type(entities)=', type(entities), 'opts#=', options and #options, 'dist=', distance)
        if type(entities) == "table" then
            local out = {}
            for _, ent in pairs(entities) do
                out[#out+1] = addForEntity(ent, options, distance)
            end
            return out
        else
            return addForEntity(entities, options, distance)
        end
    end

    -- Tương thích ox_target: RemoveEntityZone(entity, names)
    Target.RemoveEntityZone = function(entities, names)
        print('[tom_bridge] RemoveEntityZone called. type(entities)=', type(entities), 'names=', names)

        local function removeFor(ent, namesArg)
            ent = ensureEntity(ent)
            local store = ent and AnchorStore[ent]
            if not store then return end

            local ids = {}
            if namesArg then
                if type(namesArg) == 'table' then
                    for _, n in ipairs(namesArg) do
                        if store[n] then for _, id in ipairs(store[n]) do table.insert(ids, id) end end
                    end
                else
                    if store[namesArg] then for _, id in ipairs(store[namesArg]) do table.insert(ids, id) end end
                end
            else
                ids = store.__all or {}
            end

            for _, id in ipairs(ids) do
                exports.tom_interaction:RemoveEAnchor(id)
            end
            AnchorStore[ent] = nil
        end

        if type(entities) == "table" then
            for _, ent in pairs(entities) do removeFor(ent, names) end
        else
            removeFor(entities, names)
        end
    end

    return Target
end
