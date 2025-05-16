local v = exports.core_function

RegisterNetEvent('AdminCore:client:UpdateState', function(playerId, data)
    LocalPlayer.state:set('AdminRank',   data.rank,   true)
    LocalPlayer.state:set('AdminName',   data.name,   true)
end)

function GetAdminName()
    local playerName = LocalPlayer.state.playerName

    local adminLevel = LocalPlayer.state.AdminRank
    local adminName = "None"
    if LocalPlayer.state.AdminName then adminName = LocalPlayer.state.AdminName
    else
        if tonumber(adminLevel) == 5 then
            adminName = Config.AdminLevel5
        elseif tonumber(adminLevel) == 4 then
            adminName = Config.AdminLevel4
        elseif tonumber(adminLevel) == 3 then
            adminName = Config.AdminLevel3
        elseif tonumber(adminLevel) == 2 then
            adminName = Config.AdminLevel2
        elseif tonumber(adminLevel) == 1 then
            adminName = Config.AdminLevel1
        end
    end
    return ("%s %s"):format(adminName, playerName)
end