RegisterCommand('asociety', function(source, args)
    local option = args[1]:lower()

    if option == 'create' then
        local input = lib.inputDialog('Create Society', {
            {type = 'input', label = 'Name', required = true, min = 4, max = 32},
            {type = 'input', label = 'Faction/Business Tag', required = true, min = 1, max = 32},
            {type = 'input', label = 'Discord Webhook'},
        })
        if not input then return end
        local res = lib.callback.await('vSociety:callback:CreateNewSociety', source, input)
        
        if res then Notify(6000, 'success', ('Bạn đã khởi tạo Society %s cho %s'):format(input[1], input[2]))
        else Notify(6000, 'error', 'Có lỗi xảy ra...')
        end
    elseif option == 'edit' then

        local response = lib.callback.await('vSociety:callback:GetSociety')
        local selection = {}
        for i, v in pairs(response) do
            table.insert(selection, i, { value = v.tag, label = ('%s - %s (%s)'):format(i, v.name, v.tag)})
        end

        local input = lib.inputDialog('Edit Society', {
            { type = 'select',   label = 'Lựa chọn Society',  options = selection, required = true },
            { type = 'input', label = 'Name', min = 4, max = 32},
            { type = 'input', label = 'Faction/Business Tag', min = 1, max = 32},
            { type = 'input', label = 'Discord Webhook'},
        })
        if not input then return end
        local res = lib.callback.await('vSociety:callback:EditSociety', source, input)
        
        if res then Notify(6000, 'success', ('Bạn đã điều chỉnh Society %s'):format(input[1]))
        else Notify(6000, 'error', 'Có lỗi xảy ra...')
        end
    end
end)