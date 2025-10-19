local Bridge = require('bridge.loader'):Load()
local activeTaxis = {}

-- ================= UTILS =================
local function SafeDebug(msg, level)
    if Bridge.Debug then
        Bridge.Debug(msg, level)
    else
        print(('[AutoTaxi][%s] %s'):format(level or 'INFO', msg))
    end
end

local function GetActiveTaxiCount()
    local count = 0
    for _, active in pairs(activeTaxis) do
        if active then count = count + 1 end
    end
    return count
end

local function RemoveActiveTaxi(source)
    activeTaxis[source] = nil
    SafeDebug('Removed active taxi for player ' .. source, 'info')
end

-- ================= CALLBACKS =================

-- Client yêu cầu taxi
lib.callback.register('anox-autotaxi:server:requestTaxi', function(source)
    if activeTaxis[source] then
        SafeDebug('Player ' .. source .. ' already has active taxi', 'warning')
        return false
    end
    if GetActiveTaxiCount() >= Config.Taxi.MaxActiveTaxis then
        SafeDebug('Max active taxi limit reached', 'warning')
        return false
    end
    activeTaxis[source] = true
    SafeDebug('Player ' .. source .. ' requested taxi', 'info')
    return true
end)

-- Kiểm tra tiền
lib.callback.register('anox-autotaxi:server:checkFunds', function(source, amount)
    if not amount or amount <= 0 then return false end
    return Bridge.HasMoney(source, amount, Config.Fare.Currency)
end)

-- Thanh toán toàn bộ cước
lib.callback.register('anox-autotaxi:server:payFare', function(source, fare)
    local maxFare = Config.Fare.MaxFare or 10000
    if type(fare) ~= 'number' or fare < Config.Fare.BaseFare or fare > maxFare then
        SafeDebug('Invalid fare from player ' .. source, 'warning')
        RemoveActiveTaxi(source)
        return false
    end
    if not activeTaxis[source] then
        SafeDebug('Player ' .. source .. ' tried to pay without active taxi', 'warning')
        return false
    end

    if Bridge.HasMoney(source, fare, Config.Fare.Currency) then
        Bridge.RemoveMoney(source, fare, Config.Fare.Currency)
        Bridge.Notify(source, 'Auto Taxi', _L('notifications.payment_successful'), 'success')
        SafeDebug(('Player %s paid %s for taxi'):format(source, fare), 'success')
        RemoveActiveTaxi(source)
        return true
    else
        Bridge.Notify(source, 'Auto Taxi', _L('notifications.insufficient_funds'), 'error')
        RemoveActiveTaxi(source)
        return false
    end
end)

-- Thanh toán một phần cước khi rời sớm
lib.callback.register('anox-autotaxi:server:payPartialFare', function(source, fare)
    local maxFare = Config.Fare.MaxFare or 10000
    if type(fare) ~= 'number' or fare < 0 or fare > maxFare then
        SafeDebug('Invalid partial fare from player ' .. source, 'warning')
        RemoveActiveTaxi(source)
        return false
    end
    if not activeTaxis[source] then
        SafeDebug('Player ' .. source .. ' tried to pay partial fare without active taxi', 'warning')
        return false
    end

    local success = false
    if fare > 0 and Bridge.HasMoney(source, fare, Config.Fare.Currency) then
        Bridge.RemoveMoney(source, fare, Config.Fare.Currency)
        Bridge.Notify(source, 'Auto Taxi', _L('notifications.partial_fare_paid', fare), 'warning')
        SafeDebug(('Player %s paid partial fare %s'):format(source, fare), 'info')
        success = true
    else
        SafeDebug(('Player %s insufficient funds for partial fare %s'):format(source, fare), 'warning')
        success = false
    end

    RemoveActiveTaxi(source)
    return success
end)

-- Hủy taxi
lib.callback.register('anox-autotaxi:server:cancelTaxi', function(source)
    RemoveActiveTaxi(source)
    SafeDebug('Player ' .. source .. ' canceled taxi', 'info')
    return true
end)

-- Khi spawn taxi thất bại
lib.callback.register('anox-autotaxi:server:taxiFailed', function(source)
    RemoveActiveTaxi(source)
    SafeDebug('Taxi failed for player ' .. source, 'warning')
    return true
end)

-- Xóa taxi khi người chơi rời
AddEventHandler('playerDropped', function(reason)
    local playerSource = source
    RemoveActiveTaxi(playerSource)
end)

-- ================= CLEANUP LOOP =================
-- Dọn ghost taxi mỗi phút
CreateThread(function()
    while true do
        Wait(60000)
        for src, _ in pairs(activeTaxis) do
            if not GetPlayerName(src) then
                RemoveActiveTaxi(src)
            end
        end
    end
end)

-- Debug command (chỉ cho admin)
RegisterCommand('taxi_count', function(src)
    Bridge.Notify(src, 'Auto Taxi', 'Hiện có ' .. GetActiveTaxiCount() .. ' taxi hoạt động.', 'info')
end, true)
