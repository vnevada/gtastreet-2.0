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

-- ========== TICKET CHECK using ox_target (IndicatorDot + SphereZone) ==========

-- yêu cầu: biến `coords` đã là vector3(x,y,z)
local coords = vector3(450.18, -975.92, 30.66)

local ticketPair = { dotId = nil, zoneId = nil }

local function cleanupTicketPair()
    if ticketPair.dotId then
        pcall(function() exports.ox_target:RemoveIndicatorDot(ticketPair.dotId) end)
        ticketPair.dotId = nil
    end
    if ticketPair.zoneId then
        pcall(function() exports.ox_target:removeZone(ticketPair.zoneId) end)
        ticketPair.zoneId = nil
    end
end

local function makeStableId(prefix, v3)
    return (("%s_%.2f_%.2f_%.2f"):format(prefix, v3.x, v3.y, v3.z)):gsub("%-","_")
end

CreateThread(function()
    Wait(500) -- đợi ox_target/exports sẵn sàng

    -- Gỡ cũ (nếu có)
    cleanupTicketPair()

    -- ID ổn định theo toạ độ
    local idBase = makeStableId("ticket_check", coords)

    -- 1) DOT hiển thị
    pcall(function() exports.ox_target:RemoveIndicatorDot(idBase) end)
    exports.ox_target:AddIndicatorDot(idBase, coords, {
        distance = 3.0,   -- tầm eye nhìn thấy dot
        zOffset  = 0.55,  -- nâng chấm lên 0.55m
    })
    ticketPair.dotId = idBase

    -- 2) ZONE target để eye “đá” và hiện option
    ticketPair.zoneId = exports.ox_target:addSphereZone({
        coords      = coords,
        radius      = 2.2,     -- vùng bắt target
        debug       = false,
        drawSprite  = false,    -- dot đã có ở trên
        showRadius  = false,
        zOffset     = 0.55,
        options     = {
            {
                name     = idBase .. ":open",
                icon     = "fa-solid fa-ticket",
                label    = "Bấm để kiểm tra Ticket",
                distance = 2.8,  -- tầm để option hiện khi eye bám
                onSelect = function()
                    OpenTicketCheck()
                end
            }
        }
    })
end)

-- Xoá khi resource stop
AddEventHandler("onResourceStop", function(res)
    if res ~= GetCurrentResourceName() then return end
    cleanupTicketPair()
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