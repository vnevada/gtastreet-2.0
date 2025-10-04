Bridge = Bridge or {}
Bridge.INV = {}

local function started(name) return GetResourceState(name) == 'started' end
local inv = (Config.Inventory or 'auto'):lower()

if inv == 'auto' then
  if started('ox_inventory') then inv = 'ox'
  elseif started('ps-inventory') then inv = 'ps'
  elseif started('qb-inventory') then inv = 'qb'
  else inv = 'ox' end
end

Bridge.INV.name = inv

if inv == 'ox' then
  Bridge.INV.HasItem    = function(src,i,c) return (exports.ox_inventory:GetItem(src,i,nil,true) or 0) >= (c or 1) end
  Bridge.INV.AddItem    = function(src,i,a) return exports.ox_inventory:AddItem(src,i,a or 1) end
  Bridge.INV.RemoveItem = function(src,i,a) return exports.ox_inventory:RemoveItem(src,i,a or 1) end

elseif inv == 'qb' then
  -- Simple wrappers; replace with your exact qb-inventory API if different
  Bridge.INV.HasItem    = function(src,i,c) return exports['qb-inventory']:HasItem(src,i,c or 1) end
  Bridge.INV.AddItem    = function(src,i,a) return exports['qb-inventory']:AddItem(src,i,a or 1) end
  Bridge.INV.RemoveItem = function(src,i,a) return exports['qb-inventory']:RemoveItem(src,i,a or 1) end

elseif inv == 'ps' then
  Bridge.INV.HasItem    = function(src,i,c) return exports['ps-inventory']:HasItem(src,i,c or 1) end
  Bridge.INV.AddItem    = function(src,i,a) return exports['ps-inventory']:AddItem(src,i,a or 1) end
  Bridge.INV.RemoveItem = function(src,i,a) return exports['ps-inventory']:RemoveItem(src,i,a or 1) end

elseif inv == 'custom' then
  Bridge.INV.HasItem    = Config.CustomInventory.HasItem
  Bridge.INV.AddItem    = Config.CustomInventory.AddItem
  Bridge.INV.RemoveItem = Config.CustomInventory.RemoveItem
end
