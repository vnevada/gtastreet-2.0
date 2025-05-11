local debug = true
local NUI = {}

Citizen.CreateThread(function()
    while true do
        Wait(0)
        ShowHudComponentThisFrame(0)
    end
end)

------- EXPORTS --------
local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

---------------
----- FUNCTIONS
---------------

function GetPlayerInDirection(playerPed, dist)
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
    local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
	local a, b, c, d, results = GetRaycastResult(rayHandle)
    return results
end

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


---------------
-------- CREATE
---------------

function NUI:CreateTicket(type, data, attime, target)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        create = true,
        type = type,
        data = data,
        target = target,
        attime = attime,

        vehicle = {
            plate = data.plate,
        }
    })

    local tag = 'Citizen'
    if type == 'vehicle' then tag = 'Vehicle' end

    v:SendClientMessage(playerId, 91, 146, 163, ('[%s Ticket]~s~ Bấm ~g~[Enter]~s~ để hoàn thành hoặc ~r~[ECS]~s~ để hủy bỏ.'):format(tag))
end

RegisterNuiCallback('complete-ticket', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    if data.type == 'vehicle' then
        ESX.TriggerServerCallback('AdvancedTicket:server:CreateTicket', function(cb)
            if cb then

                v:SendClientMessage(playerId, 91, 146, 163, ('[Vehicles Ticket]~s~ Đã ~g~tạo~s~ Ticket #%s cho ~y~%s~s~.'):format(cb, data.data.violator or data.data.plate))

            end
        end, data)
    else
        ExecuteCommand(('me viết một vé phạt và đưa cho %s.'):format(Player(data.target).state.playerName))
        TriggerServerEvent('AdvancedTicket:server:ConfirmTicket', playerId, data.target, data)
    end
    cb('ok')
end)

RegisterNuiCallback('close-menu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

---------------
------- CONFIRM
---------------

RegisterNetEvent('AdvancedTicket:client:ConfirmTicket', function(officerId, data)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        create = false,
        type = data.data.type,
        data = data.data,
        target = officerId,
        attime = data.data.attime,
        officer = Player(officerId).state.playerName
    })
end)

RegisterNuiCallback('cancel-ticket', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    ExecuteCommand(('me từ chối vé phạt từ %s và đẩy lại vé phạt về tay của %s.'):format(data.officer, data.officer))
    cb('ok')
end)

RegisterNuiCallback('confirm-ticket', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    ExecuteCommand(('me kí vào vé phạt và đưa lại cho %s.'):format(Player(data.target).state.playerName))
    TriggerServerEvent('AdvancedTicket:server:DoneTicket', playerId, data.target, data)
    cb('ok')
end)

---------------
---------- DONE
---------------

RegisterNetEvent('AdvancedTicket:client:DoneTicket', function(violator, data)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        create = false,
        done = true,
        type = data.data.type,
        data = data.data,
        target = violator,
        attime = data.data.attime,
        violator = Player(violator).state.playerName
    })
end)

RegisterNuiCallback('done-ticket', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    data.type = 'ped'
    ESX.TriggerServerCallback('AdvancedTicket:server:CreateTicket', function(cb)
        if cb then
            v:SendClientMessage(playerId, 91, 146, 163, ('[Citizen Ticket]~s~ Đã ~g~tạo~s~ Ticket #%s cho ~y~%s~s~.'):format(cb, data.data.violator))
        end
    end, data)
    cb('ok')
end)

---------------
-------- CLIENT
---------------

RegisterCommand('ticket', function()
    if LocalPlayer.state.factionCategory ~= 'police' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Police~w~.') end

    local playerId = GetPlayerServerId(PlayerId())

    local entity = GetPlayerInDirection(PlayerPedId(), 3.0)
    local type = nil

    if GetEntityType(entity) == 1 then     type = 'ped'
    elseif GetEntityType(entity) == 2 then type = 'vehicle'
    end

    if not entity then return v:SendErrorMessage(playerId, 'Không ~r~xác định được đối tượng~w~ nhận vé phạt (#1).') end

    local targetId = nil
    if type == 'ped' then         targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
    elseif type == 'vehicle' then targetId = GetVehicleNumberPlateText(entity)
    end

    if debug then
        if type == 'ped' then         print(('Entity: %s - Type: %s - Server Id: %s'):format(entity, type, targetId))
        elseif type == 'vehicle' then print(('Entity: %s - Type: %s - Plate: %s'):format(entity, type, targetId))
        end
    end

    if not targetId then return v:SendErrorMessage(playerId, 'Không ~r~xác định được đối tượng~w~ nhận vé phạt (#2).') end

    ESX.TriggerServerCallback('AdvancedTicket:server:GetTargetData', function(cb)
        local data = cb.response[1]
        if json.encode(data) == '[]' then return v:SendErrorMessage(playerId, 'Hệ thống ~r~không tìm thấy dữ liệu~w~ của đối tương này.') end
        
        NUI:CreateTicket(type, data, cb.attime, targetId)

    end, type, targetId)

end)

RegisterNetEvent('AdvancedTicket:client:ViewTicket', function(id)
    ESX.TriggerServerCallback('AdvancedTicket:server:ViewTicket', function(cb)
        if cb then
            local data = json.decode(cb[1].data)
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                create = false,
                done = false,
                view = true,
                type = cb[1].type,
                plate = cb[1].identifier,
                data = data,
                attime = data.attime,
            })
        end
    end, id)
end)