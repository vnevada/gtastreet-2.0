
local NotifyColour = {
	['red'] 	= {title = '#C53030', content = '#909296', background = '#141517', icon = '#C53030'},
	['green'] 	= {title = '#5fb86e', content = '#909296', background = '#141517', icon = '#5fb86e'},
	['yellow'] 	= {title = '#e8c15d', content = '#909296', background = '#141517', icon = '#e8c15d'},
	['blue'] 	= {title = '#0099ff', content = '#909296', background = '#141517', icon = '#0099ff'},
}

Notify = function(duration, type, title, message)
	local data = {title = title, content = message}
	if type == 'success' then
		data.color 	= 'green'
		data.icon 	= 'check'
	elseif type == 'error' then
		data.color 	= 'red'
		data.icon 	= 'ban'
	elseif type == 'yellow' then
		data.color 	= 'yellow'
		data.icon 	= 'question'
	elseif type == 'info' then
		data.color 	= 'blue'
		data.icon 	= 'info'
	end
	lib.notify({
		id = 'clothing_premium',
		title 			= data.title,
		description 	= data.content,
		showDuration 	= true,
		duration		= duration,
		position 		= 'bottom',
		style = {
			backgroundColor = NotifyColour[data.color].background or '#141517',
			color = NotifyColour[data.color].title,
			['.description'] = {
			  color = NotifyColour[data.color].content
			}
		},
		icon 			= 'shirt',
		iconColor 		= NotifyColour[data.color].icon,
		iconAnimation 	= 'beatFade',
	})
end