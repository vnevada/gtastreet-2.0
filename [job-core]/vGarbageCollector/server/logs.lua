local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function SendDiscordEmbed(color, title, content)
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
	PerformHttpRequest(Config.Logs.Hooks, function(err, text, headers)
	end, 'POST', json.encode({username = Config.Logs.Name, embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('GarbageCollector:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)
