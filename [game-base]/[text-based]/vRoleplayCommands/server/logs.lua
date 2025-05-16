local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

RegisterServerEvent('vRoleplayCommands:server:SendDiscordEmbed', SendDiscordEmbed)

function SendDiscordEmbed(hooks, color, title, content)
    if Config.Logs.Enable then
        local timestamp = os.date("%X - %d/%m/%Y");
        local embed = {
            {
                ['color']       = hex[color] or 16777215,
                ['title']       = title,
                ['description'] = content,
                ['footer']      = {
                    ['text']    = timestamp,
                },
            }
        }
        PerformHttpRequest(hooks, function(err, text, headers)
        end, 'POST', json.encode({username = Config.Logs.Name, embeds = embed}), { ['Content-Type'] = 'application/json' })
    end
end

RegisterServerEvent('vRoleplayCommands:server:SendDiscordLogs', function(hooks, content)
    SendDiscordLogs(hooks, content)
end)

function SendDiscordLogs(hooks, content)
    if Config.Logs.Enable then
        local timestamp = os.date("`[%X - %d/%m/%Y]`");
        PerformHttpRequest(hooks, function(err, text, headers)
        end, 'POST', json.encode({username = Config.Logs.Name, content = timestamp .. ' ' .. content}), { ['Content-Type'] = 'application/json' })
    end
end
