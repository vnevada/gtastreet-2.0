ESX = exports["es_extended"]:getSharedObject()

ESX.PlayerData = ESX.GetPlayerData();

---
-- COMMANDS SUGGESTION
-- ---
-- TriggerEvent('chat:addSuggestion', '/party', 'Dùng để mời người khác vào Party của mình.', {
-- 	{ name = "lựa chọn", help = "Các lựa chọn có sẵn: invite/remove"  },
-- 	{ name = "ID", help = "Nhập ID của người chơi khác"  },
-- })

RegisterNetEvent('party:client:message')
AddEventHandler('party:client:message', function(id, message)
    local myID = PlayerId()
    local pID = GetPlayerFromServerId(id)
    if pID == myID then
        return TriggerEvent('chatMessage', "", {255, 255, 255}, message)
    end
end)

RegisterNetEvent('party:client:menu')
AddEventHandler('party:client:menu', function(playerid)
    openPartyPanel(playerid)
end)

RegisterNetEvent('party:client:closed')
AddEventHandler('party:client:closed', function()
    ESX.UI.Menu.CloseAll()
end)

function openPartyPanel(playerid)
	local elements = {
        {icon = 'fas fa-plus-circle', label = 'Tạo Party',  value = 'create'},
        {icon = 'fas fa-user-plus', label = 'Mời thành viên',  value = 'invite'},
        {icon = 'fas fa-users', label = 'Danh sách thành viên',  value = 'memlist'},
        {icon = 'fas fa-trash', label = 'Giải tán Party', value = 'delete', hint = "Lưu ý, khi xoá Party thì tất cả thành viên trong Party sẽ bị kick toàn bộ."},
    }

	ESX.UI.Menu.CloseAll()

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'party_panel', {
		title    = 'Party Panel',
		align    = 'right',
		elements = elements
	}, function(data, menu)
		if data.current.value == 'create' then -- Create
			TriggerServerEvent('party:createParty')

        elseif data.current.value == 'invite' then -- Invite
            local partyID = 'false';
            ESX.TriggerServerCallback('client:server:checkParty', function(cb)
                partyID = cb
            end, playerid)
            Citizen.Wait(500)-- because cb is too slow

            if partyID then
                if partyID == true then
                    ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'party_invite', {title = "Nhập ID Player"}, function(data, menu)
                        local name = data.value
                        local value = tonumber(name);
        
                        if not value then
                            local myID = PlayerId()
                            local pID = GetPlayerFromServerId(source)
                            if pID == myID then
                                return TriggerEvent('chatMessage', "", {255, 255, 255}, "~r~Warning~w~: Vui lòng nhập ~r~ID Player~w~ là số.")
                            end
                        end
        
                        TriggerServerEvent('party:inviteParty', value)
                        menu.close()
                    end, function(data, menu)
                        menu.close()
                    end)
                else
                    local myID = PlayerId()
                    local pID = GetPlayerFromServerId(playerid)
                    if pID == myID then
                        return TriggerEvent('chatMessage', "", {255, 255, 255}, "~r~Warning~w~: Bạn ~r~không ở trong~w~ Party nào cả.")
                    end
                end
            end
        elseif data.current.value == 'memlist' then -- Member List
            local partyID = 'false';
            ESX.TriggerServerCallback('client:server:checkParty', function(cb)
                partyID = cb
            end, playerid)
            Citizen.Wait(500)-- because cb is too slow

            if partyID then
                if partyID == true then
                    print('Debug Memlist Connect', partyID)
                    showMemberList(playerid, GetPlayerServerId(PlayerId()))
                else
                    local myID = PlayerId()
                    local pID = GetPlayerFromServerId(playerid)
                    if pID == myID then
                        print('Debug Memlist #3', partyID)
                        return TriggerEvent('chatMessage', "", {255, 255, 255}, "~r~Warning~w~: Bạn ~r~không ở trong~w~ Party nào cả.")
                    end
                end
            end
        elseif data.current.value == 'delete' then -- Member List
            local partyID = 'false';
            ESX.TriggerServerCallback('client:server:checkParty', function(cb)
                partyID = cb
            end, playerid)
            Citizen.Wait(500)-- because cb is too slow

            if partyID then
                if partyID == true then
                    deleteParty(GetPlayerServerId(PlayerId()), playerid)
                else
                    local myID = PlayerId()
                    local pID = GetPlayerFromServerId(playerid)
                    if pID == myID then
                        return TriggerEvent('chatMessage', "", {255, 255, 255}, "~r~Warning~w~: Bạn ~r~không ở trong~w~ Party nào cả.")
                    end
                end
            end
        end

	end, function(data, menu)
		menu.close()
	end)
end

function showMemberList(source, playerid)
    local memberList = {}
    memberList[playerid] = {
        head = {'Player ID', 'Name', 'Thao Tác'},
        rows = {}
    }
    local elements = memberList[playerid];

    for _, i in ipairs(ESX.Game.GetPlayers()) do
        local xTarget = GetPlayerServerId(i);

        local name = 'Khong xac dinh'
        ESX.TriggerServerCallback('client:server:getName', function(cb)
            if cb then
                name = cb
            end
        end, xTarget)
        Citizen.Wait(100)-- because cb is too slow
        table.insert(elements.rows, {
            data = {},
            cols = {
                xTarget, name, '{{Kick|uninvite}}',
            }
        })
    end
    
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'party_memberlist', elements, function(data, menu)
        if data.value == 'uninvite' then
            -- print(json.encode(elements))
            -- print(json.encode(elements.rows))
            -- print(json.encode(elements.rows[1].cols[1]))

            local xTarget = elements.rows[1].cols[1]

            ESX.TriggerServerCallback('client:server:kickoutParty', function(cb)
                if cb then
                    menu.close()
                end
            end, source, xTarget)

        end
    end, function(data, menu)
        menu.close()
    end)
end

function deleteParty(playerid, owner)
    for _, i in ipairs(ESX.Game.GetPlayers()) do
        local xTarget = GetPlayerServerId(i);
        ESX.TriggerServerCallback('client:server:deleteParty', function(cb)

        end, xTarget, owner)
    end
end