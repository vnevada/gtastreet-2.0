
local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)


local emsList = {}

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('Medical:client:UpdateEMSList', player, emsList)
end)

local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function SendDiscordEmbed(color, title, content, type)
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
	PerformHttpRequest('https://discord.com/api/webhooks/1305411626958065736/P4-aWX9OqvhYsuGIPe-4CQjqqdR6qMujO3GgQzBf0F9AmIyNJfVZ3r2TNwF6rf6Ei8TV', function(err, text, headers)
	end, 'POST', json.encode({username = 'LSFD Calls', embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('Medical:server:RequestEMS', function(facName, coords, street, zone)
    local phoneNumber = exports["lb-phone"]:GetEquippedPhoneNumber(source) or 0
    local id = math.random(100, 999)
    table.insert(emsList, {id = id, phoneNum = phoneNumber, coords = coords, street = street, zone = zone, time = os.date("%X - %d/%m/%Y") })

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.factionName == facName then
            local message = ('[EMS] Có một yêu cầu EMS khẩn cấp tại khu vực %s, %s.'):format(street, zone)
            TriggerClientEvent('Medical:client:SystemMessage', v, message)
            local message = ('[EMS] Yêu cầu từ số điện thoại: %s - Vào lúc: %s.'):format(phoneNumber, os.date("%X - %d/%m/%Y"))
            TriggerClientEvent('Medical:client:SystemMessage', v, message)

            exports['lb-phone']:SendAmberAlert(tonumber(v), {
                title = 'Yêu cầu cấp cứu khẩn cấp',
                content = 'Có một yêu cầu đang cần được cấp cứu khẩn cấp.',
                icon = 'lsfd'
            })

            TriggerClientEvent('Medical:client:UpdateEMSList', v, emsList)
        end
    end
    SendDiscordEmbed('green', 'Có một yêu cầu khẩn cấp!', ('Vị trí: %s, %s\nPhone Number: %s ||@everyone||'):format(street, zone, phoneNumber))
end)

ESX.RegisterServerCallback('Medical:server:GetEMSList', function(source, cb)
    cb(emsList)
end)

RegisterServerEvent('Medical:server:AcceptEMS', function(emsId)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local data = {}
        for i, v in pairs(emsList) do
            if v.id == emsId then
                data = v
                break
            end
        end

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.factionName == Player(source).state.factionName then
                local message = ('[EMS] %s đã nhận yêu cầu #%s của số điện thoại %s.'):format(xPlayer.getName(), data.id, data.phoneNum)
                TriggerClientEvent('Medical:client:SystemMessage', v, message)
            end
        end

        local targetId = exports["lb-phone"]:GetSourceFromNumber(data.phoneNum)
        local message = ('[EMS Accept]~w~ %s ~g~đã chấp nhận~w~ yêu cầu cấp cứu của bạn.'):format(xPlayer.getName())
        TriggerClientEvent('Medical:client:SendClientMessage', targetId, message)

        exports['lb-phone']:SendAmberAlert(targetId, {
            title = 'Medical - Pillbox Hill',
            content = ('%s đã tiếp nhận yêu cầu cấp cứu của bạn, họ đang trên đường đến.'):format(xPlayer.getName()),
            icon = 'lsfd'
        })

    end
end)

RegisterServerEvent('Medical:server:DoneEMS', function(emsId)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local data = {}
        for i, v in pairs(emsList) do
            if v.id == emsId then
                table.remove(emsList, i)
                data = v
                break
            end
        end

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.factionName == Player(source).state.factionName then
                local message = ('[EMS] %s đã hoàn thành việc xử lý yêu cầu #%s.'):format(xPlayer.getName(), data.id)
                TriggerClientEvent('Medical:client:SystemMessage', v, message)
                TriggerClientEvent('Medical:client:UpdateEMSList', v, emsList)
            end
        end
    end
end)

RegisterServerEvent('Medical:server:HealingPlayer', function(data)
    local xTarget = ESX.GetPlayerFromId(data[1])
    local xPlayer = ESX.GetPlayerFromId(source)
    if xTarget then
        TriggerClientEvent('esx_ambulancejob:revive', data[1])
        TriggerClientEvent('Medical:client:HealingPlayer', data[1])
        TriggerClientEvent('ars_ambulancejob:healPlayer', { revive = true, targetServerId = data[1] })

        local cost = data[2] or 100
        local targetMoney = exports.ox_inventory:GetItemCount(xTarget.source, 'money')

        if targetMoney < cost then
            return TriggerClientEvent('CoreFunction:client:SendErrorMessage', source, source, 'Người này ~r~không có đủ tiền~w~ để điều trị.')
        end

        exports.ox_inventory:RemoveItem(xTarget.source, 'money', cost)
        exports.ox_inventory:AddItem(xPlayer.source, 'money', cost)
        exports.ox_inventory:RemoveItem(xPlayer.source, 'medkit', 1)

        local content = ('%s **%s** (#%s) đã sơ cứu cho **%s** với giá là $%s.'):format(
            Player(source).state.factionRank,
            xPlayer.getName(),
            Player(source).state.factionBadgeNum,
            xTarget.getName(),
            cost
        )
        TriggerEvent('Faction:server:LockerLogs', Player(source).state.factionCategory, 10236197, 'Sơ cứu người chơi', content)
    end
end)

RegisterServerEvent('Medical:server:LoadPatient', function(data, plate, i)
    Player(data).state:set('LoadPatient', true, true)
    TriggerClientEvent('Medical:client:LoadPatient', data, plate, i)
end)

RegisterServerEvent('Medical:server:DeadDeliverpt', function(pid)
    TriggerClientEvent('Medical:client:DeadDeliverpt', pid)
end)

RegisterServerEvent('Medical:server:InjuredDeliverpt', function(pid)
    TriggerClientEvent('Medical:client:InjuredDeliverpt', pid)
end)

local allEvents = {
    ["Medical:server:PlayerHospital"]   = false,
    ["Medical:server:RemoveCash"]       = false,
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

RegisterServerEvent('Medical:server:PlayerHospital', function()
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then print('xPlayer not found') return end

    print('Reviving player via ::PlayerHospital')
    TriggerClientEvent('ars_ambulancejob:healPlayer', { revive = true, targetServerId = source })

    local society = 'society_ambulance'
    local cost = 500

    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        print('Adding money to society account:', society, cost)
        if account then
            account.addMoney(cost)

            local content = ("Bệnh nhân **%s** đã trả $%s để chăm sóc đặc biệt")
                :format(xPlayer.name, vCore.Util.format_number(cost))

                -- log on Log Street
            vCore.Discord.Log({
                webhook = 'https://discord.com/api/webhooks/1443123295229710356/DUVvsaJ_VZkzgD2vbx-tIYD3LdorTyAhs8w_jTsiabYgB2ohbJ6B0WcKfPEQqqU-Egw7',
                name = "Cloudy",
                color = "yellow",
                title = "chăm sóc đặc biệt",
                content = content,
            })

                -- log on private medical log
            vCore.Discord.Log({
                webhook = 'https://discord.com/api/webhooks/1443123573945274431/LMk8u80V6gbRAQwI92bRx-nm58QDdzMzkNyxVSb5yrQw5DcWnQkVmHcnNaaaIrtS7DBx',
                name = "Cloudy",
                color = "yellow",
                title = "chăm sóc đặc biệt",
                content = content,
            })
        end
    end)
    
    if xPlayer then
        TriggerClientEvent('esx_ambulancejob:revive', source)
        TriggerClientEvent('ars_ambulancejob:healPlayer', { revive = true, targetServerId = source })
    end
end)


RegisterServerEvent('Medical:server:RemoveCash', function(price)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if exports.ox_inventory:GetItemCount(source, 'money') < price then
            xPlayer.removeAccountMoney('bank', price, '[Hospital] Chăm sóc đặc biệt')
        else
            exports.ox_inventory:RemoveItem(source, 'money', price)
        end
    end
end)


