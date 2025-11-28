RegisterServerEvent('AdvancedTackle:server:tryTackle')
AddEventHandler('AdvancedTackle:server:tryTackle', function(target)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(target)
    if xPlayer and xTarget then
        TriggerClientEvent('AdvancedTackle:client:getTackled', target, source)
        TriggerClientEvent('AdvancedTackle:client:playTackle', source)
        TriggerClientEvent('3dme:shareDisplay', -1, ('* %s chay nhanh den va om %s nga xuong dat.'):format(xPlayer.getName(), xTarget.getName()), source, 194, 163, 218, 0, 0, 0.05, 5000)
        Wait(300)
        TriggerClientEvent('3dme:shareDisplay', -1, ('* %s dang bi khong che va nga xuong dat.'):format(xTarget.getName()), target, 194, 163, 218, 0, 0, 0.05, 5000)
    end
end)

RegisterServerEvent('AdvancedTackle:server:SetPressed', function(playerId, targetId, boolen, minigame)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if xPlayer and xTarget then
        if boolen then
            TriggerClientEvent('3dme:shareDisplay', -1, ('* %s dang dung suc de len nguoi cua %s.'):format(xPlayer.getName(), xTarget.getName()), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        else
            if minigame then
                TriggerClientEvent('3dme:shareDisplay', -1, ('* %s day %s ra va bo chay.'):format(xTarget.getName(), xPlayer.getName()), targetId, 194, 163, 218, 0, 0, 0.05, 5000)
                TriggerClientEvent('AdvancedTackle:client:ClearTackle', playerId, 'minigame')
            else
                TriggerClientEvent('AdvancedTackle:client:ClearTackle', playerId, 'no')
            end
        end
        TriggerClientEvent('AdvancedTackle:client:SetPressed', targetId, playerId, boolen)
    end
end)