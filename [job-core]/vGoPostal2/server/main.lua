lib.callback.register('GoPostal:callback:SetEntityStateBag', function(source, entity, statebag, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        if type(entity) == 'number' then
            entity = NetworkGetEntityFromNetworkId(entity)
            if DoesEntityExist(entity) then
                Entity(entity).state:set(statebag, data, true)
                return true
            end
        end
        
        if type(entity) == 'string' then
            local plate = entity
            for i, v in pairs(GetAllVehicles()) do
                if Trim(GetVehicleNumberPlateText(v)) == Trim(plate) then
                    Entity(v).state:set(statebag, data, true)
                    return true
                end 
            end
        end
    end
    return false
end)

lib.callback.register('GoPostal:callback:CheckVehicleRental', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        for i, v in pairs(GetAllVehicles()) do
            local VehicleData = Entity(v).state.GoPostal
            if VehicleData then
                if Trim(GetVehicleNumberPlateText(v)) == ('GP%s'):format(source) or VehicleData.Starter == Player(source).state.playerName then
                    return true
                end
            end
        end
    end
    return false
end)

lib.callback.register('GoPostal:callback:GetPlayerLevel', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local response = MySQL.query.await('SELECT ParcelCount FROM users WHERE identifier = ?', {xPlayer.identifier})
        return response[1].ParcelCount or 0
    end
end)