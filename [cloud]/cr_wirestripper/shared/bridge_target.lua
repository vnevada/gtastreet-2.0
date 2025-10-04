Bridge = Bridge or {}
Bridge.TARGET = {}

local function started(name) return GetResourceState(name) == 'started' end
local t = (Config.Target or 'auto'):lower()
if t == 'auto' then
  if started('ox_target') then t = 'ox_target'
  elseif started('qb-target') then t = 'qb-target'
  else t = 'ox_target' end
end

Bridge.TARGET.name = t

function Bridge.TARGET.addModel(models, option)
  if t == 'ox_target' then
    exports.ox_target:addModel(models, { option })
  elseif t == 'qb-target' then
    exports['qb-target']:AddTargetModel(models, {
      options = { {
        icon = option.icon or 'fa-regular fa-hand',
        label = option.label or 'Interact',
        action = function(entity)
          option.onSelect({ entity = entity })
        end,
        canInteract = option.canInteract or function() return true end
      } },
      distance = option.distance or 2.0
    })
  end
end
