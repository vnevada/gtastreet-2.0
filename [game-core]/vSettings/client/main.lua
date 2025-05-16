local NUI = {}
local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('caidat', function(source)
    NUI:ShowSetting('character')
end)

function ShowSettings()
    NUI:ShowSetting('toggle')
end
RegisterNetEvent('vSettings:client:ShowSettings', ShowSettings)


function NUI:ShowSetting(type)
    if type == 'character' then
        ESX.TriggerServerCallback('vSettings:server:GetCharacterData', function(cb)
            if cb then
                SetNuiFocus(true, true)
                SendNUIMessage({
                    display = true,
                    type = type,
                    nav = true,
                })

                SendNUIMessage({
                    display = true,
                    type = type,
                    valid = true,
                    rockstar = cb.rockstar,
                    firstname = cb.firstname,
                    lastname = cb.lastname,
                    steamId = cb.steamId,
                    discordId = cb.discordId or 0,
                    group = cb.group,
                    vSecurity = cb.vSecurity,
                })
            end
        end, GetPlayerServerId(PlayerId()))
    elseif type == 'toggle' then
        ESX.TriggerServerCallback('vSettings:server:GetPlayerData', function(cb)
            if cb then
                local results = json.decode(cb[1].settings)

                local IsNewbie = lib.callback.await('vNewbieStatus:callback:PlayerIsNewbie', source)
                    
                SetNuiFocus(true, true)
                SendNUIMessage({
                    display = true,
                    type = type,
                    nav = true,
                })
                SendNUIMessage({
                    display = true,
                    type = type,
                    valid = true,
                    toggle_ooc = results.toggle['ooc'] or 1,
                    toggle_pm = results.toggle['pm'] or 1,
                    toggle_fooc = results.toggle['fooc'] or 1,
                    toggle_hud = results.toggle['hud'] or 1,
                    toggle_discord = results.toggle['discord'] or 1,
                    toggle_keybind = results.toggle['keybind'] or 1,
                    toggle_drugsell = results.toggle['drugsell'] or 1,
                    toggle_newbie = {Status = LocalPlayer.state.NewbieTag or false, IsNewbie = IsNewbie or false}
                })
                
            end
        end, GetPlayerServerId(PlayerId()))
    elseif type == 'namechange' then
        local response = lib.callback.await('vSettings:callback:GetNameChanges')
        if response then
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                type = type,
                nav = true,
            })
            SendNUIMessage({
                display = true,
                type = type,
                valid = true,
                firstname = response.firstname,
                lastname = response.lastname,
                namechanges = response.namechanges or 0,
                characterkill = response.characterkilled == 1 or false,
            })
        end
    else
        SetNuiFocus(true, true)
        SendNUIMessage({
            display = true,
            type = type,
            nav = true,
            valid = false,
        })
    end
end

RegisterNUICallback('select-list-menu', function(data, cb)
    SendNUIMessage({clear = true})
    NUI:ShowSetting(data.type)
    cb('ok')
end)

RegisterNUICallback('linked', function(data, cb)
    if data.type == 'discord' then
        local response = lib.callback.await('vSettings:callback:GetPlayerDiscord', source)
        if response then
            local Results = lib.callback.await('vSettings:callback:LinkedDiscord', source)
            while not Results do
                Results = lib.callback.await('vSettings:callback:LinkedDiscord', source)
                Wait(100)
            end
            if Results.Type == 'Available' then
                local alert = lib.alertDialog({
                    header = 'Liên kết Discord với các nhân vật',
                    content = ('Hệ thống đã cho thấy các nhân vật phía dưới thuộc quyền sở hữu của Steam bạn, khi liên kết toàn bộ các nhân vật này đều được liên kết với Discord của bạn: \n%s\nSteam ID: %s \n\nDiscord ID: %s (%s)\n\n%s\n\n Hãy kiểm tra trước khi thực hiện thao tác liên kết, nếu có vấn đề hãy tạo Ticket tại Discord để được Admin hỗ trợ.'):format(Results.Character, Results.SteamID, Results.DiscordID, Results.Username, Results.Roles),
                    centered = true,
                    cancel = true,
                    labels = {
                        confirm = 'Liên kết',
                        cancel  = 'Hủy bỏ',
                    }
                })
                if alert == 'confirm' then
                    response = lib.callback.await('vSettings:callback:StartLinked', source, 'discord')
                    if response then
                        vlib:Notify(playerId, 10000, 'success', 'Đã liên kết Discord', 'Bạn đã liên kết với tài khoản Discord, hãy reconnect ngay bây giờ để hệ thống cập nhật dữ liệu.')
                    end
                else
                    NUI:ShowSetting('character')
                end
            else
                vlib:Notify(playerId, 10000, 'error', 'Không thể liên kết Discord', 'Discord hiện tại của bạn đang sử dụng đã được liên kết với một Steam ID khác, vui lòng liên hệ Admin tại Discord nếu đây là sự cố.')
            end
        else
            vlib:Notify(playerId, 10000, 'error', 'Không thể liên kết Discord', 'Có vẻ như bạn chưa mở App Discord, hãy thoát game và mở Discord trước mở ứng dụng nền tảng FiveM & tham gia vào máy chủ. Nếu có vấn đề lỗi hãy tạo Ticket tại Discord để được hỗ trợ.')
        end
    end
    NUI:ShowSetting('character')
    cb('ok')
end)

RegisterNUICallback('update-character', function(data, cb)
    local data = {
        vSecurity = data.vSecurity
    }
    TriggerNetEvent('vSettings:server:UpdateCharacter', data)
    cb('ok')
end)

RegisterNUICallback('namechange', function(data, cb)
    local alert = lib.alertDialog({
        header = 'Xác nhận đổi tên',
        content = ('Bạn có chắc chắn muốn đổi tên thành %s %s ?'):format(data.firstname, data.lastname),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Xác nhận',
            cancel  = 'Hủy bỏ',
        }
    })
     
    if alert == 'confirm' then
        TriggerNetEvent('vSettings:server:ChangeName', data)
    end
    cb('ok')
end)

RegisterNUICallback('update-toggle', function(data, cb)
    local settings = {
        toggle = {
            ooc = data.ooc,
            pm = data.pm,
            fooc = data.fooc,
            hud = data.hud,
            discord = data.discord,
            keybind = data.keybind,
            drugsell = data.drugsell,
        },
        trophy = {}
    }
    TriggerNetEvent('vSettings:server:UpdateToggle', settings, data.newbie)
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({display = false, clear = true})
    cb('ok')
end)