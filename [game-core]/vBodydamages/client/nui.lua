-----------------------
-- [[ NUI of DAMAGES ]]
-----------------------

function ShowPlayerDamages(serverId)
    local name, timestamp, response = lib.callback.await('vBodydamages:callback:GetPlayerDamages', source, serverId)
    if response or json.encode(response) ~= '[]' then
        SendNUIMessage({
            display = true,
            damages = response,
            timestamp = timestamp,
            targetName = name,
        })
        SetNuiFocus(true, true)
    else
        return Notify(6000, 'error', 'Người này không có vết thương trên người')
    end
end

RegisterNUICallback('finish-check', function(data, cb)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    SetNuiFocus(false, false)
end)