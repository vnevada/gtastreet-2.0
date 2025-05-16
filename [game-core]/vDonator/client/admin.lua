RegisterCommand('namechange', function(source, args)
    local option = args[1]:lower()

    if exports.core_function:GetPlayerAdmin() < 5 then return noAccess(5) end

    if option == 'set' then
        local input = lib.inputDialog('Set Player Namechange', {
            { type = 'input',  label = 'Firstname', description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'input',  label = 'Lastname', description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
            { type = 'number', label = 'Số lượng', required = true },
            { type = 'textarea', label = 'Lý do', required = true },
        })

        if not input then return end

        local response = lib.callback.await('vDonator:callback:SetPlayerNamechange', source, input)

        if response == 'invalid_player' then
            return v:Notify(playerId, 6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
        end
    end
end)