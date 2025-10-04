Bridge = Bridge or {}
Bridge.DISPATCH = {}

local function started(name) return GetResourceState(name) == 'started' end

-- Backward compatible with older configs using 'mode'
local mode = (Config.Dispatch and Config.Dispatch.mode or 'client_export')
mode = tostring(mode):lower()
Bridge.DISPATCH.mode = mode

local function dbg(fmt, ...)
  if (Config.Dispatch and Config.Dispatch.debug) or Config.Debug then
    print(("[wirestrip:dispatch] " .. fmt):format(...))
  end
end

local function basePayload(vec)
  return {
    coords  = vec,
    title   = (Config.Dispatch and Config.Dispatch.title)   or 'Suspicious Activity',
    message = (Config.Dispatch and Config.Dispatch.message) or 'Possible theft in progress.',
    code    = (Config.Dispatch and Config.Dispatch.code)    or '10-90',
    radius  = (Config.Dispatch and Config.Dispatch.radius)  or 45.0
  }
end

-- SERVER: called by server/main.lua
function Bridge.DISPATCH.serverAlert(src, vec)
  -- chance gate
  local chance = (Config.Dispatch and Config.Dispatch.chance) or 0
  if chance <= 0 or math.random(1,100) > chance then
    return
  end

  if mode == 'none' then
    dbg("mode=none; skipping alert")
    return
  end

  local base = basePayload(vec)

  if mode == 'client_export' then
    -- ps-dispatch via escrowed client export
    if GetResourceState((Config.Dispatch.exportRes or 'ps-dispatch')) ~= 'started' then
      dbg('ps-dispatch not started; skipping client export')
      return
    end
    TriggerClientEvent('cr_wirestripper:dispatch', src, { x = vec.x + 0.0, y = vec.y + 0.0, z = vec.z + 0.0 })
    dbg('client_export -> cr_wirestripper:dispatch sent')

  elseif mode == 'server_event' then
    -- Generic server-side event (ps-dispatch style payload)
    local evt = Config.Dispatch.eventName or 'ps-dispatch:server:notify'
    TriggerEvent(evt, {
      coords  = base.coords,
      code    = base.code,
      title   = base.title,
      message = base.message,
      radius  = base.radius
    })
    dbg('server_event -> %s fired', evt)

  elseif mode == 'cd_dispatch' then
    -- CodeSign CD_Dispatch (server event)
    if not started('cd_dispatch') then
      dbg('cd_dispatch not started')
      return
    end

    local payload = {
      job_table = Config.Dispatch.jobs or { 'police' },
      coords    = base.coords,
      title     = Config.Dispatch.title   or '10-90 - Suspicious Activity',
      message   = Config.Dispatch.message or 'Suspicious activity reported.',
      flash     = Config.Dispatch.flash   or 0,
      unique_id = tostring(math.random(111111, 999999)),
      sound     = Config.Dispatch.sound   or 1,
      blip      = Config.Dispatch.blip    or {
        sprite = 431, scale = 1.2, colour = 3, flashes = false,
        text = '911 - Suspicious Activity', time = 5, radius = 0
      }
    }

    TriggerEvent('cd_dispatch:AddNotification', payload)
    dbg('cd_dispatch -> AddNotification fired')

  elseif mode == 'custom' then
    -- Flexible path for any dispatch. Two options:
    -- A) CustomServer function (full control)
    if type(Config.Dispatch.CustomServer) == 'function' then
      local ok, err = pcall(Config.Dispatch.CustomServer, src, vec, base)
      if not ok then dbg('CustomServer error: %s', tostring(err)) end
      return
    end

    -- B) customEvent + (optional) buildPayload
    local evt = Config.Dispatch.customEvent
    if not evt or evt == '' then
      dbg('custom mode: no customEvent provided')
      return
    end

    local payload = base
    if type(Config.Dispatch.buildPayload) == 'function' then
      local ok, out = pcall(Config.Dispatch.buildPayload, src, vec, base)
      if ok and type(out) == 'table' then payload = out else dbg('buildPayload failed; using base') end
    end

    TriggerEvent(evt, payload)
    dbg('custom -> %s fired', evt)

  else
    dbg('unknown mode: %s', tostring(mode))
  end
end

-- CLIENT export name helper for ps-dispatch (used by escrowed client)
function Bridge.DISPATCH.clientExport()
  return (Config.Dispatch.exportRes or 'ps-dispatch'), (Config.Dispatch.exportFn or 'SuspiciousActivity')
end
