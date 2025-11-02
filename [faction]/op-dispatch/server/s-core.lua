if Config.Framework == 'ESX' then
    local ESX = exports["es_extended"]:getSharedObject()

    ESX.RegisterServerCallback('Opto_dispatch:getGlobalUnits', function(src, cb)
        cb(GlobalUnits)
    end)

    AddEventHandler('playerDropped', function(rs)
        local xPlayer = ESX.GetPlayerFromId(source)
        local job = Player(source).state.factionCategory

        if job == Config.DispatcherJob then
            RemoveUnit(source)
        end
    end)

    local ShootingAlert = {}
    local CarBoosting = {}

    RegisterServerEvent("Opto_dispatch:Server:SendAlert")
    AddEventHandler("Opto_dispatch:Server:SendAlert", function(aljob, title, text, coords, panic, id, color)

        for _, playerId in ipairs(GetPlayers()) do
            local xPlayer = ESX.GetPlayerFromId(playerId)
            if xPlayer then

                if Player(playerId).state.factionCategory == aljob then
                    if title == 'NỔ SÚNG' then
                        local Update = false
                        for i, v in pairs(ShootingAlert) do
                            if #(v.coords - coords) < 30 then
                                v.coords = coords
                                Update = true
                                break
                            end
                        end
                        if not Update then
                            table.insert(ShootingAlert, {job = aljob, title = title, text = text, coords = coords, panic = panic, id = id})
                        end
                    elseif title == 'Car Boosting' then
                        table.insert(CarBoosting, {job = aljob, title = title, text = text, coords = coords, panic = panic, id = id, time = os.time()+60*1})
                    else
                        TriggerClientEvent("Opto_dispatch:Client:SendAlert", playerId, title, text, coords, panic, id, color)
                    end
                    
                end
            end
        end
    end)

    Citizen.CreateThread(function()
        while true do
            local Sleep = 20000
            if ShootingAlert[1] then
                for i = #ShootingAlert, 1, -1 do
                    local v = ShootingAlert[i]
                    for _, playerId in ipairs(GetPlayers()) do
                        local xPlayer = ESX.GetPlayerFromId(playerId)
                        if xPlayer then
                            if Player(playerId).state.factionCategory == v.job then
                                TriggerClientEvent("Opto_dispatch:Client:SendAlert", playerId, v.title, v.text, v.coords, v.panic, v.id)
                                TriggerClientEvent('Opto_dispatch:client:SetShootingBlip', playerId, v.coords)
                                print("Triggered SetShootingBlip for player " .. playerId .. " at " .. v.coords.x .. ", " .. v.coords.y .. ", " .. v.coords.z)
                            end
                        end
                    end
                    table.remove(ShootingAlert, i)
                end
                Sleep = 1000
            end
            if CarBoosting[1] then
                for i, v in pairs(CarBoosting) do
                    if v.time < os.time() then
                        for _, playerId in ipairs(GetPlayers()) do
                            local xPlayer = ESX.GetPlayerFromId(playerId)
                            if xPlayer then
                                if Player(playerId).state.factionCategory == v.job then
                                    TriggerClientEvent("Opto_dispatch:Client:SendAlert", playerId, v.title, v.text, v.coords, v.panic, v.id)
                                    table.remove(CarBoosting, i)
                                end
                            end
                        end
                    end
                end
                Sleep = 1000
            end
            Citizen.Wait(Sleep)
        end
    end)


    RegisterServerEvent("Opto_dispatch:Server:SendVehRob")
    AddEventHandler("Opto_dispatch:Server:SendVehRob", function(aljob, coords, model, plate, color, id)
        for _, playerId in ipairs(GetPlayers()) do
            local xPlayer = ESX.GetPlayerFromId(playerId)
            local job = xPlayer.job.name
            if xPlayer then
                if Player(playerId).state.factionCategory == aljob then
                    TriggerClientEvent("Opto_dispatch:Client:SendVehRob", playerId, coords, model, plate, color, id)
                end
            end
        end
    end)
end

if Config.Framework == 'QBCore' then
    local QBCore = exports['qb-core']:GetCoreObject()

    QBCore.Functions.CreateCallback('Opto_dispatch:getGlobalUnits', function(_, cb)
        cb(GlobalUnits)
    end)

    AddEventHandler('playerDropped', function(rs)
        local Player = QBCore.Functions.GetPlayer(source)
        if Player.PlayerData.job.name == Config.DispatcherJob then
            if Player.PlayerData.job.onduty then
                RemoveUnit(source)
            end
        end
    end)

    RegisterServerEvent("Opto_dispatch:Server:SendAlert")
    AddEventHandler("Opto_dispatch:Server:SendAlert", function(aljob, title, text, coords, panic, id, color)
        for k, v in pairs(QBCore.Functions.GetPlayers()) do
            local Player = QBCore.Functions.GetPlayer(v)

            if Player.PlayerData.job.name == aljob and Player.PlayerData.job.onduty then
                TriggerClientEvent("Opto_dispatch:Client:SendAlert", v, title, text, coords, panic, id, color)
            end
        end
    end)

    RegisterServerEvent("Opto_dispatch:Server:SendVehRob")
    AddEventHandler("Opto_dispatch:Server:SendVehRob", function(aljob, coords, model, plate, color, id)
        for k, v in pairs(QBCore.Functions.GetPlayers()) do
            local Player = QBCore.Functions.GetPlayer(v)

            if Player.PlayerData.job.name == aljob and Player.PlayerData.job.onduty then
                TriggerClientEvent("Opto_dispatch:Client:SendVehRob", v, coords, model, plate, color, id)
            end
        end
    end)
end
