RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local PlayerData = MySQL.query.await('SELECT business FROM users WHERE identifier = ?', {xPlayer.identifier})
    if PlayerData[1] then
        PlayerData = json.decode(PlayerData[1].business)
        if PlayerData.name then
            local BusinessData = MySQL.query.await('SELECT * FROM faction WHERE name = ?', {PlayerData.name})
            if BusinessData[1] then
                local Data = {
                    name     = PlayerData.name,
                    rank     = PlayerData.rank,
                    division = PlayerData.division,
                    tag      = BusinessData[1].tag,
                    type     = BusinessData[1].type,
                    category = BusinessData[1].category,
                    colour   = BusinessData[1].colour,
                }
                TriggerClientEvent('BusinessCore:client:SetPlayerStateBag', player, Data)
            end
        end
    end
end)

local allEvents = {
    ["BusinessCore:server:SetPlayerStateBag"]   = false,
    ["BusinessCore:server:SendBusinessMessage"] = false,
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

RegisterNetEvent('BusinessCore:server:SetPlayerStateBag', function(playerId, playerName, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local Identifier = xPlayer.identifier
    if xPlayer then
        TriggerClientEvent('BusinessCore:client:SetPlayerStateBag', playerId, data)
    else
        local firstname, lastname = Until.Function.ConvertName(playerName)
        local PlayerData = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {firstname, lastname})
        Identifier = PlayerData[1].identifier
    end 

    local BusinessData = {
        name = data.name,
        rank = data.rank,
        division = data.division,
    }

    MySQL.query.await('UPDATE users SET business = ? WHERE identifier = ?', {json.encode(BusinessData), Identifier})
end)

RegisterNetEvent('BusinessCore:server:SendBusinessMessage', function(type, tag, message)
    for i, v in pairs(GetPlayers()) do
        local PlayerData = Player(v).state.Business
        if PlayerData.tag == tag then
            TriggerClientEvent('BusinessCore:client:SendBusinessMessage', v, type, message)
        end
    end
end)