local ox = exports.ox_inventory

local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)


function StringTrim(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end


local function SetPlayerKeys(playerId, plate)
    print('Debug Plate:', plate, playerId)
    ox:AddItem(playerId, 'vehiclekey', 1, {
        description = 'Chìa khóa xe ' .. plate,
        plate = plate
    })
end
exports('SetPlayerKeys', SetPlayerKeys)


RegisterNetEvent('VehicleControl:server:SetPlayerKeys', function(playerId, plate)
    print('Debug Plate:', plate, playerId)
    ox:AddItem(playerId, 'vehiclekey', 1, {
        description = 'Chìa khóa xe '.. plate,
        plate = plate})
end)

RegisterServerEvent('VehicleControl:server:RemoveKeyByPlate')
AddEventHandler('VehicleControl:server:RemoveKeyByPlate', function(plate)
    local playerId = source
    local playerInventory = exports.ox_inventory:GetInventory(playerId)
    if playerInventory then
        for _, item in ipairs(playerInventory.items) do
            -- vCore.Util.dumpTable(item.metadata)
            if item.name == 'vehiclekey' and item.metadata and item.metadata.plate == plate then
                ox:RemoveItem(playerId, item.name, 1, item.metadata, item.slot)
                return
            end
        end
    end
    print(string.format('Vehicle key for plate %s not found in player %s inventory.', plate, playerId))
end)

RegisterServerEvent('VehicleControl:server:RemovePlayerKeys', function(playerId, slot)
    exports.ox_inventory:RemoveItem(playerId, 'vehiclekey', 1, nil, slot)
end)

RegisterNetEvent('VehicleControl:server:GiveKeyAfterHack', function(plate)
    local src = source
    if type(plate) ~= 'string' then return end

    plate = plate:gsub('%s+', '')
    if plate == '' then return end

    local count = exports.ox_inventory:Search(src, 'count', 'vehiclekey', { plate = plate }) or 0
    if count > 0 then return end

    exports.ox_inventory:AddItem(src, 'vehiclekey', 1, {
        plate = plate,
        description = ('Chìa khóa xe %s'):format(plate)
    })
end)


-- Citizen.CreateThread(function()
--     while true do
--         Wait(1)
--         local vehicle = GetAllVehicles()
--         for i, v in pairs(vehicle) do
--             if GetPedInVehicleSeat(v, -1) == 0 and Entity(v).state.Locked == true then
--                 SetVehicleDoorsLocked(v, 2)
--             end
--         end
--     end
-- end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    TriggerClientEvent('VehicleControl:client:RemoveKey', playerId, 'DRVT' .. playerId)
end)

RegisterServerEvent('VehicleControl:server:LockVehicle', function(boolen, plate)

    for i, v in pairs(GetAllVehicles()) do
        if GetVehicleNumberPlateText(v) == plate then
            Entity(v).state:set('Locked', true, true)
            TriggerClientEvent('VehicleControl:client:LockVehicle', -1, true, plate)
            if boolen then
                SetVehicleDoorsLocked(v, 2)
            else
                SetVehicleDoorsLocked(v, 1)
            end
        end
    end
end)

RegisterNetEvent('vehicleControl:server:EjectPlayer', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(source)
    TriggerClientEvent('vehicleControl:client:EjectPlayer', playerId, xPlayer.getName())
end)

RegisterNetEvent('vehicleControl:server:LockPickFail', function(vehicleName, street)
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.factionCategory == 'police' then
            if Player(v).state.RobberyNotice then
                TriggerClientEvent('ContainerRobbery:client:SendClientMessage', v, ('~r~[CCTV]~w~ Phương tiện %s đang bị bẻ khóa tại %s.'):format(vehicleName, street))
                count = count + 1
            end
        end
    end
end)


local allEvents = {
    ["VehicleControl:server:SetVehicleLocked"] = false,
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

RegisterServerEvent('VehicleControl:server:SetVehicleLocked', function(plate, boolen)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local vehicle = GetAllVehicles()
    for i = 1, #vehicle do
        if StringTrim(GetVehicleNumberPlateText(vehicle[i])) == StringTrim(plate) then
            if boolen then SetVehicleDoorsLocked(vehicle[i], 2)
            else           SetVehicleDoorsLocked(vehicle[i], 1)
            end
            Entity(vehicle[i]).state:set('Locked', boolen, true)
        end
    end
end)