-- peuren_chopshop/client/adapter/tom_target.lua
-- Bridge: lib.Target.* -> tom_interaction (AddEntity/RemoveEntity + AddBoneForEntity/AddBone)

if not lib then lib = {} end
lib.Target = lib.Target or {}

local entityAnchors = {}   -- [entity] = { anchorId1, anchorId2, ... }

local function safeTable(t) return (type(t) == 'table') and t or {} end

local function ensureEntity(ent)
    if ent and not DoesEntityExist(ent) and NetworkDoesEntityExistWithNetworkId(ent) then
        ent = NetworkGetEntityFromNetworkId(ent)
    end
    return ent
end

-- onSelect: hỗ trợ fn({entity=...}) hoặc fn()
local function callOnSelect(fn, ent)
    if not fn then return end
    if not pcall(fn, { entity = ent }) then
        pcall(fn)
    end
end

-- ========= AddEntity / RemoveEntity =========
function lib.Target.AddEntity(entity, options, radius)
    entity = ensureEntity(entity)
    if not entity or not DoesEntityExist(entity) then return nil end
    options = safeTable(options)

    local ids = {}
    for _, opt in ipairs(options) do
        local label = opt.label or opt.name or "Interact"
        local rad   = radius or opt.distance or 2.0

        local id = exports.tom_interaction:AddEAnchorAtEntity(entity, label, {
            radius         = rad,
            maxVisibleDist = (opt.distance or radius or 2.0) + 3.0,
            requireLos     = false,               -- tránh mất E khi có vật cản nhỏ
            prompt         = "[E] " .. label,
            callback       = function()
                if not callCanInteract(opt.canInteract, entity) then return end
                callOnSelect(opt.onSelect, entity)
            end
        })

        if id then ids[#ids+1] = id end
    end

    if ids[1] then
        entityAnchors[entity] = entityAnchors[entity] or {}
        for _, id in ipairs(ids) do entityAnchors[entity][#entityAnchors[entity]+1] = id end
    end
    return ids
end

function lib.Target.RemoveEntity(entity)
    entity = ensureEntity(entity)
    local arr = entityAnchors[entity]
    if not arr then return end
    for _, id in ipairs(arr) do
        exports.tom_interaction:RemoveEAnchor(id)
    end
    entityAnchors[entity] = nil
end


