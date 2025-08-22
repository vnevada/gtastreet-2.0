-- client/test_dot.lua
local test = { ped = nil }

local function spawnPedNearPlayer(model)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)

    model = type(model) == 'number' and model or GetHashKey(model)
    RequestModel(model); while not HasModelLoaded(model) do Wait(0) end

    local npc = CreatePed(4, model, coords.x + 1.2, coords.y, coords.z, heading, false, false)
    SetEntityInvincible(npc, true)
    FreezeEntityPosition(npc, true)
    SetBlockingOfNonTemporaryEvents(npc, true)
    SetModelAsNoLongerNeeded(model)
    return npc
end

RegisterCommand('testdotped', function()
    -- clear cũ nếu có
    if test.ped and DoesEntityExist(test.ped) then
        exports.ox_target:removeLocalEntity(test.ped)
        DeleteEntity(test.ped)
        test.ped = nil
    end

    -- 1) spawn 1 ped local ngay cạnh bạn
    local npc = spawnPedNearPlayer('a_m_m_business_01')
    test.ped = npc

    -- 2) addLocalEntity qua ox_target (đây là điểm mấu chốt để patch của bạn hook vào)
    exports.ox_target:addLocalEntity(npc, {
    {
        name = ('test:ped:%s'):format(npc),
        icon = 'fa-solid fa-circle-info',
        label = 'Hello dot!',
        distance = 5.0, -- tăng để dễ thấy
        onSelect = function(data)
        print('[testdot] onSelect fired for entity', data and data.entity)
        end
    }
    })
    exports.ox_target:indicator_registerEntity(npc, 5.0)
    print('[testdot] spawned NPC & added target -> lại gần ~5m sẽ thấy dot xanh.')
    end, false)

RegisterCommand('testdotremove', function()
    if test.ped and DoesEntityExist(test.ped) then
        exports.ox_target:removeLocalEntity(test.ped)
        DeleteEntity(test.ped)
        print('[testdot] removed NPC + target')
    else
        print('[testdot] nothing to remove')
    end
    test.ped = nil
end, false)

-- (tuỳ chọn) test zone nhanh
RegisterCommand('testdotzone', function()
    local p = PlayerPedId()
    local c = GetEntityCoords(p)
    exports.ox_target:addSphereZone({
        coords   = vec3(c.x + 1.5, c.y, c.z),
        radius   = 1.2,
        distance = 2.0,
        options  = {
            {
                name = 'test:zone',
                icon = 'fa-solid fa-bullseye',
                label = 'Hello zone!',
                onSelect = function() print('[testdot] zone selected') end
            }
        }
    })
    print('[testdot] created sphere zone ~1.5m bên phải bạn, lại gần sẽ thấy dot.')
end, false)

-- Debug: đếm & liệt kê points
RegisterCommand('dotstats', function()
  local reg = require 'client.indicators_registry'
  local n = 0
  for id, p in reg.each() do
    n = n + 1
    print(('[dotstats] #%d id=%s vis=%s dist=%.2f coords=(%.2f,%.2f,%.2f)'):
      format(n, id, tostring(p.__visible), p.distance, p.coords.x, p.coords.y, p.coords.z))
  end
  print('[dotstats] total points =', n)
end, false)
