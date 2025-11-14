RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    Wait(5000)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    if tonumber(response[1].injury_status) == 1 then
        Player(player).state:set('Helpup', { Status = true, LeftTime = Config.Cooldown.Injury}, true)
        TriggerClientEvent('Injury:client:SetPlayerStatus', player, 1, true, xPlayer.getCoords())
        Wait(8000)
        TriggerClientEvent('Injury:client:ShowInformation', player)
    end
    if tonumber(response[1].injury_status) == 2 then
        Player(player).state:set('Helpup', nil, true)
        Player(player).state:set('Injured', { Status = true, LeftTime = Config.Cooldown.Injury}, false)
        TriggerClientEvent('Injury:client:SetPlayerStatus', player, 2, true, xPlayer.getCoords())
        Wait(8000)
        TriggerClientEvent('Injury:client:ShowInformation', player)
    end
    if tonumber(response[1].injury_status) == 3 then
        Player(player).state:set('Helpup', nil, false)
        Player(player).state:set('Injured', nil, false)
        Player(player).state:set('Dead', { Status = true, LeftTime = Config.Cooldown.Dead}, false)
        TriggerClientEvent('Injury:client:SetPlayerStatus', player, 3, true, xPlayer.getCoords())
        Wait(8000)
        TriggerClientEvent('Injury:client:ShowInformation', player)
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local isHelpup  = Player(playerId).state.Helpup
    local isInjured = Player(playerId).state.Injured
    local isDead    = Player(playerId).state.Dead

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local injury_status = 0
    if isHelpup     then injury_status = 1 end
    if isInjured    then injury_status = 2 end
    if isDead       then injury_status = 3 end
    MySQL.query.await('UPDATE users SET injury_status = ? WHERE identifier = ?', {injury_status, xPlayer.identifier})
end)


AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    for i, v in pairs(GetPlayers()) do
        local HelpupState = Player(v).state.Helpup
        local InjuryState = Player(v).state.Injured
        local DeadState   = Player(v).state.Dead
        if HelpupState and HelpupState.Status or InjuryState and InjuryState.Status or DeadState and DeadState.Status then
            Wait(5000)
            TriggerClientEvent('Injury:client:ShowInformation', v)
        end
    end
end)

RegisterServerEvent('baseevents:onPlayerKilled')
RegisterServerEvent('baseevents:onPlayerDied')
AddEventHandler('baseevents:onPlayerDied', function(killedBy, pos)
	local victim = source

    print(victim, killedBy, pos)
end)





AddEventHandler('baseevents:onPlayerKilled', function(killerId, deathData)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local Coords = vec3(deathData.killerpos[1], deathData.killerpos[2], deathData.killerpos[3])
        Player(source).state:set('DeadthCoords', {X = deathData.killerpos[1], Y = deathData.killerpos[2], Z = deathData.killerpos[3]})
        local HelpupState = Player(source).state.Helpup
        local InjuryState = Player(source).state.Injured
        local DeadState   = Player(source).state.Dead
        local Status = nil
        if not HelpupState and not InjuryState and not DeadState then
            Status = 1
        end
        if not Status and not InjuryState and not DeadState then
            Status = 2
        end

        if not Status and not DeadState then
            Status = 3
        end
        TriggerClientEvent('Injury:client:SetPlayerStatus', source, Status, true, Coords)
    end
end)

local allEvents = {
    ["Injury:server:SetPlayerStatus"]       = false,
    ["Injury:server:FinePlayerCash"]        = false,
    ["Injury:server:StartHelpUp"]     = false,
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

RegisterNetEvent('Injury:server:SetPlayerStatus', function(victim, status, boolen)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(victim)
    
    if xPlayer then
        TriggerClientEvent('Injury:client:SetPlayerStatus', victim, status, boolen, xPlayer.getCoords())
    end

end)

RegisterNetEvent('Injury:server:FinePlayerCash', function(count)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    
    if xPlayer then
        exports.ox_inventory:RemoveItem('money', count)
    end

end)

RegisterNetEvent('Injury:server:StartHelpUp', function(playerId, targetId)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if Player(targetId).state.Helpup and not Player(targetId).state.Dead and not Player(targetId).state.Injured then
        TriggerClientEvent('BodyDamages:client:RemoveHelpUp', targetId)
        TriggerClientEvent('vBodydamages:client:SetHelpUpAnimation', playerId, true, targetId)
        TriggerClientEvent('vBodydamages:client:SetHelpUpAnimation2', targetId, true, targetId)
        TriggerClientEvent('3dme:shareDisplay', -1, ('* %s dang co gang keo %s dung day.'):format(xPlayer.getName(), xTarget.getName()), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        Wait(500)
        TriggerClientEvent('3dme:shareDisplay', -1, ('* %s dang duoc %s keo dung day.'):format(xTarget.getName(), xPlayer.getName()), targetId, 194, 163, 218, 0, 0, 0.05, 5000)
        Wait(12000)
        TriggerClientEvent('vBodydamages:client:SetHelpUpAnimation', playerId, false)
        TriggerClientEvent('vBodydamages:client:SetHelpUpAnimation2', targetId, false)
        TriggerClientEvent('esx_ambulancejob:revive', targetId)
    end
end)