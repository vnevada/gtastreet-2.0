RegisterCommand('apa', function(source, args)
    local option = args[1]:lower()

    if exports.core_function:GetPlayerAdmin() < 5 then return noAccess(5) end

    if option == 'set' then
        local input = lib.inputDialog('Set Premium Account', {
            { type = 'input',       label = 'Firstname', description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'input',       label = 'Lastname', description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'date',        label = 'Thời hạn', required = true },
            { type = 'textarea',    label = 'Lý do', description = 'Hãy nhập lý do Set cho nhân vật này', required = true},
        })

        if not input then return end

        local response = lib.callback.await('PremiumAccount:callback:SetPlayerPremium', source, input)

        if response == 'invalid_player' then
            return Notify(6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
        elseif response == 'invalid_discord' then
            return Notify(6000, 'error', 'Người chơi chưa liên kết Discord')
        end
    elseif option == 'bonus' then
        local input = lib.inputDialog('Bonus Premium Account', {
            { type = 'input',       label = 'Firstname', description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'input',       label = 'Lastname', description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'number',      label = 'Ngày', description = 'Tính bằng ngày', required = true },
        })

        if not input then return end

        local response = lib.callback.await('PremiumAccount:callback:BonusPremiumAccount', source, input)

        if response == 'invalid_player' then
            return Notify(6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
        elseif response == 'invalid_discord' then
            return Notify(6000, 'error', 'Người chơi chưa liên kết Discord')
        end
    end
end)
