Bridge = Bridge or {}
Bridge.MENU = {}

local function started(name) return GetResourceState(name) == 'started' end
local m = (Config.Menu or 'auto'):lower()
if m == 'auto' then
  if started('ox_lib') then m = 'ox_lib'
  elseif started('qb-menu') then m = 'qb-menu'
  else m = 'ox_lib' end
end

Bridge.MENU.name = m

function Bridge.MENU.confirmStart(cb)
  if m == 'ox_lib' then
    local ok = lib.alertDialog({
      header = 'Strip Wiring',
      content = 'Proceed to strip the wiring?',
      centered = true,
      cancel = true
    })
    cb(ok == 'confirm')
  elseif m == 'qb-menu' then
    TriggerEvent('qb-menu:client:openMenu', {
      { header = 'Strip Wiring', isMenuHeader = true },
      { header = 'Start', txt = 'Begin stripping', params = { event = 'cr_wirestripper:_cb', args = true } },
      { header = 'Cancel', params = { event = 'cr_wirestripper:_cb', args = false } },
    })
    RegisterNetEvent('cr_wirestripper:_cb', function(choice)
      cb(choice and true or false)
      -- close menu if needed
    end)
  else
    cb(true) -- no UI, auto-confirm
  end
end
