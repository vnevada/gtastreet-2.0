
function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

local allEvents = {
    ["911Call:server:NewRequest"]   = false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterServerEvent('911Call:server:NewRequest', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    exports['lb-phone']:SendAmberAlert(source, {
        title = 'Đã tạo 1 yêu cầu 911',
        content = ("Bạn đã gửi yêu cầu 911 đến %s."):format(data.type),
        icon = data.type,
    })

    MySQL.insert('INSERT INTO 911_calls (caller, type, phoneNum, date, location, handler, content, coords) VALUES\
                                     (@caller, @type, @phoneNum, @date, @location, @handler, @content, @coords)', {
        ['@caller']     = data.caller,
        ['@type']       = data.type,
        ['@phoneNum']   = exports["lb-phone"]:GetEquippedPhoneNumber(source) or 0,
        ['@date']       = os.date("%X - %d/%m/%Y"),
        ['@location']   = data.location,
        ['@handler']    = data.handler,
        ['@content']    = data.content,
        ['@coords']     = json.encode(data.coords),
    })

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.factionTag == data.type then
            exports['lb-phone']:SendAmberAlert(tonumber(v), {
                title = 'Thông báo mới về 911 Call',
                content = "Có 1 yêu cầu mới vừa gửi đến 911.",
                icon = data.type,
            })
        end
    end
end)

RegisterServerEvent('911Call:server:UpdateRequest', function(type, id)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local response = MySQL.query.await('SELECT * FROM 911_calls WHERE id = ?', {id})
    local xPlayer = ESX.GetPlayerFromId(source)

    if type == 'success' then
        MySQL.query.await('UPDATE 911_calls SET status = 1, handler = ? WHERE id = ?', {xPlayer.getName(), id})
        local targetId = exports["lb-phone"]:GetSourceFromNumber(tostring(response[1].phoneNum))
        if targetId then
            exports['lb-phone']:SendAmberAlert(source, {
                title = Player(source).state.factionTag, -- the title of the notification
                content = ("%s đã hoàn thành yêu cầu #%s của bạn đã gửi đến 911."):format(Player(source).state.playerName, response[1].id),
                icon = Player(source).state.factionTag,
            })
        end
    elseif type == 'remove' then
        MySQL.query.await('DELETE FROM 911_calls WHERE id = ?', {id})
        local targetId = exports["lb-phone"]:GetSourceFromNumber(tostring(response[1].phoneNum))
        if targetId then
            exports['lb-phone']:SendAmberAlert(source, {
                title = Player(source).state.factionTag, -- the title of the notification
                content = ("%s đã xóa bỏ yêu cầu #%s của bạn đã gửi đến 911."):format(Player(source).state.playerName, response[1].id),
                icon = Player(source).state.factionTag,
            })
        end
    elseif type == 'accept' then
        MySQL.query.await('UPDATE 911_calls SET handler = ? WHERE id = ?', {xPlayer.getName(), id})
        local targetId = exports["lb-phone"]:GetSourceFromNumber(tostring(response[1].phoneNum))
        if targetId then
            exports['lb-phone']:SendAmberAlert(targetId, {
                title = Player(source).state.factionTag, -- the title of the notification
                content = ("%s đã tiếp nhận yêu cầu #%s của bạn đã gửi đến 911."):format(Player(source).state.playerName, response[1].id),
                icon = Player(source).state.factionTag,
            })
        end
    end
end)

lib.callback.register('911Call:server:GetData', function()
    local response = MySQL.query.await('SELECT * FROM 911_calls')
    return response
end)

lib.callback.register('911Call:server:GetDataFromId', function(source, id)
    local response = MySQL.query.await('SELECT * FROM 911_calls WHERE id = ?', {id})
    return response
end)

lib.callback.register('911Call:server:GetPlayerPhoneNum', function(source, phoneNum)
    local res = not tonumber(phoneNum) == tonumber(exports["lb-phone"]:GetEquippedPhoneNumber(source))
    return res
end)