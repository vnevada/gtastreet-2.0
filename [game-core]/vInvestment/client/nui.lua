local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

--- @params focus boolean
--- @return nil
function OpenNUI(focus)
    if LocalPlayer.state.isRansack then return vlib:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end

    local response = lib.callback.await('vInvestment:callbacK:GetPlayerHistory')
    local newClass = 0
    LocalPlayer.state.invBusy = true
    for i, v in pairs(response) do
        if v.status == 'Hoàn thành' and v.type == Config.Limit.Type then
            newClass += 1
        end
    end

    SendNUIMessage({
        display = true,
        type    = 'invest',
        invest  = Config.InvestType,
        newClass = newClass >= Config.Limit.Max
    })
    SetNuiFocus(focus, focus)
    exports.ox_inventory:closeInventory()
end

--- @params focus boolean
--- @params clear boolean
--- @return nil
function ClosedNUI(focus, clear)
    SendNUIMessage({
        display = false,
        clear   = clear,
    })
    SetNuiFocus(focus, focus)
    LocalPlayer.state.invBusy = false
end

RegisterNUICallback('selected-item', function(data, cb)
    for i, v in pairs(Config.InvestType) do
        if v.title == data.type then
            local alert = lib.alertDialog({
                header = ('Đầu tư gói %s?'):format(data.type),
                content = ('Bạn sẽ phải chi trả $%s cho gói đầu tư này.\n\nNhận lại lợi nhuận là $%s khi hoàn thành việc Online liên tục trong %s giờ.\n\nHãy lưu ý, chỉ cần bạn thoát khỏi trò chơi hoặc AFK thì gói đầu tư sẽ bị hủy bỏ.'):format(
                    Until.Function.FormatNumber(v.price),
                    Until.Function.FormatNumber(v.profit),
                    v.hours
                ),
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Đầu tư!',
                    cancel  = 'Hủy bỏ'
                }
            })

            if alert == 'confirm' then
                if Until.Function.HasResource(Config.Inventory) then
                    if Config.Inventory == 'ox_inventory' then
                        if exports.ox_inventory:GetItemCount('money') < v.price then
                            return Notify(6000, 'error', 'Không đủ tiền để đầu tư', ('Bạn không có đủ $%s để tiến hành đầu tư gói %s.'):format(Until.Function.FormatNumber(v.price), v.title))
                        end
                    else
                        -- Your code...
                    end
                end
                if LocalPlayer.state.isRansack then return vlib:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end
                if LocalPlayer.state.Investment then return Notify(6000, 'error', 'Không thể đầu tư', 'Bạn đang trong quá trình đầu tư, hãy sử dụng /my invest để kiểm tra.') end
                
                data = {
                    hours   = v.hours,
                    profit  = v.profit,
                    price   = v.price,
                    type    = v.title,
                }
                ClosedNUI(false, true)
                SetPlayerInvesting(data)
            end
    
        end
    end
    cb('ok')
end)

RegisterNUICallback('finished', function(data, cb)
    ClosedNUI(false, true)
    cb('ok')
end)

RegisterNUICallback('check-history', function(data, cb)
    local response = lib.callback.await('vInvestment:callbacK:GetPlayerHistory')
    if json.encode(response) == '[]' or not response then return Notify(6000, 'error', 'Không có lịch sử đầu tư.') end
    
    SendNUIMessage({
        display = true,
        type    = 'history',
        history  = response,
    })
    cb('ok')
end)