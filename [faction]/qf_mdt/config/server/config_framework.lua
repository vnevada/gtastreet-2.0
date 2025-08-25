local AddEventHandler, TriggerClientEvent, GetPlayerIdentifiers = AddEventHandler, TriggerClientEvent, GetPlayerIdentifiers
local exports, GetResourceState = exports, GetResourceState

FRAMEWORK = {}
ESX = {}
QBCore = {}
QBox = {}
VRP = {
    framework = {},
    client = {},
}

if Config.Frameworks.ESX.enabled then
    ESX = exports['es_extended']['getSharedObject']()
elseif Config.Frameworks.QBCore.enabled then
    QBCore = exports['qb-core']['GetCoreObject']()
elseif Config.Frameworks.QBox.enabled then
    QBox = exports['qb-core']['GetCoreObject']()
elseif Config.Frameworks.VRP.enabled then
    while GetResourceState('vrp') ~= 'started' do
        Citizen.Wait(100)
    end

    local Proxy = module('vrp', 'lib/Proxy')
    local Tunnel = module('vrp', 'lib/Tunnel')

    VRP.framework = Proxy.getInterface('vRP')
    VRP.client = Tunnel.getInterface('vRP', 'qf_mdt')
end

---@class PlayerJob
---@field name string
---@field label string
---@field grade number
---@field grade_label string

---@class xPlayer
---@field source number -- playerID
---@field identifier string -- player identifier
---@field showNotification func(msg: string)
---@field job PlayerJob
---@field removeAccountMoney func(moneyType: string, amount: number, reason?: string)

FRAMEWORK.GetPlayerFromIdStandalone = function (source)
    return SERVER.Players[tonumber(source)]
end

---@param id number
---@return xPlayer | nil
FRAMEWORK.GetPlayerFromId = function(id)
    local data = nil
    if Config.Frameworks.ESX.enabled then
        local xPlayer = ESX.GetPlayerFromId(id)
        if xPlayer then
            data = {
                source = id,
                identifier = xPlayer.getIdentifier(),
                showNotification = function(msg)
                    return TriggerClientEvent('qf_mdt/showNotification', id, msg)
                end,
                getIdentifier = function ()
                    return xPlayer.getIdentifier()
                end,
                setJob = function (jobname, grade)
                    return xPlayer.setJob(jobname, grade)
                end,
                job = {
                    name = xPlayer.job.name,
                    label = xPlayer.job.label,
                    grade = xPlayer.job.grade,
                    grade_name = xPlayer.job.grade_name,
                    grade_label = xPlayer.job.grade_label
                },
                getName = function ()
                    return xPlayer.getName()
                end,
                getAccount = function (account)
                    return xPlayer.getAccount(account)
                end,
                addAccountMoney = function(moneyType, amount, reason)
                    return xPlayer.addAccountMoney(moneyType, amount, reason)
                end,
                removeAccountMoney = function(moneyType, amount, reason)
                    return xPlayer.removeAccountMoney(moneyType, amount, reason)
                end,
                get = function (key)
                    return xPlayer.get(key)
                end
            }
        end
    elseif Config.Frameworks.QBCore.enabled then
        local xPlayer = QBCore.Functions.GetPlayer(id)
        if xPlayer then
            data = {
                source = id,
                identifier = xPlayer.PlayerData.citizenid,
                PlayerData = {
                    charinfo = xPlayer.PlayerData.charinfo
                },
                showNotification = function(msg)
                    TriggerClientEvent('qf_mdt/showNotification', id, msg)
                end,
                getIdentifier = function()
                    return xPlayer.PlayerData.citizenid
                end,
                setJob = function(jobname, grade)
                    return xPlayer.Functions.SetJob(jobname, grade)
                end,
                job = {
                    name = xPlayer.PlayerData.job.name,
                    label = xPlayer.PlayerData.job.label,
                    grade = xPlayer.PlayerData.job.grade.level,
                    grade_name = xPlayer.PlayerData.job.grade.name,
                    grade_label = xPlayer.PlayerData.job.grade.name
                },
                getName = function()
                    return xPlayer.PlayerData.charinfo.firstname .. ' ' .. xPlayer.PlayerData.charinfo.lastname
                end,
                getAccount = function(account)
                    return xPlayer.Functions.GetMoney(account)
                end,
                addAccountMoney = function(account, amount)
                    return xPlayer.Functions.AddMoney(account, amount)
                end,
                removeAccountMoney = function(account, amount)
                    return xPlayer.Functions.RemoveMoney(account, amount)
                end
            }
        end
    elseif Config.Frameworks.QBox.enabled then
        local xPlayer = QBox.Functions.GetPlayer(id)
        if xPlayer then
            data = {
                source = id,
                identifier = xPlayer.PlayerData.citizenid,
                PlayerData = {
                    charinfo = xPlayer.PlayerData.charinfo
                },
                showNotification = function(msg)
                    TriggerClientEvent('qf_mdt/showNotification', id, msg)
                end,
                getIdentifier = function()
                    return xPlayer.PlayerData.citizenid
                end,
                setJob = function(jobname, grade)
                    return xPlayer.Functions.SetJob(jobname, grade)
                end,
                job = {
                    name = xPlayer.PlayerData.job.name,
                    label = xPlayer.PlayerData.job.label,
                    grade = xPlayer.PlayerData.job.grade.level,
                    grade_name = xPlayer.PlayerData.job.grade.name,
                    grade_label = xPlayer.PlayerData.job.grade.name
                },
                getName = function()
                    return xPlayer.PlayerData.charinfo.firstname .. ' ' .. xPlayer.PlayerData.charinfo.lastname
                end,
                getAccount = function(account)
                    return xPlayer.Functions.GetMoney(account)
                end,
                addAccountMoney = function(account, amount)
                    return xPlayer.Functions.AddMoney(account, amount)
                end,
                removeAccountMoney = function(account, amount)
                    return xPlayer.Functions.RemoveMoney(account, amount)
                end
            }
        end
    elseif Config.Frameworks.vRP.enabled then
        local userId = VRP.framework.getUserId(id)
        if userId then
            data = {
                source = id,
                identifier = tostring(userId),
                showNotification = function(msg)
                    TriggerClientEvent('qf_mdt/showNotification', id, msg)
                end,
                getIdentifier = function ()
                    return tostring(userId)
                end,
                setJob = function(jobname, grade)
                    VRP.addUserGroup(userId, jobname)
                end,
                job = {
                    name = "unknown",
                    label = "unknown",
                    grade = 0,
                    grade_name = "unknown",
                    grade_label = "unknown"
                },
                getName = function()
                    return VRP.getPlayerName(id)
                end,
                getAccount = function(account)
                    if account == "bank" then
                        return VRP.getBankMoney(userId)
                    else
                        return VRP.getMoney(userId)
                    end
                end,
                addAccountMoney = function(account, amount)
                    if account == "bank" then
                        VRP.giveBankMoney(userId, amount)
                    else
                        VRP.giveMoney(userId, amount)
                    end
                end,
                removeAccountMoney = function(account, amount)
                    if account == "bank" then
                        VRP.tryWithdraw(userId, amount)
                    else
                        VRP.tryPayment(userId, amount)
                    end
                end,
                PlayerData = {
                    name = VRP.getPlayerName(id),
                    groups = VRP.getUserGroups(userId),
                },
            }

            local groups = VRP.getUserGroups(userId)
            
            for group, _ in pairs(groups) do
                data.job.name = group
                data.job.label = group
                break
            end
        else
            data = nil
        end
    end



        -- === [ADD just before return data (~line 232)] Compat faction -> job (SERVER) ===
    if data then
        local st = Player(id) and Player(id).state or nil
        if st and st.factionCategory then
            data.job = data.job or { name = 'unemployed', label = 'Unemployed', grade = 0 }

            if st.factionCategory == 'police' then
                if st.factionDuty == false then
                    data.job.name  = 'unemployed'
                    data.job.label = 'Unemployed'
                else
                    data.job.name  = 'police'
                    data.job.label = 'Police'
                end
            else
                data.job.name  = 'unemployed'
                data.job.label = 'Unemployed'
            end
        end
    end
    -- === [END ADD] ===

    return data

end

---@param identifier string
---@return xPlayer | nil
FRAMEWORK.GetPlayerFromIdentifier = function(identifier)
    if Config.Frameworks.ESX.enabled then
        return ESX.GetPlayerFromIdentifier(identifier)
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.GetPlayerByCitizenId(identifier)
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.GetPlayerByCitizenId(identifier)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetPlayerFromIdentifier^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end

local function checkTable(key, val, player, xPlayers)
	for valIndex = 1, #val do
		local value = val[valIndex]
		if not xPlayers[value] then
			xPlayers[value] = {}
		end

		if (key == 'job' and player.job.name == value) or player[key] == value then
			xPlayers[value][#xPlayers[value] + 1] = player
		end
	end
end

FRAMEWORK.GetExtendedPlayers = function (key, val)
	if not key then return SERVER.Players end

	local xPlayers = {}

	if type(val) == "table" then
		for _, v in pairs(SERVER.Players) do
			checkTable(key, val, v, xPlayers)
		end
	else
		for _, v in pairs(SERVER.Players) do
			if (key == 'job' and v.job.name == val) or v[key] == val then
				xPlayers[#xPlayers + 1] = v
			end
		end
	end

	return xPlayers
end

---@return xPlayer[]
FRAMEWORK.GetPlayers = function()
    if Config.Frameworks.ESX.enabled then
        return ESX.GetExtendedPlayers()
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.GetQBPlayers()
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.GetQBPlayers()
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetPlayers^0], please open a ticket on our discord server and wait for help with configuration!')
        return FRAMEWORK.GetExtendedPlayers()
    end
end

---@param player xPlayer
---@return string
FRAMEWORK.GetFirstName = function(player)
    if Config.Frameworks.ESX.enabled then
        if player.get('firstName') then
            return player.get('firstName')
        else
            return player.getName()
        end
    elseif Config.Frameworks.QBCore.enabled then
        return player.PlayerData.charinfo.firstname
    elseif Config.Frameworks.QBox.enabled then
        return player.PlayerData.charinfo.firstname
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetFirstName^0], please open a ticket on our discord server and wait for help with configuration!')
        return "John"
    end
end

---@param player xPlayer
---@return string
FRAMEWORK.GetLastName = function(player)
    if Config.Frameworks.ESX.enabled then
        if player.get('lastName') then
            return player.get('lastName')
        else
            return player.getName()
        end
    elseif Config.Frameworks.QBCore.enabled then
        return player.PlayerData.charinfo.lastname
    elseif Config.Frameworks.QBox.enabled then
        return player.PlayerData.charinfo.lastname
    else
        print('[^2INFO] ^0[^5QF_MDT-lsc^0] encountered a problem at [^5GetLastName^0], please open a ticket on our discord server and wait for help with configuration!')
        return "Smith"
    end
end

AddEventHandler('playerJoining', function()
    local playerId = source

    if not Config.Frameworks.ESX.enabled and not Config.Frameworks.QBCore.enabled and not Config.Frameworks.QBox.enabled then
        if not SERVER.Players[playerId] then
            SERVER.Players[playerId] = {source = playerId, job = {name = "name", grade = 1, label = "label"}}
        end
    end
end)

AddEventHandler('playerDropped', function()
	local playerId = source

    if not Config.Frameworks.ESX.enabled and not Config.Frameworks.QBCore.enabled and not Config.Frameworks.QBox.enabled then
        SERVER.Players[playerId] = nil
    end
end)

FRAMEWORK.GetIdentifier = function(playerId)
	for _, v in ipairs(GetPlayerIdentifiers(playerId)) do
		if string.match(v, 'license:') then
			local identifier = string.gsub(v, 'license:', '')
			return identifier
		end
	end
end

FRAMEWORK.ChatMessage = function (event, prefix, color, message, icon)
    TriggerClientEvent(event, -1, prefix, color, message, icon)
end