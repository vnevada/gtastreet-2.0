-- peuren_lib/client/target/tom_interaction.lua
-- Bridge lib.Target -> tom_interaction
-- Giữ nguyên AddEntity/RemoveEntityZone (đang chạy OK cho dealer, dùng AddEAnchorAtEntity)
-- Bổ sung AddBone + AddBoneForEntity để tương thích với chopshop (neo E vào xương/bone)

return function()
    local AnchorStore = {}  -- [entity] = { __all = {ids...}, [name] = {ids...} }

    -- ========= Helpers =========
    local function ensureEntity(ent)
        if ent and not DoesEntityExist(ent) and NetworkDoesEntityExistWithNetworkId(ent) then
            ent = NetworkGetEntityFromNetworkId(ent)
        end
        return ent
    end

    -- worldPos -> local offset (để anchor bám theo entity khi di chuyển, đặt đúng tại bone)
    local function worldToLocalOffset(entity, worldPos)
        return GetOffsetFromEntityGivenWorldCoords(entity, worldPos.x, worldPos.y, worldPos.z)
    end


    -- tương thích nhiều kiểu canInteract (fn({entity=ent}) hoặc fn(ent))
    local function callCanInteract(fn, ent)
        if not fn then return true end
        local ok, res = pcall(fn, { entity = ent })
        if ok then return (res ~= false) end
        ok, res = pcall(fn, ent)
        if ok then return (res ~= false) end
        return true
    end

    -- tương thích nhiều kiểu onSelect (fn({entity=ent}) hoặc fn())
    local function callOnSelect(fn, ent)
        if not fn then return end
        if not pcall(fn, { entity = ent }) then
            pcall(fn)
        end
    end

    -- ========= Core: AddEntity (giữ nguyên như file đang chạy ổn) =========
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

            -- Giữ AddEAnchorAtEntity + requireLos=false đúng như bản “đang chạy bình thường”
            local id = exports.tom_interaction:AddEAnchorAtEntity(ent, label, {
                radius         = rad,
                maxVisibleDist = rad + 3.0,
                requireLos     = false,
                prompt         = "[E] " .. label,
                callback       = function()
                    if not callCanInteract(v.canInteract, ent) then return end
                    callOnSelect(v.onSelect, ent)
                end
            })

            -- print('[tom_bridge] AddEAnchorAtEntity -> id', id, 'label', label, 'radius', rad)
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
        -- print('[tom_bridge] AddEntity called. type(entities)=', type(entities), 'opts#=', options and #options, 'dist=', distance)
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

    -- ========= NEW: AddBoneForEntity (neo E đúng tại bone của 1 entity cụ thể) =========
    Target.AddBoneForEntity = function(ent, boneName, options, distance)
        ent = ensureEntity(ent)
        if not ent or not DoesEntityExist(ent) then return nil end
        AnchorStore[ent] = AnchorStore[ent] or { __all = {} }

        local opt   = (options and options[1]) or {}
        local label = opt.label or opt.name or ("Interact "..tostring(boneName))
        local rad   = distance or opt.distance or 1.2

        local bi = GetEntityBoneIndexByName(ent, boneName)
        if bi == -1 then return nil end

        local bonePos = GetWorldPositionOfEntityBone(ent, bi)
        local offset  = worldToLocalOffset(ent, bonePos)

        local id = exports.tom_interaction:AddEAnchorAtEntity(ent, label, {
            offset         = offset,           -- bám theo bone (không trôi khi xe rung/di chuyển)
            radius         = rad,
            maxVisibleDist = rad + 3.0,
            requireLos     = false,            -- để tránh “mất E” khi có vật cản; test ổn rồi có thể bật true
            prompt         = "[E] " .. label,
            callback       = function()
                if not callCanInteract(opt.canInteract, ent) then return end
                callOnSelect(opt.onSelect, ent)
            end
        })

        if id then
            table.insert(AnchorStore[ent].__all, id)
            if opt.name then
                AnchorStore[ent][opt.name] = AnchorStore[ent][opt.name] or {}
                table.insert(AnchorStore[ent][opt.name], id)
            end
            return { id }
        end
        return nil
    end

    -- ========= NEW: AddBone (mô phỏng ox_target:AddBone) =========
    -- Dò các vehicle gần player, gắn anchor tại boneName; điều kiện lọc chiếc đúng sẽ do canInteract xử lý.
    Target.AddBone = function(boneName, options, distance)
        local ped  = PlayerPedId()
        local ppos = GetEntityCoords(ped)
        local results = {}

        for _, veh in ipairs(GetGamePool('CVehicle')) do
            if #(GetEntityCoords(veh) - ppos) <= 40.0 then
                local bi = GetEntityBoneIndexByName(veh, boneName)
                if bi ~= -1 then
                    local ids = Target.AddBoneForEntity(veh, boneName, options, distance)
                    if ids then table.insert(results, { entity = veh, ids = ids }) end
                end
            end
        end
        return results
    end

    -- ========= RemoveEntityZone (tương thích ox_target) =========
    Target.RemoveEntityZone = function(entities, names)
        -- print('[tom_bridge] RemoveEntityZone called. type(entities)=', type(entities), 'names=', names)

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
