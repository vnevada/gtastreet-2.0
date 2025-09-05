-- client/indicators_registry.lua
-- Registry điểm dot tối giản, tự tick khoảng cách mỗi frame

local items = {}  -- id -> { coords=vec3, distance=number, __visible=bool, _run=bool }

local DEBUG = GetConvarInt('indicator:debug', 0) == 1
local function dprint(...) if DEBUG then print('[indicator:reg]', ...) end end

local function makePoint(id, coords, radius)
  if not coords then return nil end

  local p = {
    coords    = coords,
    distance  = radius or 2.0,
    __visible = false,
    _run      = true
  }
  items[id] = p
  dprint('makePoint', id, ('dist=%.2f'):format(p.distance))

  CreateThread(function()
    local lastLog = 0
    while items[id] == p and p._run do
      local ped   = PlayerPedId()
      local ppos  = GetEntityCoords(ped)
      local dist  = #(ppos - p.coords)
      local vis   = dist <= (p.distance or 2.0)

      if vis ~= p.__visible then
        p.__visible = vis
        dprint('flip', id, 'visible=', vis, ('dist=%.2f'):format(dist))
      end

      if DEBUG and (GetGameTimer() - lastLog > 1000) then
        dprint('tick', id, ('dist=%.2f'):format(dist))
        lastLog = GetGameTimer()
      end

      Wait(0)
    end
    dprint('stop', id)
  end)

  return p
end

local function removePoint(id)
  local p = items[id]
  if p then
    p._run = false
    items[id] = nil
    dprint('removePoint', id)
  end
end

local function each()
  return pairs(items)
end

return {
  makePoint   = makePoint,
  removePoint = removePoint,
  items       = items,
  each        = each,
}
