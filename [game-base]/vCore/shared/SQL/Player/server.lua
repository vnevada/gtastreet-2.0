

-- example used -- local vCore = exports['vCore.SQL']:vCore()

local ESX = exports["es_extended"]:getSharedObject()

local SQL = {}

function SQL.getID(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if not xPlayer then return nil end

    local result = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    if result and result[1] then
        return result[1].id
    end

    return nil
end

function SQL.getData(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if not xPlayer then return nil end

    local result = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    if result and result[1] then
        return result[1]
    end

    return nil
end

function SQL.getDataFromName(firstName, lastName)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if not xPlayer then return nil end

    local result = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', { firstName, lastName })
    if result and result[1] then
        return result[1]
    end

    return nil
end


CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(1000)
    end

    vCore.RegisterModule('SQL', SQL)
end)
