-- peuren_chopshop/client/adapter/tom_target.lua
-- Bridge đơn giản: lib.Target.* -> tom_interaction (chỉ cover AddEntity/RemoveEntity cho PED)-- Bridge đơn giản: lib.Target.* -> tom_interaction (chỉ cover AddEntity/RemoveEntity cho PED)-- Bridge đơn giản: lib.Target.* -> tom_interaction (chỉ cover AddEntity/RemoveEntity cho PED)

if not lib then lib = {} end
lib.Target = lib.Target or {}

local entityAnchors = {}   -- [entity] = { anchorId1, anchorId2, ... }

local function safeTable(t) return (type(t) == 'table') and t or {} end

--- AddEntity(entity, options, radius)
--- options: { { label/name, onSelect(data), canInteract?(data), distance? }, ... }

-- ========= AddEntity / RemoveEntity =========
function lib.Target.AddEntity(entity, options, radius)
    if not entity or not DoesEntityExist(entity) then return nil end
    options = safeTable(options)

    local ids = {}
    for _, opt in ipairs(options) do
        local label = opt.label or opt.name or "Interact"
        local rad   = radius or opt.distance or 2.0

        local id = exports.tom_interaction:AddEAnchorAtEntity(entity, label, {
            radius         = rad,
            maxVisibleDist = (opt.distance or radius or 2.0) + 3.0,
            requireLos     = true,               -- tránh mất E khi có vật cản nhỏ
            prompt         = "[E] " .. label,
            callback       = function()
                -- tôn trọng canInteract nếu có
                local data = { entity = entity }
                if opt.canInteract and opt.canInteract(data) == false then return end
                if opt.onSelect then opt.onSelect(data) end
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
    local arr = entityAnchors[entity]
    if not arr then return end
    for _, id in ipairs(arr) do
        exports.tom_interaction:RemoveEAnchor(id)
    end
    entityAnchors[entity] = nil
end


