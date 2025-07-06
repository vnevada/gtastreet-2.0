--[[ Events ]]
RegisterNetEvent("apartments:server:CreateApartment", function(apId)
    local src = source
    Server.Functions.TriggerCallback("0r-apartment:Server:TakeAnEmptyRoom", src, function(apartmentId, roomId)
        if apartmentId and roomId then
            Server.Functions.GetIntoApartmentRoom(src, apartmentId, roomId)
        end
        SetTimeout(1000, function()
            TriggerClientEvent("qb-clothes:client:CreateFirstCharacter", src)
        end)
    end, apId, 2)
end)
