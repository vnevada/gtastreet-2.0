local Discord = {}

local hex = {
    ['green']  = 6533230,
    ['yellow'] = 16763661,
    ['red']    = 10375233,
}

function Discord.Log(data)
    if not data.webhook or data.webhook == '' then print('webhook not found') return end
    if not hex[data.color] then print('color not found') return end
    if not data.title or data.title == '' then print('title not found') return end
    if not data.content or data.content == '' then print('content not found') return end
    if not data.name or data.name == '' then data.name = 'vCore Log' end

    -- if running on client, forward to server
    if IsDuplicityVersion and not IsDuplicityVersion() then
        TriggerServerEvent('vCore:server:Discord.Log', data)
        return
    end

    
    local timestamp = os.date("%X - %d/%m/%Y")
    local embed = {{
        color = hex[data.color],
        title = data.title,
        description = data.content,
        fields = data.fields,
        footer = { text = timestamp },
    }}

    PerformHttpRequest(data.webhook, function(err, text, headers)
        if err == 204 then
            
            
            return
        end

        print(('[Discord.Log] Webhook failed: HTTP %s | %s'):format(err, data.title))
        if text and text ~= '' then
            print('[Discord.Log] Response:', text)
        end
    end, 'POST', json.encode({
        username = data.name,
        embeds = embed
    }), { ['Content-Type'] = 'application/json' })

end


if IsDuplicityVersion() then
    RegisterServerEvent('vCore:server:Discord.Log', function(data)
        Discord.Log(data)
    end)
end



CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(100)
    end
    vCore.RegisterModule('Discord', Discord)
end)
