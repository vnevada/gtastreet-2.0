local maxPlayers = GetConvarInt('sv_maxclients', 64)


lib.callback.register('DiscordPresence:callback:GetPlayerOnline', function(source)
    return #GetPlayers(), maxPlayers
end)