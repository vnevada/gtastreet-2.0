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
	PerformHttpRequest('https://discord.com/api/webhooks/1312819886241746964/YO6lQ-HdAnv74XjWRwfUN9VHm-gpjk2ZhpLSaKjB6Fm-HEhiwJkZhwT93j1mfvsWvmll', function(err, text, headers)
	end, 'POST', json.encode({username = 'GTA:S @ Crafted Logs', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('vCrafting:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)
