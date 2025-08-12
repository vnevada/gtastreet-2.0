local v = exports.core_function

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local coords = vector3(452.351, -977.250, 30.661)
local ticketAnchorId = nil

-- Hàm gọi khi nhấn E
local function OpenTicketCheck()
    CheckTicket('citizen')  -- giữ nguyên logic cũ
end

-- Tạo anchor E với prompt
CreateThread(function()
    Wait(500) -- đợi hệ thống sẵn sàng

    -- Gỡ anchor cũ nếu có
    if ticketAnchorId then
        exports['tom_interaction']:RemoveEAnchor(ticketAnchorId)
        ticketAnchorId = nil
    end

    -- Thêm anchor
    ticketAnchorId = exports['tom_interaction']:AddEAnchorAtCoords(
        coords,
        "E",  -- ký hiệu trên nút
        {
            offset         = vector3(0.0, 0.0, 0.5),  -- E nổi 0.5m
            radius         = 2.0,                     -- khoảng cách bấm
            maxVisibleDist = 15.0,                    -- khoảng cách thấy E
            requireLos     = false,                    -- cần nhìn thấy
            prompt         = "Bấm E để kiểm tra Ticket", -- ✅ prompt
            callback       = function()
                OpenTicketCheck()
            end
        }
    )
end)

-- Xoá anchor khi resource stop
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    if ticketAnchorId then
        exports['tom_interaction']:RemoveEAnchor(ticketAnchorId)
        ticketAnchorId = nil
    end
end)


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

RegisterNuiCallback('close-menu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

function CheckTicket(type)
    local playerId = GetPlayerServerId(PlayerId())

    if type == 'citizen' then
        ESX.TriggerServerCallback('PayTicket:server:CitizenTicket', function(cb)
            if cb then
                SendNUIMessage({
                    display = true,
                    type = 'citizen',
                    nav = true,
                })
                SetNuiFocus(true, true)
                for i, v in pairs(cb) do
                    local data = json.decode(v.data)
                    local price = data.price:gsub('%$', '')
                    SendNUIMessage({
                        display = true,
                        type = 'citizen',
                        nav = false,
                        ticketId = v.id,
                        officer = data.officer,
                        badgenum = data.badgenum,
                        time = data.attime,
                        price = data.price:gsub('%$', ''),
                        realPrice = formatInt(tonumber(price))
                    })
                end

            end
        end, playerId)
    elseif type == 'vehicle' then
        ESX.TriggerServerCallback('PayTicket:server:VehicleTicket', function(cb)
            if cb then
                SendNUIMessage({
                    display = true,
                    type = 'vehicle',
                    nav = true,
                })
                SetNuiFocus(true, true)
                for i, v in pairs(cb) do
                    local data = json.decode(v.data)
                    local data = data.data
                    local price = data.price:gsub('%$', '')
                    SendNUIMessage({
                        display = true,
                        type = 'vehicle',
                        nav = false,
                        
                        ticketId = v.id,
                        plate = v.identifier,
                        officer = data.officer,
                        badgenum = data.badgenum,
                        time = data.attime,
                        price = data.price:gsub('%$', ''),
                        realPrice = formatInt(tonumber(price))
                    })
                end

            end
        end, playerId)
    end
end

RegisterNuiCallback('ticket-view', function(data, cb)
    TriggerEvent('AdvancedTicket:client:ViewTicket', data.id)
    cb('ok')
end)

RegisterNuiCallback('ticket-check', function(data, cb)
    CheckTicket(data.type)
    cb('ok')
end)

RegisterNuiCallback('ticket-pay', function(data, cb)

    local playerId = GetPlayerServerId(PlayerId())

    if exports.ox_inventory:GetItemCount('money') < data.price then return v:SendErrorMessage(playerId, ('Bạn ~r~không có đủ $%s~w~ để thanh toán vé phạt.'):format(formatInt(data.price))) end

    ESX.TriggerServerCallback('PayTicket:server:RemoveTicket', function(cb)
        if cb then
            v:SendClientMessage(playerId, 91, 146, 163, ('[Ticket]~s~ Bạn ~g~đã thanh toán~w~ Ticket ~s~#%s~w~.'):format(data.id))

            local content = ('**%s** đã thanh toán **Ticket %s** với chi phí là **$%s**'):format(LocalPlayer.state.playerName, data.id, formatInt(data.price))
            TriggerServerEvent('AdminLog:server:TicketLogs', 16768589, ('%s - Thanh toán vé phạt'):format(LocalPlayer.state.playerName), content)

            SendNUIMessage({
                clear = true,
            })
            CheckTicket(data.type)

        end
    end, data.id, data.price)
    cb('ok')
end)