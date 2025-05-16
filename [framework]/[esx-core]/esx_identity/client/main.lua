local guiEnabled, hasIdentity, isDead = false, false, false
local myIdentity, myIdentifiers = {}, {}

AddEventHandler('esx:onPlayerDeath', function(data)
	isDead = true
end)

AddEventHandler('playerSpawned', function(spawn)
	isDead = false
end)

function EnableGui(state)
	SetNuiFocus(state, state)
	guiEnabled = state

	SendNUIMessage({
		type = "enableui",
		enable = state
	})
end

RegisterNetEvent('esx_identity:showRegisterIdentity')
AddEventHandler('esx_identity:showRegisterIdentity', function()
	if not isDead then
		EnableGui(true)
	end
end)

RegisterNetEvent('esx_identity:identityCheck')
AddEventHandler('esx_identity:identityCheck', function(identityCheck)
	hasIdentity = identityCheck
end)

RegisterNetEvent('esx_identity:saveID')
AddEventHandler('esx_identity:saveID', function(data)
	myIdentifiers = data
end)

RegisterNUICallback('escape', function(data, cb)
	if hasIdentity then
		EnableGui(false)
	else
		TriggerServerEvent('esx_multicharacter:relog')
		SetNuiFocus(false, false)
		guiEnabled = false

		SendNUIMessage({
			type = "enableui",
			enable = false
		})
	end
end)

RegisterNUICallback('register', function(data, cb)
	local reason = ""
	myIdentity = data
	for theData, value in pairs(myIdentity) do
		if theData == "firstname" or theData == "lastname" then
			reason = verifyName(value, theData)
			
			if reason ~= "" then
				break
			end
		elseif theData == "dateofbirth" then
			if value == "invalid" then
				reason = "Invalid date of birth!"
				break
			end
		elseif theData == "height" then
			local height = tonumber(value)
			if height then
				if height > 200 or height < 140 then
					reason = "Chỉ được nhập giá trị chữ số!"
					break
				end
			else
				reason = "Unacceptable player height!"
				break
			end
		end
	end
	
	if reason == "" then
		ESX.TriggerServerCallback('esx_identity:registerIdentity', function(callback)
            if not callback then
                return
            end
    
            --ESX.ShowNotification('Tên nhân vật hợp lệ, bây giờ hãy thiết lập ngoại hình nhân vật')
            EnableGui(false)
    
            if not ESX.GetConfig().Multichar then
				TriggerEvent('esx_skin:playerRegistered')
			end
			TriggerEvent('v-appearance:client:OpenCharacterCreation', GetPlayerServerId(PlayerId()))
        end, data)
	else
		ESX.ShowNotification(reason)
	end
end)

-- RegisterNUICallback('register', function(data, cb)
--     if not guiEnabled then
--         return
--     end

--     ESX.TriggerServerCallback('esx_identity:registerIdentity', function(callback)
--         if not callback then
--             return
--         end

--         ESX.ShowNotification(TranslateCap('thank_you_for_registering'))
--         setGuiState(false)

--         if not ESX.GetConfig().Multichar then TriggerEvent('esx_skin:playerRegistered') end TriggerEvent('esx_skin:openSaveableMenu', function() finished = true end, function() finished = true end)
--     end, data)
-- end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)

		if guiEnabled then
			DisableControlAction(0, 1,   true) -- LookLeftRight
			DisableControlAction(0, 2,   true) -- LookUpDown
			DisableControlAction(0, 106, true) -- VehicleMouseControlOverride
			DisableControlAction(0, 142, true) -- MeleeAttackAlternate
			DisableControlAction(0, 30,  true) -- MoveLeftRight
			DisableControlAction(0, 31,  true) -- MoveUpDown
			DisableControlAction(0, 21,  true) -- disable sprint
			DisableControlAction(0, 24,  true) -- disable attack
			DisableControlAction(0, 25,  true) -- disable aim
			DisableControlAction(0, 47,  true) -- disable weapon
			DisableControlAction(0, 58,  true) -- disable weapon
			DisableControlAction(0, 263, true) -- disable melee
			DisableControlAction(0, 264, true) -- disable melee
			DisableControlAction(0, 257, true) -- disable melee
			DisableControlAction(0, 140, true) -- disable melee
			DisableControlAction(0, 141, true) -- disable melee
			DisableControlAction(0, 143, true) -- disable melee
			DisableControlAction(0, 75,  true) -- disable exit vehicle
			DisableControlAction(27, 75, true) -- disable exit vehicle
		else
			Citizen.Wait(500)
		end
	end
end)

local firstName = nil
local lastName = nil

local playerName = {firstName = nil, lastName = nil}

function verifyName(name, theData)
	-- Don't allow short user names
	if theData == "firstname" then
		firstName = name
	end
	if theData == "lastname" then
		lastName = name
	end

	local data = false
	if firstName ~= nil and lastName ~= nil then
		ESX.TriggerServerCallback('esx_identity:server:CheckPlayerName', function(cb)
			if cb then
				data = true
				return 'Tên nhân vật này đã có người sử dụng, vui lòng chọn tên nhân vật khác.'
			end
			firstName = nil
			lastName = nil
		end, firstName, lastName)
		Wait(200)
		if data then
			return 'Tên nhân vật này đã có người sử dụng, vui lòng chọn tên nhân vật khác.'
		end
	end
	Wait(500)
	if data then
		return 'Tên nhân vật này đã có người sử dụng, vui lòng chọn tên nhân vật khác.'
	end

	local nameLength = string.len(name)
	if nameLength > 25 or nameLength < 2 then
		return 'Your player name is either too short or too long.'
	end
	
	-- Don't allow special characters (doesn't always work)
	local count = 0
	for i in name:gmatch('[abcdefghijklmnopqrstuvwxyzåäöABCDEFGHIJKLMNOPQRSTUVWXYZÅÄÖ0123456789 -]') do
		count = count + 1
	end
	if count ~= nameLength then
		return 'Your player name contains special characters that are not allowed on this server.'
	end
	
	-- Does the player carry a first and last name?
	-- 
	-- Example:
	-- Allowed:     'Bob Joe'
	-- Not allowed: 'Bob'
	-- Not allowed: 'Bob joe'
	local spacesInName    = 0
	local spacesWithUpper = 0
	for word in string.gmatch(name, '%S+') do

		if string.match(word, '%u') then
			spacesWithUpper = spacesWithUpper + 1
		end

		spacesInName = spacesInName + 1
	end

	if spacesInName > 2 then
		return 'Your name contains more than two spaces'
	end
	
	if spacesWithUpper ~= spacesInName then
		return 'your name must start with a capital letter.'
	end

	return ''
end