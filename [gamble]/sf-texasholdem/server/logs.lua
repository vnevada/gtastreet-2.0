local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

local Logs = {
	['Server'] = 'https://discord.com/api/webhooks/1260283862735388692/ygUOv-hNrzoj8ZQtSsxG2ByQUa55Q2XUXGo68roq7_icRtQ8m8lDIIP5CkQk-V4-zL6F',
	['Casino'] = 'https://discord.com/api/webhooks/1263528449218449531/T5s6it8lP2Gjyg0ip0toeSs3tIqJ69LXL5oZoeiyiZGV3ec5ZGyvvEgJAZ2RewOrs5TO'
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
	for i, v in pairs(Logs) do
		PerformHttpRequest(v, function(err, text, headers)
		end, 'POST', json.encode({username = 'GTA:S @ Casino Poker', embeds = embed}), { ['Content-Type'] = 'application/json' })
	end
end

RegisterServerEvent('vCasino:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)