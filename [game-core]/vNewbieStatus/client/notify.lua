if Until.Function.HasResource(Config.Lib) then
    if Config.Lib == 'ox_lib' then
        local NotifyColour = {
            ['red'] 	= {title = '#C53030', content = '#909296', background = '#141517', icon = '#C53030'},
            ['green'] 	= {title = '#5fb86e', content = '#909296', background = '#141517', icon = '#5fb86e'},
            ['yellow'] 	= {title = '#e8c15d', content = '#909296', background = '#141517', icon = '#e8c15d'},
            ['blue'] 	= {title = '#0099ff', content = '#909296', background = '#141517', icon = '#0099ff'},
        }
        --- @params duration number
        --- @params type string
        --- @params title string
        --- @params message string
        function Notify(duration, type, title, message)
            local data = {title = title, content = message}
            if type == 'success' then
                data.color 	= 'green'
                data.icon 	= 'check'
            elseif type == 'error' then
                data.color 	= 'red'
                data.icon 	= 'ban'
            elseif type == 'hint' then
                data.color 	= 'yellow'
                data.icon 	= 'question'
            elseif type == 'info' then
                data.color 	= 'blue'
                data.icon 	= 'info'
            end
            lib.notify({
                id = ('NewbieStatus_%s'):format(math.random(0, 100)),
                title 			= data.title,
                description 	= data.content,
                showDuration 	= true,
                duration		= duration,
                position 		= 'bottom-right',
                style = {
                    backgroundColor = NotifyColour[data.color].background,
                    color = NotifyColour[data.color].title,
                    ['.description'] = {
                      color = NotifyColour[data.color].content
                    }
                },
                icon 			= data.icon,
                iconColor 		= NotifyColour[data.color].icon,
                iconAnimation 	= 'beatFade',
            })
        end

        RegisterNetEvent('vInvestment:client:Notify', Notify)
    else
        -- Your code...
    end
end