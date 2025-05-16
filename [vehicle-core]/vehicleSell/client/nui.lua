local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

local NUI = {}

SelectVehicle = function()
    local response = lib.callback.await('VehicleSell:callback:GetPlayerVehicles', source)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        reset = true,
    })
    if #response == 0 then
        SendNUIMessage({
            display = true,
            nomore = true,
        })
    else
    local count = false
        for i, v in ipairs(response) do
            local results = false
            if Vehicles.Price[v.name] then
                results = Vehicles.Price[v.name].enable
            end
            count = true
            SendNUIMessage({
                results = true,
                display = true,
                id = v.id,
                enable = results,
                selling = v.selling,
                model = v.name,
                plate = v.plate,
            })
        end
        if not count then
            SendNUIMessage({
                display = true,
                nomore = true,
            })
        end
    end
end

RegisterNUICallback('SellVehicle', function(data, cb)
    local res = lib.callback.await('VehicleSell:callback:CheckPlateOwned', source, data.plate)

    if res.results == false then return vlib:Notify(playerId, 6000, res.type, res.title, res.content) end

    local vData = Config.Vehicle[res.model]
    if not vData.enable then return vlib:Notify(playerId, 6000, 'error', 'Không thể tiến hành giao dịch', ('Phương tiện %s không được phép giao dịch.'):format(Until.Function.FirstToUpper(res.model))) end

    local title = ('%s (Plate: %s)'):format(Until.Function.FirstToUpper(res.model), data.plate)
    local LimitPrice, _ = Until.Function.MapToPercent(vData.price, Config.Percent.Price)
    local _, ReduceTax = Until.Function.MapToPercent(vData.price, Config.Percent.Tax)

    local player = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10)
    local PlayerList = {}
    for i = 1, #player do
        local pId = GetPlayerServerId(player[i].id)
        local pName = Player(GetPlayerServerId(player[i].id)).state.playerName
        table.insert(PlayerList, i, {value = pId, label = ('%s'):format(pName)})
    end

    local input = lib.inputDialog(title, {
        {type = 'select',   label = 'Người mua', options = PlayerList},
        {type = 'number', label = 'Giá tiền', description = ('Giá tiền tối thiểu bán phương tiện này là $%s, tất là bạn phải nhập số tiền lớn hơn số tiền này'):format(Until.Function.FormatNumber(math.floor(LimitPrice))), icon = 'dollar', required = true, default = math.floor(LimitPrice), min = math.floor(LimitPrice)},
        {type = 'input', label = 'Thuế hiện tại', placeholder = ('%s%%'):format(Config.Percent.Tax), disabled = true},
        {type = 'input', label = 'Số tiền thuế', placeholder = ('%s'):format(Until.Function.FormatNumber(math.floor(ReduceTax))), disabled = true, icon = 'dollar'},
        {type = 'checkbox', label = 'Người mua trả thuế'},
      })
    if not input then return end
    local results, pName = GetClosetPlayer(input[1], 10)
    if not results then return vlib:Notify(playerId, 6000, 'error', 'Không ở gần người này') end
    
    local TargetPayTax = 'Người bán'
    if input[5] then TargetPayTax = 'Người mua' end

    local alert = lib.alertDialog({
        header = ('Xác nhận giao dịch với %s'):format(Player(input[1]).state.playerName),
        content = ('Tên phương tiện: %s  \n Biển số phương tiện: %s  \n Giá thị trường: $%s  \n Giá bạn sẽ bán: $%s  \n   \n Người mua: %s  \n %s sẽ trả phí thuế $%s (%s%% của %s)'):format(Until.Function.FirstToUpper(res.model), data.plate, Until.Function.FormatNumber(vData.price), Until.Function.FormatNumber(tonumber(input[2])), Player(input[1]).state.playerName, TargetPayTax, Until.Function.FormatNumber(math.floor(ReduceTax)), Config.Percent.Tax, Until.Function.FormatNumber(vData.price)),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tiến hành bán',
            cancel  = 'Hủy giao dịch'
        }
    })
    
    if alert == 'confirm' then
        data = {
            seller  = { id = playerId, name = LocalPlayer.state.playerName },
            buyer   = { id = input[1], name = Player(input[1]).state.playerName },
            price   = { market = vData.price, sell = tonumber(input[2]), reduceTax = math.floor(ReduceTax), payTax = TargetPayTax},
            vehicle = { model = res.model, name = Until.Function.FirstToUpper(res.model), plate = data.plate }
        }
        TriggerNetEvent('VehicleSell:server:ShowPlayerBill', data)
        LocalPlayer.state:set('VehicleTrading', input[1], true)

        title = ('%s đã tiến hành giao dịch với %s'):format(LocalPlayer.state.playerName, Player(input[1]).state.playerName)
        local content = ('Phương tiện: **%s** (Biển số: **%s**)\n\
                         Số tiên giao dịch: **$%s**\n\
                         Số tiền thuế phải trả: **$%s** (**%s** sẽ trả thuế)\n\
                         Giá trị phương tiện trên thị trường: **$%s**'):format(data.vehicle.name, data.vehicle.plate, Until.Function.FormatNumber(math.floor(data.price.sell)), Until.Function.FormatNumber(math.floor(data.price.reduceTax)), data.price.payTax, Until.Function.FormatNumber(data.price.market))
        TriggerServerEvent('VehicleSell:server:SendDiscordEmbed', 'yellow', title, content)

        SetNuiFocus(false, false)
        SendNUIMessage({
            display = false,
            clear = true,
        })
    end
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)