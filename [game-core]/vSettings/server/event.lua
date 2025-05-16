
RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT settings FROM users WHERE identifier = @identifier', {
		['@identifier'] = xPlayer.identifier
	}, function(results)
        local results = json.decode(results[1].settings)

        local toggleData = {
            ooc     = 0,
            pm      = 0,
            fooc    = 0,
            hud     = 0,
            discord = 0,
            keybind = 0,
            drugsell = 0,
        }
        if results and results.toggle then
            toggleData = {
                ooc     = results.toggle['ooc'],
                pm      = results.toggle['pm'],
                fooc    = results.toggle['fooc'],
                hud     = results.toggle['hud'],
                discord = results.toggle['discord'],
                keybind = results.toggle['keybind'],
                drugsell = results.toggle['drugsell'],
            }
            TriggerClientEvent('vSettings:client:UpdateStateBag', player, toggleData)
            TriggerClientEvent('vHud:client:ChangeHUD', player, tonumber(results.toggle['hud']))
        end
	end)
end)

local allEvents = {
    ["vSettings:server:UpdateCharacter"]  = false,
    ["vSettings:server:UpdateToggle"]     = false,
    ["vSettings:server:ChangeName"]       = false,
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

RegisterNetEvent('vSettings:server:UpdateCharacter', function(data)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.query.await('UPDATE users SET vSecurity = ? WHERE identifier = ?', {data.vSecurity, xPlayer.identifier})
end)


RegisterNetEvent('vSettings:server:UpdateToggle', function(data, newbie)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    local xPlayer = ESX.GetPlayerFromId(source)

    local res = MySQL.query.await('SELECT NewbieStatus FROM users WHERE identifier = ?', {xPlayer.identifier})

    local pNewbie = json.decode(res[1].NewbieStatus)
    if newbie ~= pNewbie.status then
        if pNewbie.cooldown < os.time() then
            local pData = {status = newbie, cooldown = os.time()+300}
            MySQL.query.await('UPDATE users SET NewbieStatus = ? WHERE identifier = ?', {json.encode(pData), xPlayer.identifier})
            TriggerClientEvent('vNewbieStatus:client:UpdateStateBag', source, exports.vNewbieStatus:IsNewbie(xPlayer.identifier), newbie)
            -- Player(serverId).state:set(NewbieTag)
        else
            TriggerClientEvent('vNewbieStatus:client:Notify', source, 'error', 'Không thể thực hiện thao tác', ('Bạn cần phải chờ %s giây nữa mới có thể Toggle Newbie Status.'):format(pNewbie.cooldown-os.time()))
            TriggerClientEvent('vSettings:client:ShowSettings', source)
        end
    end
    print(json.encode(data))
    MySQL.query.await('UPDATE users SET settings = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
    UpdateStateBag(source)
end)


RegisterNetEvent('vSettings:server:ChangeName', function(data)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    local res = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local namechange = res[1].namechanges
    if namechange < 1 then return end
    namechange -= 1
    local ooc_prison = {}
    MySQL.query.await('UPDATE users SET firstname = ?, lastname = ?, namechanges = ?, characterkilled = 0, ooc_prison = ? WHERE identifier = ?', {data.firstname, data.lastname, namechange, json.encode(ooc_prison), xPlayer.identifier})
    DropPlayer(source, 'Bạn đã đổi tên thành công, hãy tiến hành truy cập vào lại máy chủ.')
end)