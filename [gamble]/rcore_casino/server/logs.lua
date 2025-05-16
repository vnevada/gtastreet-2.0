local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

local Hooks = {
    ['server'] = {
        name = 'GTA:S @ Casino Logs',
        hook = 'https://discord.com/api/webhooks/1272793864297517140/FvBrkGRpCKopeg7W1wuuBoVk83KH3oDH1W9SYxRGut_OGKOiPRNO09GxsKUlCB5eYlZ6'
    },
    ['business'] = {
        name = 'GTA:S @ Casino Logs',
        hook = 'https://discord.com/api/webhooks/1272796619384815677/co4Lg0_36c1hxNj2adk6SlrZeTg8A3ypgmm4hzUCBfVCl6bINgpoPDIT5mB0NZ6lw1Jv',
    },
}

function DiscordLogs(color, title, content)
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
    for i, v in pairs(Hooks) do
        if v.hook then
            PerformHttpRequest(v.hook, function(err, text, headers)
            end, 'POST', json.encode({username = v.name, embeds = embed}), { ['Content-Type'] = 'application/json' })
        end
    end
end

RegisterNetEvent('RCoreCasino:server:SendEmbedToDiscord', function(color, title, content)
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
    PerformHttpRequest('https://discord.com/api/webhooks/1272838479352430602/0OzOA_vQ_25yExErevQ6MXjPEvKbYuSP8gZacT9_yjII7iWlpnKGuseTjNWPP89R7Eab', function(err, text, headers)
    end, 'POST', json.encode({username = 'The Diamond Casino @ Cashier Call', embeds = embed}), { ['Content-Type'] = 'application/json' })

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.Business then
            if Player(v).state.Business.tag == 'TDC' then
                TriggerClientEvent('RCoreCasino:client:SendClientMessage', v)
            end
        end
    end
end)