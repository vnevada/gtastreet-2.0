local JobFunc   = exports['job_function']
local vlib      = exports['core_function']

local playerId  = GetPlayerServerId(PlayerId()) or cache.serverId

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end


RegisterNetEvent('VehicleSell:client:ShowPlayerBill', function(data)
    local alert = lib.alertDialog({
        header = ('Xác nhận giao dịch với %s'):format(data.seller.name),
        content = ('Tên phương tiện: %s  \n Biển số phương tiện: %s  \n Giá thị trường: $%s  \n Giá họ sẽ bán: $%s **(Số tiền bạn sẽ phải trả)** \n   \n Người bán: %s  \n %s sẽ trả phí thuế $%s (%s%% của %s)'):format(
        
        data.vehicle.name, data.vehicle.plate, Until.Function.FormatNumber(data.price.market), Until.Function.FormatNumber(data.price.sell), data.seller.name, data.price.payTax, Until.Function.FormatNumber(math.floor(data.price.reduceTax)), Config.Percent.Tax, Until.Function.FormatNumber(data.price.market)),
        
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Xác nhận mua',
            cancel  = 'Hủy giao dịch'
        }
    })

    if alert == 'confirm' then
        local res = lib.callback.await('VehicleSell:callback:AcceptTrading', source, data)
        if res then
            if res.type ~= nil then return vlib:Notify(playerId, res.seconds or 6000, res.type, res.title, res.content) end
            for i, v in pairs(res) do
                print(i or playerId, v.seconds, v.type, v.title, v.content)
                vlib:Notify(i or playerId, v.seconds or 6000, v.type, v.title, v.content)
            end
        else
            vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra...')
        end

    else
        vlib:Notify(data.seller.id, 6000, 'hint', ('%s đã từ chối giao dịch'):format(LocalPlayer.state.playerName))
        local title = ('%s đã từ chối giao dịch với %s'):format(LocalPlayer.state.playerName, data.seller.name)
        TriggerServerEvent('VehicleSell:server:SendDiscordEmbed', 'red', title)
    end
end)