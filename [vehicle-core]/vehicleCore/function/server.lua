-- Lấy ESX như đã fix từ trước
local ESX = exports['es_extended']:getSharedObject()

AddEventHandler('ox_inventory:closedInventory', function(playerId, inventory)
    -- Chỉ xử lý khi ta tìm được tên inventory dạng chuỗi
    local invName

    if type(inventory) == 'string' then
        invName = inventory
    elseif type(inventory) == 'table' then
        -- ox_inventory có thể trả về table; thử lấy trường id/name nếu có
        if type(inventory.id) == 'string' then
            invName = inventory.id
        elseif type(inventory.name) == 'string' then
            invName = inventory.name
        end
    else
        -- number hoặc kiểu khác -> bỏ qua vì không dùng tới
        return
    end

    if not invName then return end

    -- Chỉ care glovebox: id thường có tiền tố 'glove'
    if invName:find('glove', 1, true) then
        local plateNoSpace = invName:gsub('glove', '')
        TriggerClientEvent('VehicleCore:client:CloseTrunk', playerId, plateNoSpace)
    end
end)


lib.callback.register('VehicleCore:callback:IsPlayerOwnedVehicle', function(source, plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or not plate then return false end

    local plateClean = plate:gsub('%s+', '')
    -- tuỳ DB của bạn, ví dụ ESX: owned_vehicles.owner == xPlayer.identifier
    local v = MySQL.single.await('SELECT owner FROM owned_vehicles WHERE REPLACE(plate," ","") = ? LIMIT 1', { plateClean })
    if not v then return false end
    return v.owner == xPlayer.identifier
end)

