local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function SendDiscordEmbed(color, title, content)
    if Config.Logs.Enable then
        local timestamp = os.date("%X - %d/%m/%Y");
        local embed = {
            {
                ['color']       = hex[color],
                ['title']       = title,
                ['description'] = content,
                ['footer']      = {
                    ['text']    = timestamp,
                },
            }
        }
        PerformHttpRequest(Config.Logs.Hook, function(err, text, headers)
        end, 'POST', json.encode({username = Config.Logs.Name, embeds = embed}), { ['Content-Type'] = 'application/json' })
    end
end

RegisterServerEvent('vInvestment:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)
