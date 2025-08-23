--print('@@ [indicator] patch file LOADED (client)')
-- client/indicators_patch.lua
-- Wrap các API add... của ox_target để auto tạo "mốc" (lib.points) cho dot

local api = require 'client.api'
local reg = require 'client.indicators_registry'

local DEBUG = GetConvarInt('indicator:debug', 0) == 1
local function dprint(...)
  if DEBUG then print('[indicator]', ...) end
end

-- Re-export sau khi thay thế để exports.ox_target:xxx trỏ về hàm mới
local function reExport(name)
  if type(api[name]) == 'function' then
    exports(name, api[name])
    dprint('reExport', name)
  end
end

-- rút bán kính từ options:
-- options có thể là 1 object hoặc 1 mảng các option object
local function pickRadius(options)
  if type(options) ~= 'table' then return nil end
  if options.distance or options.drawDistance then
    return options.distance or options.drawDistance
  end
  if options[1] and type(options[1]) == 'table' then
    return options[1].distance or options[1].drawDistance
  end
  return nil
end

local function registerEntityIndicator(entity, radius)
  if not entity or entity == 0 or not DoesEntityExist(entity) then
    dprint('skip entity (not exist):', entity)
    return
  end
  local id = ('ent:%s'):format(entity)
  local p  = reg.makePoint(id, GetEntityCoords(entity), radius or 2.0)
  if p then
    dprint('add point for entity', entity, 'radius=', radius or 2.0)
    CreateThread(function()
      while DoesEntityExist(entity) do
        Wait(250)
        local pp = reg.items[id]
        if not pp then return end
        pp.coords = GetEntityCoords(entity)
      end
      reg.removePoint(id)
      dprint('entity removed -> point removed', entity)
    end)
  end
end

local function registerZoneIndicator(coords, radius)
  if not coords then return end
  local id = ('zone:%.2f,%.2f,%.2f'):format(coords.x or 0.0, coords.y or 0.0, coords.z or 0.0)
  reg.makePoint(id, coords, radius or 2.0)
  dprint('add point for zone', id, 'radius=', radius or 2.0)
end

-- helper wrap
local function wrap(name, after)
  local fn = api[name]
  if type(fn) ~= 'function' then
    dprint('skip wrap (no fn):', name)
    return
  end

  api[name] = function(...)
    local ret = fn(...)
    local ok, err = pcall(after, ...)
    if not ok then
      dprint('after error in', name, err)
    end
    return ret
  end

  reExport(name)
  dprint('wrapped', name)
end

-- ====== Entity-based ======
-- addEntity(arr, options)
wrap('addEntity', function(arr, options)
  local radius = pickRadius(options)
  if type(arr) ~= 'table' then
    registerEntityIndicator(arr, radius)
  else
    for i = 1, #arr do registerEntityIndicator(arr[i], radius) end
  end
end)

-- addLocalEntity(arr, options)
wrap('addLocalEntity', function(arr, options)
  local radius = pickRadius(options)
  if type(arr) ~= 'table' then
    registerEntityIndicator(arr, radius)
  else
    for i = 1, #arr do registerEntityIndicator(arr[i], radius) end
  end
end)

-- addNetworkedEntity(arr, options)
wrap('addNetworkedEntity', function(arr, options)
  local radius = pickRadius(options)
  if type(arr) ~= 'table' then
    local entity = NetworkGetEntityFromNetworkId(arr)
    registerEntityIndicator(entity, radius)
  else
    for i = 1, #arr do
      local entity = NetworkGetEntityFromNetworkId(arr[i])
      registerEntityIndicator(entity, radius)
    end
  end
end)

-- (Nếu ox_target của bạn có addVehicle/addPed riêng thì vẫn giữ, không có thì wrap sẽ bỏ qua)
wrap('addVehicle', function(arr, options)
  local radius = pickRadius(options)
  if type(arr) ~= 'table' then
    registerEntityIndicator(arr, radius)
  else
    for i = 1, #arr do registerEntityIndicator(arr[i], radius) end
  end
end)

wrap('addPed', function(arr, options)
  local radius = pickRadius(options)
  if type(arr) ~= 'table' then
    registerEntityIndicator(arr, radius)
  else
    for i = 1, #arr do registerEntityIndicator(arr[i], radius) end
  end
end)

-- ====== Zone-based ======
wrap('addBoxZone', function(data)
  local center = data and (data.coords and (data.coords.xyz or data.coords))
  local radius = (data and (data.distance or data.radius)) or 2.0
  if center then registerZoneIndicator(center, radius) end
end)

wrap('addSphereZone', function(data)
  local center = data and (data.coords and (data.coords.xyz or data.coords))
  local radius = (data and (data.distance or data.radius)) or 2.0
  if center then registerZoneIndicator(center, radius) end
end)

wrap('addPolyZone', function(data)
  -- nếu bạn có sẵn center khi đăng ký poly, dùng ở đây
  local center = data and (data.center or data.coords)
  local radius = (data and (data.distance or data.radius)) or 2.0
  if center then registerZoneIndicator(center, radius) end
end)


-- Cho phép đăng ký dot trực tiếp (không phụ thuộc hook)
exports('indicator_registerEntity', function(entity, radius)
  if not entity or entity == 0 then return end
  local r = tonumber(radius) or 2.0
  local id = ('ent:%s'):format(entity)
  local coords = DoesEntityExist(entity) and GetEntityCoords(entity) or nil
  local p = reg.makePoint(id, coords, r)
  if p and DoesEntityExist(entity) then
    CreateThread(function()
      while DoesEntityExist(entity) do
        Wait(250)
        local pp = reg.items[id]
        if not pp then return end
        pp.coords = GetEntityCoords(entity)
      end
      reg.removePoint(id)
    end)
  end
end)
