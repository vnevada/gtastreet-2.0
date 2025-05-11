Citizen.CreateThread(function()
    local appId = 1222102312886075413
    local largeIcon = '_avatar_gta_street_season_-_open_'
    local largeIconText = 'Version: 1.0 - Patch: 1.0.3b'
    local connectURL = 'fivem://connect/ip.gtastreet.com'
    local websiteURL = 'https://gtastreet.com'
    local sleepTime = 60000

    SetDiscordAppId(appId)
    SetDiscordRichPresenceAsset(largeIcon)
    SetDiscordRichPresenceAssetText(largeIconText)
    SetDiscordRichPresenceAction(0, "Connect Server", connectURL)
    SetDiscordRichPresenceAction(1, "Create Account", websiteURL)

    while true do
        if LocalPlayer.state.ToggleDiscord == 1 then
            local onlinePlayers, maxPlayers = lib.callback.await('DiscordPresence:callback:GetPlayerOnline', source)
            SetRichPresence(('Players: %s/%s'):format(onlinePlayers, maxPlayers))
        end
        Citizen.Wait(sleepTime)
    end
end)