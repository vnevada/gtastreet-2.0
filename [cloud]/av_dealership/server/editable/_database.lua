
ESX = exports["es_extended"]:getSharedObject()

-- Triggered when a vehicle is bought/rented and we need to add it to DB
function saveVehicle(playerId, model, plates, preowned, dealer, mods, netId)
    dbug('saveVehicle(playerId, dealer, model, plates, preowned?)', playerId, dealer, model, plates, preowned)
    local category = vehicle_data[model]['category']
    local type = category and Config.Types[category] or nil
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if not type then type = Config.DefaultType end
    if preowned then
        local exists = MySQL.single.await('SELECT * FROM '..Database.VehiclesTable..' WHERE '..Database.OwnerColumn..' = ? AND '..Database.PlatesColumn..' = ?', {
            dealer, plates
        })
        if exists then
            if Config.Framework == "qb" or Config.Framework == "qbox" then
                local Player = getPlayer(playerId)
                MySQL.update('UPDATE '..Database.VehiclesTable..' SET license = ?, '..Database.OwnerColumn..' = ?, status = 0 WHERE '..Database.PlatesColumn..' = ?', {
                    Player.PlayerData.license,
                    Player.PlayerData.citizenid,
                    plates
                }, function()
                    TriggerClientEvent("av_dealership:notification",playerId, Lang['title'], Lang['vehicle_purchased'], "success")
                end)
            elseif Config.Framework == "esx" then
                local identifier = getIdentifier(playerId)
                local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
                local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
                local sqlid = pData[1].id

                MySQL.update('UPDATE vehicle_core set identifier = ? WHERE plate = ?', {
                    sqlid,
                    plates
                }, function()
                end)

                MySQL.update('UPDATE '..Database.VehiclesTable..' SET '..Database.OwnerColumn..' = ? WHERE '..Database.PlatesColumn..' = ?', {
                    identifier,
                    plates
                }, function()
                    TriggerClientEvent("av_dealership:notification",playerId, Lang['title'], Lang['vehicle_purchased'], "success")
                end)
            else
                warn("If using custom Framework make sure to modify server/editable/_database.lua")
            end
        else
            warn(dealer.." tried to sold/rent a pre owned vehicle but it doesn't exist in "..Database.VehiclesTable..", plates: "..plates.."^7")
            warn(dealer.." tried to sold/rent a pre owned vehicle but it doesn't exist in "..Database.VehiclesTable..", plates: "..plates.."^7")
        end
    else
        if Config.Framework == "qb" or Config.Framework == "qbox" then
            local Player = getPlayer(playerId)
            if Player then
                MySQL.insert('INSERT INTO '..Database.VehiclesTable..' (license, citizenid, vehicle, hash, mods, '..Database.PlatesColumn..', state) VALUES (?, ?, ?, ?, ?, ?, ?)', {
                    Player.PlayerData.license,
                    Player.PlayerData.citizenid,
                    model,
                    GetHashKey(model),
                    mods and json.encode(mods) or {},
                    plates,
                    0
                })
                TriggerClientEvent("av_dealership:notification",playerId, Lang['title'], Lang['vehicle_purchased'], "success")
            end
        elseif Config.Framework == "esx" then
            local identifier = getIdentifier(playerId)
            if identifier then
                PortTovCore_Vehicle(playerId, model, plates, preowned, dealer, mods, netId)
                
                -- MySQL.insert('INSERT INTO '..Database.VehiclesTable..' (owner, '..Database.PlatesColumn..', mods, status, type, model) VALUES (?, ?, ?, ?, ?, ?)', {
                --     identifier,
                --     plates,
                --     mods and json.encode(mods) or {},
                --     0,
                --     'personal',
                --     model
                -- })
                TriggerClientEvent("av_dealership:notification",tonumber(playerId), Lang['title'], Lang['vehicle_purchased'], "success")
            end
        else
            warn("If using custom Framework make sure to modify server/editable/_database.lua")

        end
    end
    giveKeys(playerId, vehicle, plates)
end

-- Triggered when we repossess a vehicle, buy a pre owned from a player or a rental is expired
function changeVehicleOwner(owner, newOwnerLicense, newOwnerCid, plates)
    dbug('changeVehicleOwner(owner, newOwnerLicense, newOwnerCid, plates)', owner, newOwnerLicense, newOwnerCid, plates)
    if not newOwnerLicense or not plates then return end

    


    if Config.Framework == "qb" or Config.Framework == "qbox" then
        MySQL.update(
        'UPDATE ' ..
        Database.VehiclesTable ..
        ' SET license = ?, ' .. Database.OwnerColumn .. ' = ? WHERE ' .. Database.PlatesColumn .. ' = ?', {
            newOwnerLicense,
            newOwnerCid,
            plates
        }, function() end)
    elseif Config.Framework == "esx" then
        
        if Config.Debug then
            print('av_ run here 1')
        end

        MySQL.update(
        'UPDATE ' .. Database.VehiclesTable ..
        ' SET ' .. Database.OwnerColumn .. ' = ?, identifier = ? WHERE ' .. Database.PlatesColumn .. ' = ?', {
            newOwnerLicense,
            0,
            plates
        }, function() end)
    else
        warn("If using custom Framework make sure to modify server/editable/_database.lua")
    end

    local xPlayer = ESX.GetPlayerFromIdentifier(owner)
    if xPlayer then
        TriggerEvent('VehiclePersonal:server:UpdateDataToPlayer', xPlayer.source)
    end

end

function PortTovCore_Vehicle(playerId, model, plates, preowned, dealer, mods, netId)
    local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
    
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local sqlid = pData[1].id
    -- print(xPlayer.identifier.. ' '..sqlid)
    
    local vehicle = NetworkGetEntityFromNetworkId(netId)

    local r1, g1, b1 = GetVehicleCustomPrimaryColour(vehicle)
    local r2, g2, b2 = GetVehicleCustomSecondaryColour(vehicle)

    local primary = { r = tostring(r1), g = tostring(g1), b = tostring(b1) }
    local secondary = { r = tostring(r2), g = tostring(g2), b = tostring(b2) }

    local coords = {
        posX = -58.255501,
        posY = -1108.519653,
        posZ = 26.435665,
        heading = 72.101615905762,
    }
    local vehicleHealth = {
        engine = 1000.0,
        body = 1000.0,
        tank = 1000.0,
    }

    -- TriggerEvent('VehicleControl:server:SetPlayerKeys', playerId, plates)

    MySQL.insert('INSERT INTO vehicle_core (identifier, owner, name, type, plate, status, colour, colour2, coords, health, mods) VALUES\n\
        (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', {
        sqlid,
        xPlayer.identifier,
        model,
        'personal',
        plates,
        0,
        json.encode(primary),
        json.encode(secondary),
        json.encode(coords),
        json.encode(vehicleHealth),
        mods and json.encode(mods) or {},
    }, function()
    end)

    local rentResult = MySQL.Sync.fetchAll("SELECT * FROM `av_rentals` WHERE identifier = '"..xPlayer.identifier.."' AND plates = '"..plates.."' LIMIT 1")

    local rentalData = {}

    if rentResult[1] then
        local days = tonumber(rentResult[1].days) or 3

        -- Get current date table
        local current = os.date("*t")

        -- Add rental days properly (handles month/year change safely)
        local expireDate = os.date("*t", os.time(current) + (days * 24 * 60 * 60))
        local expireTimestamp = os.time(expireDate)

        rentalData = {
            timestamp = expireTimestamp,                                 
            renew = 999999,
            status = 1,
            time = os.date("%H:%M:%S %d/%m/%Y", expireTimestamp)         
        }

        MySQL.update('UPDATE vehicle_core SET type = ?, rental = ? WHERE plate = ?', {
            'rental',
            json.encode(rentalData),
            rentResult[1].plates
        }, function() end)
    end

    local xPlayer = ESX.GetPlayerFromIdentifier(playerId)
    if xPlayer then
        TriggerEvent('VehiclePersonal:server:UpdateDataToPlayer', xPlayer.source)
    end

end

ESX.RegisterServerCallback("av_dealership:changeVehicleOwner", function(src, cb, owner, newOwner, plates, data)
    local xPlayer = ESX.GetPlayerFromId(owner)
    local xOwnerPlayer = ESX.GetPlayerFromId(newOwner)

    local ownerSQLId = GetSQLId(xPlayer)
    local newOwnerSQLId = GetSQLId(xOwnerPlayer)

    if Config.Debug then
        print('av_ run here 2')
    end
    

    MySQL.update('UPDATE vehicle_core SET identifier = ?, owner = ? WHERE plate = ?', { newOwnerSQLId, xOwnerPlayer.identifier, plates }, function()
        cb({ success = true, message = "Transfer" })
    end)
end)