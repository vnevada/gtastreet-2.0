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
	PerformHttpRequest('https://discord.com/api/webhooks/1305407677609938964/b-3DmMtjCVXVEUvI0hoSm0HqCTJAShhRwKD4jSqaOvpMYwr2dJnUypujE-gDKyVc03Xf', function(err, text, headers)
	end, 'POST', json.encode({username = 'Tunershop', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('Tunershop:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)
