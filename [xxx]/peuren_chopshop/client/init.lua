lib = exports.peuren_lib:Core()
lib.LoadLocales()

local loaded = false

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() and not loaded then    
        Dealers.LoadDealers()    
        for _,v in pairs(Config.ItemCarrying) do
            if v.carrying then 
                lib.Inventory.AddCarriableItem(v.item, v.carrying)
            end
        end  
        Jobs.Init()
        loaded = true
    end
end)

RegisterNetEvent('peuren_lib:PlayerLoaded', function()
    if loaded then return end
    Dealers.LoadDealers()
    for _,v in pairs(Config.ItemCarrying) do 
        if v.carrying then 
            lib.Inventory.AddCarriableItem(v.item, v.carrying)
        end
    end  
    Jobs.Init()
    loaded = true
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() and loaded then return end
    Dealers.ClearAllDealers()
end)