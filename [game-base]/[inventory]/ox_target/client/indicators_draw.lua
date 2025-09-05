--print('@@ [indicator] draw file LOADED (client)')

local reg = require 'client.indicators_registry'

-- ==== Fallback registry (nếu lib của bạn không có upsert/remove/each) ====
do
  local ok_each = reg and type(reg.each) == 'function'
  local ok_up   = reg and (reg.upsert or reg.add or reg.set or reg.put)
  local ok_rm   = reg and (reg.remove or reg.del or reg.delete)

  if not ok_each or not ok_up or not ok_rm then
    --print('[indicator] Using internal fallback registry')
    local store = {}

    -- upsert/remove
    local function _upsert(id, payload) store[id] = payload end
    local function _remove(id) store[id] = nil end

    -- iterator each()
    local function _each()
      local iter, tbl, key = pairs(store)
      return function()
        key = select(1, iter(tbl, key))
        if key ~= nil then return key, store[key] end
      end
    end

    reg = {
      upsert = _upsert,
      remove = _remove,
      each   = _each,
    }
  end
end

-- ==== Exports cho resource khác gọi ====
exports('AddIndicatorDot', function(id, coords, opts)
  opts = opts or {}
  reg.upsert(id, {
    coords   = coords,                 -- vec3(...)
    distance = opts.distance or 2.0,   -- tầm hiển thị label
    zOffset  = opts.zOffset            -- nâng/hạ dot theo từng điểm
  })
  -- log nhẹ để bạn thấy được gọi
  -- print(('[indicator] AddIndicatorDot id=%s dist=%.2f zOff=%s'):formattostring(id), opts.distance or 2.0, tostring(opts.zOffset)))
end)

exports('RemoveIndicatorDot', function(id)
  reg.remove(id)
  --print(('[indicator] RemoveIndicatorDot id=%s'):format(tostring(id)))
end)



-- ===== Config gọn =====
local DOT_SIZE    = 0.010     -- 0.006–0.012 tuỳ mắt
local DOT_ALPHA   = 220       -- 0..255, độ đậm
local DOT_OFFSETZ = 0.95      -- cao ngang ngực khi không lấy được bone
local COLOR_R, COLOR_G, COLOR_B = 0, 180, 255

local DEBUG = GetConvarInt('indicator:debug', 0) == 1
local function dprint(...) if DEBUG then print('[indicator:draw]', ...) end end

local function isScreenVisible(c)
  local onScreen, sx, sy = GetScreenCoordFromWorldCoord(c.x, c.y, c.z)
  return onScreen and sx > 0 and sx < 1 and sy > 0 and sy < 1
end

-- nạp texture 1 lần (sprite có bo góc)
local function ensureTex(dict)
  if not HasStreamedTextureDictLoaded(dict) then
    RequestStreamedTextureDict(dict, true)
    while not HasStreamedTextureDictLoaded(dict) do Wait(0) end
  end
end
ensureTex('commonmenu')

-- VẼ DOT BO GÓC (sprite 2D) - KHÔNG ANIMATION
local function drawRoundedDot(worldPos, alpha, size)
  local onScreen, sx, sy = GetScreenCoordFromWorldCoord(worldPos.x, worldPos.y, worldPos.z)
  if not onScreen then return end

  local h = size or DOT_SIZE
  local rw, rh = GetActiveScreenResolution()
  local w = h * (rh / rw) -- bù tỉ lệ để thật sự vuông

  DrawSprite('commonmenu', 'gradient_nav', sx, sy, w, h, 0.0, COLOR_R, COLOR_G, COLOR_B, alpha or DOT_ALPHA)
end

-- Lấy điểm giữa ngực ped từ id 'ent:<handle>' nếu có
local function getMidChestPos(id, fallback)
  local pos = fallback
  if type(id) == 'string' and id:sub(1,4) == 'ent:' then
    local ent = tonumber(id:sub(5))
    if ent and DoesEntityExist(ent) and IsEntityAPed(ent) then
      local bone = GetPedBoneIndex(ent, 0x60F1) -- SKEL_Spine3
      if bone and bone ~= -1 then
        local bc = GetPedBoneCoords(ent, bone, 0.0, 0.0, 0.0)
        if bc then pos = bc end
      end
    end
  end
  return pos
end

-- Vẽ chữ 2D ngay trên màn hình
local function drawText2D(sx, sy, msg, a)
  SetTextFont(4)                 -- font gọn
  SetTextProportional(0)
  SetTextScale(0.25, 0.25)       -- cỡ chữ
  SetTextColour(255, 255, 255, a or 220)
  SetTextOutline()
  SetTextCentre(true)
  BeginTextCommandDisplayText('STRING')
  AddTextComponentSubstringPlayerName(msg)
  EndTextCommandDisplayText(sx, sy)
end

CreateThread(function()
  while true do
    local any = false
    for _ in reg.each() do any = true break end
    if not any then Wait(250) goto continue end

    Wait(0)
    local ped  = PlayerPedId()
    local ppos = GetEntityCoords(ped)

    local cnt, drawn = 0, 0
    for id, p in reg.each() do
      if p and p.coords then
        cnt = cnt + 1

        -- Khoảng cách hiển thị: cho phép nhìn xa hơn một chút
        local maxDist = (p.distance or 2.0)
        local dist    = #(ppos - p.coords)

        if dist <= maxDist * 1.0 then
          -- Lấy vị trí giữa thân (hoặc fallback ngang ngực)
          local zOff = (p.zOffset ~= nil) and p.zOffset or DOT_OFFSETZ
          local targetPos = getMidChestPos(id, vec3(p.coords.x, p.coords.y, p.coords.z + zOff))
          if isScreenVisible(targetPos) then
            -- KHÔNG PULSE, KHÔNG FADE: alpha cố định
            drawRoundedDot(targetPos, DOT_ALPHA, DOT_SIZE)
            drawn = drawn + 1

            -- Nếu lại gần (<= p.distance) thì vẽ chữ
            if dist <= (p.distance or 1.0) then
            local onScreen, sx, sy = GetScreenCoordFromWorldCoord(targetPos.x, targetPos.y, targetPos.z)
            if onScreen then
                drawText2D(sx, sy + 0.025, '<font face="Roboto">~b~Giữ ALT~s~ để tương tác</font>', 255)
            end
            end
          end
        end
      end
    end

    if DEBUG then dprint(('points=%d drawn=%d'):format(cnt, drawn)) end
    ::continue::
  end
end)
