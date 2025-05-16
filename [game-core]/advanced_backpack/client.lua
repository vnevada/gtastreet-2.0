local bagEquipped, bagObj
local hash = 'p_michael_backpack_s'
local ox_inventory = exports.ox_inventory
local ped = cache.ped

local function PutOnBag()
    local x, y, z = table.unpack(GetOffsetFromEntityInWorldCoords(ped,0.0,3.0,0.5))
    lib.requestModel(hash, 100)
    bagObj = CreateObjectNoOffset(hash, x, y, z, true, false)
    AttachEntityToEntity(bagObj, ped, GetPedBoneIndex(ped, 24818), 0.07, -0.11, -0.05, 0.0, 90.0, 175.0, true, true, false, true, 1, true)
    bagEquipped = true
end

local function RemoveBag()
    if DoesEntityExist(bagObj) then
        DeleteObject(bagObj)
    end
    SetModelAsNoLongerNeeded(hash)
    bagObj = nil
    bagEquipped = nil
end

AddEventHandler('ox_inventory:updateInventory', function(changes)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        for k, v in pairs(changes) do
            if type(v) == 'table' then
                local count = ox_inventory:Search('count', 'backpack')
                if count > 0 and (not bagEquipped or not bagObj) then
                    PutOnBag()
                elseif count < 1 and bagEquipped then
                    RemoveBag()
                end
            end
            if type(v) == 'boolean' then
                local count = ox_inventory:Search('count', 'backpack')
                if count < 1 and bagEquipped then
                    RemoveBag()
                end
            end
        end
    end
end)

lib.onCache('ped', function(value)
    ped = value
end)

lib.onCache('vehicle', function(value)
    if GetResourceState('ox_inventory') ~= 'started' then return end
    if value then
        RemoveBag()
    else
        local count = ox_inventory:Search('count', 'backpack')
        if count and count >= 1 then
            PutOnBag()
        end
    end
end)

function CheckBackpack()
    local results = false
    local count = 0
    for i, v in pairs(exports.ox_inventory:GetPlayerItems()) do
        if v.name == 'backpack' then
            count += 1
            if count > 1 then
                results = true
            end
        end
    end
    return results
end

exports('openBackpack', function(data, slot)

    local res = CheckBackpack()
    if res then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 12000, 'error', 'Không có Bait Lura', 'Bạn không thể sử dụng Balo khi có 2 Balo trở lên ở trên người.') end



    if not slot?.metadata?.identifier then
        local identifier = lib.callback.await('advanced_backpack:getNewIdentifier', 100, data.slot)
        ox_inventory:openInventory('stash', 'bag_'..identifier)
    else
        TriggerServerEvent('advanced_backpack:openBackpack', slot.metadata.identifier)
        ox_inventory:openInventory('stash', 'bag_'..slot.metadata.identifier)
    end
end)