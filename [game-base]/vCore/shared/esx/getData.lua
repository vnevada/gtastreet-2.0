local ESX = exports["es_extended"]:getSharedObject()

local esx = {}



function esx.GetData(targetId, cb)
    if type(targetId) == "function" then
        cb = targetId
        targetId = nil
    end

    if IsDuplicityVersion() then
        if not targetId then cb(nil) return end

        local xPlayer = ESX.GetPlayerFromId(targetId)
        if not xPlayer then cb(nil) return end

        cb(xPlayer)
        -- {
        --    identifier = xPlayer.identifier,
        --    job       = xPlayer.job,
        --    accounts  = xPlayer.accounts,
        --    inventory = xPlayer.inventory
        -- }
    else
        local myId = GetPlayerServerId(PlayerId())

        if not targetId or targetId == myId then
            cb(ESX.GetPlayerData())
            return
        end

        print("esx.GetData: Requesting data for other player from server...", myId, targetId)

        if myId ~= targetId then
            ESX.TriggerServerCallback('vCore:getPlayerData', function(data)
                cb(data)
            end, targetId)
            return
        end
    end
end





CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(1000)
    end

    vCore.RegisterModule('esx', esx)
end)