Citizen.CreateThread(function()
    while true do
        local Sleep = 60000
        if LocalPlayer.state.ToggleDiscord == 1 then
            local p, ps = lib.callback.await('DiscordPresence:callback:GetPlayerOnline', source)
            local PlayerName = GetPlayerName(PlayerId())
            local id = GetPlayerServerId(PlayerId())
            -- This is the Application ID (Replace this with you own)
            SetDiscordAppId(1222102312886075413)
            SetRichPresence(('Players: %s/%s'):format(p, ps)) -- This will take the player name and the Id
            -- Here you will have to put the image name for the "large" icon.
            -- You can create one by go to Rich Presence/Art Assets tab in your application and  click Add Image(s)
            -- The Paramater is your Image key that you uploaded (you can change it too once you upload)
            SetDiscordRichPresenceAsset('_avatar_gta_street_season_-_open_')
            -- Here you can add hover text for the "large" icon.
            SetDiscordRichPresenceAssetText('Version: 1.0 - Patch: 1.0.3b')
            --[[ 
                Here you can add buttons that will display in your Discord Status,
                First paramater is the button index (0 or 1), second is the title and 
                last is the url (this has to start with "fivem://connect/" or "https://") 
            ]]--
            SetDiscordRichPresenceAction(0, "Connect Server", "fivem://connect/ip.gtastreet.com")
            SetDiscordRichPresenceAction(1, "Create Account", "https://gtastreet.com")
            --You can add more Natives Here vvv
            -- Updates every 1 minute
        end
        Citizen.Wait(Sleep)
    end
end)