local DaysOfTheWeek = {
    [2] = "Monday",
    [3] = "Tuesday",
    [4] = "Wednesday",
    [5] = "Thursday",
    [6] = "Friday",
    [7] = "Saturday",
    [8] = "Sunday",
}

function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function MapToDay(num)
    local results
    for i, v in pairs(DaysOfTheWeek) do
        if tonumber(num) == i then
            results = v
        end
    end
    return results or 'Sunday'
end

lib.callback.register('FactionSalary:server:GetSalaryList', function()
    local response = MySQL.query.await('SELECT * FROM salary_list')
    return response
end)

lib.callback.register('FactionSalary:server:GetSalaryListFromTag', function(source, tag)
    local response = MySQL.query.await('SELECT * FROM salary_list WHERE faction = ?', {tag})
    return response
end)

lib.callback.register('FactionSalary:server:GetPlayerSalary', function()
    local response = MySQL.query.await('SELECT * FROM salary_player')
    return response
end)

lib.callback.register('FactionSalary:server:GetPlayerSalaryFromId', function(source, name)
    local response = MySQL.query.await('SELECT * FROM salary_player WHERE pName = ?', {name})

    if json.encode(response) ~= '[]' then
        local sData = json.decode(response[1].salaryData)
        if sData.takeDate < os.time() then
            MySQL.query.await('DELETE FROM salary_player WHERE pName = ?', {name})
            response = MySQL.query.await('SELECT * FROM salary_player WHERE pName = ?', {name})
        end
    end

    return response
end)

lib.callback.register('FactionSalary:server:CompareSalaryDay', function(source, tag)
    local results = 'Chưa thể nhận'
    local faction = MySQL.query.await('SELECT nextpay FROM salary_list WHERE faction = ?', {tag})

    if faction[1].nextpay == os.date('%A') then results = 'Nhận lương' end

    return results
end)

lib.callback.register('FactionSalary:server:CanTakeSalary', function(source, tag, name)
    local results = 'Chưa thể nhận'

    local faction = MySQL.query.await('SELECT nextpay FROM salary_list WHERE faction = ?', {tag})
    
    if faction[1] then
        if faction[1].nextpay == os.date('%A') then
            results = 'Nhận lương'

            local player = MySQL.query.await('SELECT * FROM salary_player WHERE pName = ?', {name})
            print(json.encode(player))
            if json.encode(player) ~= '[]' then results = 'Đã nhận' end
        else
            results = 'Chưa thể nhận'
        end
    end

    return results
end)

Citizen.CreateThread(function()
    local salary = '10,000'
    print(salary:gsub(',', ''))
end)

lib.callback.register('FactionSalary:server:UpdateSalary', function(source, data)
    local response = MySQL.query.await('SELECT * FROM salary_list WHERE faction = ?', {data.faction})
    

    data.salary = data.salary:gsub(',', '')
    data.salary = tonumber(data.salary)

    if #response == 0 then
        MySQL.insert.await('INSERT INTO salary_list (faction, hour, salary, nextpay) VALUES (?, ?, ?, ?)', {
            data.faction, data.hour, data.salary, MapToDay(data.nextpay)
        })
        return 'create'
    else
        MySQL.query.await('UPDATE salary_list SET hour = ?, salary = ?, nextpay = ? WHERE faction = ?', {
            data.hour, data.salary, MapToDay(data.nextpay), data.faction
        })
        return 'update'
    end
end)

lib.callback.register('FactionSalary:server:PlayerTakeSalary', function(source, salary, pSalary, mapSalary)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        if Player(source).state.factionType == 'gov' then
            local takeSalary = {
                salary = salary,
            }

            local salaryData = {
                faction    = Player(source).state.factionTag,
                takeSalary = salary,
                takeDate   = os.time()+604800, -- 604800 = 1 tuần
                stringDate = os.date("%X - %d/%m/%Y")
            }

            MySQL.insert.await('INSERT INTO salary_player (pName, takeSalary, salaryData) VALUES (?, ?, ?)', {
                xPlayer.getName(), json.encode(takeSalary), json.encode(salaryData)
            })
            exports.ox_inventory:AddItem(source, 'money', salary)

            local money = exports.ox_inventory:GetItemCount(source, 'money')

            local content = (('Thuộc tổ chức: %s\
                              Thời gian làm việc: %s giờ %s phút (%ss)\
                              Nhận được: $%s (dư %s giờ)\
                              \
                              Tiền trước khi nhận lương: $%s\
                              Tiền sau khi nhận lương: $%s'):format(Player(source).state.factionTag, pSalary.hours, pSalary.minutes, pSalary.seconds, mapSalary.salary, mapSalary.pHours, money-salary, money))

            local LogData = {
                color = 'green',
                title = ('%s - Đã nhận lương'):format(xPlayer.getName()),
                content = content
            }
            TriggerEvent('AdminLog:server:AddLog', 'salary', LogData.color, LogData.title, LogData.content)
        end
    end
end)