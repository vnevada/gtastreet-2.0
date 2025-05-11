local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('pbm', function(source, args)
    if Config.Permission then
        if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
    end
    
    local option = tostring(args[1]):lower()
    if json.encode(args) == '[]' then 
        vlib:ArgsNull('/pbm [lựa chọn]', 'Lệnh dùng để thao tác các chức năng của Black Market dành cho người chơi.') 
        return vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Các lựa chọn: list, view, point, take.')
    end

    if option == 'list' then
        local response = lib.callback.await('vBlackMarket:callback:GetMyRequest', source)

        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Không có dữ liệu về đơn hàng của bạn.')
        else
            for i, v in pairs(response) do
                local status = 'Chưa chấp nhận'
                if v.status == 1 then status = 'Đã chấp nhận' end
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~%s~s~ - Status: ~y~%s~s~ - Code: ~y~%s~s~'):format(i, status, v.code))
                local Coords = json.decode(v.coords)
                local Street = GetStreetNameFromHashKey(GetStreetNameAtCoord(Coords.x, Coords.y, Coords.z))
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~Vị trí đơn hàng tại: ~y~%s~s~'):format(Street))
            end
            vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Sử dụng ~y~/pbm point~s~ để đánh dấu vị trí của đơn hàng.')
            vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Sử dụng ~y~/pbm view~s~ để xem chi tiết đơn hàng của bạn.')
        end        
    elseif option == 'view' then
        local input = lib.inputDialog('Kiểm tra đơn hàng', {
            {type = 'input', password = true, label = 'Mã đơn hàng'}
        })
        if not input then return end

        local response = lib.callback.await('vBlackMarket:callback:GetRequestFromCode', source, input[1])

        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Mã đơn hàng không hợp lệ')
        else
            if response[1].auth ~= LocalPlayer.state.playerName then
                return Notify(6000, 'error', 'Đơn hàng này không phải của bạn.')
            end
            local data = json.decode(response[1].item)
            local item = ''
            local PayItem = ''
            local TotalPay = {}
            for i, v in pairs(data) do
                if v.item then
                    item = ('%s%s. %s (Số lượng: %s | Chi trả: x%s %s)\n'):format(item, i, v.label, v.count, Client.Function.FormatNumber(math.floor(v.required.count*v.count)), Until.Function.FirstToUpper(v.required.item))
                    
                    if TotalPay[v.required.item] then
                        TotalPay[v.required.item] += tonumber(v.required.count*v.count)
                    else
                        TotalPay[v.required.item] = tonumber(v.required.count*v.count)
                    end
                end
            end

            for i, count in pairs(TotalPay) do
                PayItem = ('%sx%s %s\n\n'):format(PayItem, Client.Function.FormatNumber(count), Until.Function.FirstToUpper(i))
            end

            lib.alertDialog({
                header = ('Đơn hàng %s'):format(response[1].code),
                content = ('Giỏ hàng của: %s\n\n%s\n\nBạn đã chi trả:\n\n%s'):format(response[1].auth, item, PayItem),
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Okay',
                    cancel  = 'Hủy bỏ'
                }
            })

            
        end
    elseif option == 'point' then
        FindPoint()
    elseif option == 'take' then
        local alert = lib.alertDialog({
            header = 'Lưu ý trước khi lấy hằng',
            content = 'Hãy kiểm tra túi đồ của bạn có đủ ô trống tương ứng với số lượng vật phẩm hay không! Bởi vì bên phía Admin sẽ không chịu trách nhiệm trường hợp mất vật phẩm vì túi đồ không còn ô chứa.',
            centered = true,
            cancel = false,
            labels = {
                confirm = 'Okay!',
            }
        })
        if alert then
            local input = lib.inputDialog('Kiểm tra đơn hàng', {
                {type = 'input', password = true, label = 'Mã đơn hàng'}
            })
            if not input then return end
        
            local response = lib.callback.await('vBlackMarket:callback:GetRequestFromCode', source, input[1])
        
            if json.encode(response) == '[]' then
                return Notify(6000, 'error', 'Mã đơn hàng không hợp lệ')
            else
                if response[1].auth ~= LocalPlayer.state.playerName then
                    return Notify(6000, 'error', 'Đơn hàng này không phải của bạn.')
                end

                if response[1].status == 0 then
                    return Notify(6000, 'error', 'Đơn hàng này chưa được chấp nhận.')
                end

                local Coords = json.decode(response[1].coords)
                local pCoords = GetEntityCoords(PlayerPedId())
                local dist = #(pCoords - vec3(Coords.x, Coords.y, Coords.z))

                if dist < 5 then
                    local data = json.decode(response[1].item)
                    TriggerNetEvent('vBlackMarket:server:RemoveRequest', response[1].code)
                    for i, v in pairs(data) do
                        TriggerNetEvent('vBlackMarket:server:AddItem', v.item, v.count, 0, response[1].code)
                        Notify(10000, 'success', ('+%s %s'):format(v.count, v.label))
                    end
                else
                    Notify(6000, 'error', 'Bạn không ở gần vị trí lấy hàng')
                end
            end
        end
    end
end)

local Blips = nil

function FindPoint()
    local input = lib.inputDialog('Kiểm tra đơn hàng', {
        {type = 'input', password = true, label = 'Mã đơn hàng'}
    })
    if not input then return end

    local response = lib.callback.await('vBlackMarket:callback:GetRequestFromCode', source, input[1])

    if json.encode(response) == '[]' then
        return Notify(6000, 'error', 'Mã đơn hàng không hợp lệ')
    else
        if response[1].auth ~= LocalPlayer.state.playerName then
            return Notify(6000, 'error', 'Đơn hàng này không phải của bạn.')
        end
        
        local Coords = json.decode(response[1].coords)

        if Blips then
            RemoveBlip(Blips)
        end
        Blips = AddBlipForCoord(vec3(Coords.x, Coords.y, Coords.z))
        SetBlipRoute(Blips, true)
        SetBlipRouteColour(Blips, 1)
        SetBlipSprite(Blips, 457)
        SetBlipColour(Blips, 1)
        SetBlipDisplay(Blips, 4)
        SetBlipScale(Blips, 1.2)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(("~r~BM - %s"):format(response[1].code))
        EndTextCommandSetBlipName(Blips)

        local SetBlip = true
        while SetBlip do
            local Sleep = 1
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - vec3(Coords.x, Coords.y, Coords.z))
            if dist < 10 then
                if dist < 3 then
                    if Blips then
                        RemoveBlip(Blips)
                        SetBlip = false
                    end
                end
                DrawMarker(1, vec3(Coords.x, Coords.y, Coords.z-1.3), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 1
            end
            Wait(Sleep)
        end

        vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Sử dụng lệnh ~y~/pbm take~s~ để tiến hành lấy hàng.')
    end
end