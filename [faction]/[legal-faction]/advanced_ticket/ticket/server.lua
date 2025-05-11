--  MySQL.insert.await('INSERT INTO table_name (identifier) VALUES (?)', {xPlayer.identifier})
--  MySQL.query.await('SELECT * FROM table_name WHERE identifier = ?', {xPlayer.identifier})
--  MySQL.query.await('DELETE FROM table_name WHERE id = ?', {id})

function formatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

ESX.RegisterServerCallback('AdvancedTicket:server:GetTargetData', function(source, cb, type, targetId)

    if type == 'ped' then
        local xTarget = ESX.GetPlayerFromId(targetId)
        if xTarget then
            local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier})
            return cb({response = response, attime = os.date("%d/%m/%Y - %X")})
        end
    elseif type == 'vehicle' then
        local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {targetId})
        return cb({response = response, attime = os.date("%X - %d/%m/%Y")})
    end

end)

ESX.RegisterServerCallback('AdvancedTicket:server:CreateTicket', function(source, cb, data)

    if data.type == 'ped' then
        local xTarget = ESX.GetPlayerFromId(data.target)
        if xTarget then
            local response = MySQL.insert.await('INSERT INTO ticket (identifier, type, data) VALUES (?, ?, ?)', {xTarget.identifier, data.type, json.encode(data.data)})

            local price = data.data.price:gsub('%$', '')
            local content = ('**%s** đã tạo **Ticket %s** cho **%s** với phí phạt là **$%s**\n\nNội dung vi phạm: %s'):format(Player(source).state.playerName, response, data.data.violator, formatInt(price), data.data.vcontent)
            TriggerEvent('AdminLog:server:TicketLogs', 7257955, ('%s - Tạo Ticket'):format(Player(source).state.playerName), content)

            cb(response)
        end
    elseif data.type == 'vehicle' then

        local response = MySQL.insert.await('INSERT INTO ticket (identifier, type, data) VALUES (?, ?, ?)', {data.data.plate, data.type, json.encode(data)})
        local price = data.data.price:gsub('%$', '')
        local content = ('**%s** đã tạo **Ticket %s** cho phương tiện **%s** với phí phạt là **$%s**\n\nNội dung vi phạm: %s'):format(Player(source).state.playerName, response, data.data.plate, formatInt(price), data.data.vcontent)
        TriggerEvent('AdminLog:server:TicketLogs', 7257955, ('%s - Tạo Ticket'):format(Player(source).state.playerName), content)
        cb(response)
    end
end)

RegisterServerEvent('AdvancedTicket:server:ConfirmTicket', function(officerId, violator, data)
    TriggerClientEvent('AdvancedTicket:client:ConfirmTicket', violator, officerId, data)
end)

RegisterServerEvent('AdvancedTicket:server:DoneTicket', function(violator, officer, data)
    TriggerClientEvent('AdvancedTicket:client:DoneTicket', officer, violator, data)
end)


ESX.RegisterServerCallback('AdvancedTicket:server:ViewTicket', function(source, cb, id)
    local response = MySQL.query.await('SELECT * FROM ticket WHERE id = ?', {id})
    cb(response)
end)
