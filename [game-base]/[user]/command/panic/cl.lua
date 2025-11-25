
local cfg = Config.Panic
if not cfg or not cfg.Enabled then return end

local function OpenPanicMenu()
    local playerData = ESX.GetPlayerData()
    
    if not playerData or not playerData.job then return end

    if cfg.AllowedJobs[playerData.job.name] then
        local alert = lib.alertDialog({
            header = 'Panic Button',
            content = 'Press confirm to send a panic signal to all units.',
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Confirm',
                cancel = 'Cancel'
            }
        })

        if alert == 'confirm' then
            local joblabel = playerData.job.label
            local coords = GetEntityCoords(PlayerPedId())
            local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
            local streetname = GetStreetNameFromHashKey(substreet)
            local id = GetPlayerServerId(PlayerId())
            local text = ('All unit, %s đã bấm nút khẩn cấp tại %s.'):format(joblabel, streetname)
            local panic = true
            TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'PANIC BUTTON', text, coords, panic, id)
            TriggerServerEvent('user:panic:server:SendSound')
        else
            lib.notify({ type = 'error', description = 'Panic signal cancelled.' })
        end

    else
        lib.notify({ type = 'error', description = 'You are not authorized.' })
    end
end


RegisterCommand(cfg.CommandName, OpenPanicMenu)
if cfg.CommandAlias then
    RegisterCommand(cfg.CommandAlias, OpenPanicMenu)
end


RegisterNetEvent('user:panic:server:PlaySound', function()
    print('Panic sound event received on client.')
    if LocalPlayer.state.factionType == 'gov' then
        for k, v in pairs(cfg.JobsToNotify) do
            if LocalPlayer.state.factionCategory == k and v == true then
                local soundId = 'panic_sound'
                if exports.xsound then
                    exports.xsound:PlayUrl(soundId, cfg.SoundLink, cfg.Volume, false)
                else
                    print('^1ERROR: xsound resource is missing or not started!^0')
                end
                
                lib.notify({
                    title = 'PANIC BUTTON',
                    description = 'A panic signal has been activated!',
                    type = 'warning',
                    duration = 5000
                })
            end
        end
    end
end)



