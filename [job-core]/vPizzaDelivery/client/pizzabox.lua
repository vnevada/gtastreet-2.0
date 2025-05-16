local ox_inventory = exports.ox_inventory

local PizzaBox = {
    Model = `prop_pizza_box_02`,
    Dict = 'anim@heists@box_carry@',
    Anim = 'idle',
    Entity = nil,
}

function ResyncObject()
    if ox_inventory:GetItemCount(Config.PizzaBox.Item) > 0 then
        AddObject()
    else
        RemoveObject()
    end
end

function AddObject()
    local x, y, z = table.unpack(GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0,3.0,0.5))
    lib.requestModel(PizzaBox.Model, 100)
    PizzaBox.Entity = CreateObjectNoOffset(PizzaBox.Model, x, y, z, true, false)
    AttachEntityToEntity(PizzaBox.Entity, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 28422), 0.0100,-0.1000, -0.1590, 20.0000007, 0.0, 0.0, true, true, false, true, 0, true)
    lib.requestAnimDict(PizzaBox.Dict)
    TaskPlayAnim(PlayerPedId(), PizzaBox.Dict, PizzaBox.Anim, 5.0, 5.0, -1, 51, 0, 0, 0, 0)
    SetModelAsNoLongerNeeded(PizzaBox.Model)

    while DoesEntityExist(PizzaBox.Entity) do
        if not IsEntityPlayingAnim(PlayerPedId(), PizzaBox.Dict, PizzaBox.Anim, 3) then
            TaskPlayAnim(PlayerPedId(), PizzaBox.Dict, PizzaBox.Anim, 5.0, 5.0, -1, 51, 0, 0, 0, 0)
        end
        Wait(1000)
    end
    RemoveAnimDict(PizzaBox.Dict)
end

function RemoveObject()
    if DoesEntityExist(PizzaBox.Entity) then
        DeleteObject(PizzaBox.Entity)
    end
    SetModelAsNoLongerNeeded(PizzaBox.Model)
    ClearPedSecondaryTask(PlayerPedId())
    PizzaBox.Entity = nil

    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) and GetEntityModel(v) == PizzaBox.Model then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end

AddEventHandler('ox_inventory:updateInventory', function(changes)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        for k, v in pairs(changes) do
            if type(v) == 'table' then
                local count = ox_inventory:Search('count', Config.PizzaBox.Item)
                if count > 0 and not PizzaBox.Entity then
                    AddObject()
                elseif count < 1 and PizzaBox.Entity then
                    RemoveObject()
                end
            end
            if type(v) == 'boolean' then
                local count = ox_inventory:Search('count', Config.PizzaBox.Item)
                if count < 1 and PizzaBox.Entity then
                    RemoveObject()
                end
            end
        end
    end
end)

AddEventHandler('onClientResourceStart', function (resourceName)
    if(GetCurrentResourceName() ~= resourceName) then
      return
    end

    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) and GetEntityModel(v) == PizzaBox.Model then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
    
    local count = ox_inventory:GetItemCount(Config.PizzaBox.Item)

    if count > 0 and not PizzaBox.Entity then
        AddObject()
    elseif count < 1 and PizzaBox.Entity then
        RemoveObject()
    end
end)