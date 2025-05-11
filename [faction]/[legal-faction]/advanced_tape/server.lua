local allEvents = {
    ["AdvancedTape:server:CreateObject"]     = false,
    ["AdvancedTape:server:UpdateObject"]     = false,
    ["AdvancedTape:server:RemoveObject"]     = false,

}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterServerEvent('AdvancedTape:server:CreateObject', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local object = CreateObjectNoOffset(data.model, data.posX, data.posY, data.posZ, true, true, false)
    SetEntityRotation(object, data.rotX, data.rotY, data.rotZ)
    -- SetEntityHeading(object, data.heading)
    FreezeEntityPosition(object, true)
    Entity(object).state:set('Deployed', Player(source).state.playerName)
end)

RegisterServerEvent('AdvancedTape:server:UpdateObject', function(entity, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        SetEntityCoords(entity, data.posX, data.posY, data.posZ)
        SetEntityRotation(entity, data.rotX, data.rotY, data.rotZ)
        -- SetEntityHeading(entity, data.heading)
        Entity(entity).state:set('Deployed', Player(source).state.playerName)
    end
end)

RegisterServerEvent('AdvancedTape:server:RemoveObject', function(entity, entity2)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    if DoesEntityExist(NetworkGetEntityFromNetworkId(entity)) then
        DeleteEntity(NetworkGetEntityFromNetworkId(entity))
    end
end)

if Config.StopResources.RemoveObject then
    AddEventHandler('onResourceStop', function()
        for _, entity in pairs(GetAllObjects()) do
            for object, _ in pairs(Config.Object) do
                if GetEntityModel(entity) == object then
                    DeleteEntity(entity)
                end
            end
        end
    end)
end