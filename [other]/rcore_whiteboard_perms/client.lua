local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

RegisterCommand('whiteboard', function(source)
    if LocalPlayer.state.Advanced == 'Advanced' or vlib:GetPlayerAdmin() == 5 then
        local input = lib.inputDialog('Whiteboard Permission', {
            { type = 'select', label = 'Tùy chọn', default = 'add_user', options = {
                    { value = 'add_user',       label = 'Thêm người dùng' },
                    { value = 'edit_user',      label = 'Chỉnh sửa người dùng' },
                    { value = 'remove_user',    label = 'Xóa người dùng' },
                }
            },
        })
        if not input then return end

        if input[1] == 'add_user' then
            input = lib.inputDialog('Whiteboard Permission', {
                { type = 'input', label = 'Tùy chọn', default = 'Thêm người dùng', disabled = true },
                { type = 'input', label = 'Tên nhân vật', required = true },
                { type = 'select', label = 'Quyền hạn', options = {
                        { value = 'Advanced',   label = 'Advanced' },
                        { value = 'Simple',     label = 'Simple' },
                    }
                },
                { type = 'input', label = 'Ghi chú' },

            })
            if not input then return end

            local response = lib.callback.await('Whiteboard:server:AddPermission', source, input, input[2])
            if response.results then
                vlib:Notify(playerId, 6000, 'success', 'Đã thêm quyền hạn mới', ('Bạn đã thêm quyền hạn %s cho %s.'):format(input[2], input[3]))
            else
                vlib:Notify(playerId, 6000, 'error', 'Không thể thêm quyền hạn', ('Không thể thêm quyền hạn vì hệ thống đã phát hiện lỗi ERROR %s.'):format(response.error))
            end
        elseif input[1] == 'edit_user' then
            local response = lib.callback.await('Whiteboard:server:GetPlayers')

            local players = {}
            for i, v in pairs(response) do
                table.insert(players, {label = v.name, value = v.name})
            end

            input = lib.inputDialog('Whiteboard Permission', {
                { type = 'input', label = 'Tùy chọn', default = 'Chỉnh sửa người dùng', disabled = true },
                { type = 'select', label = 'Người dùng', default = players[1].value, options = players},
                { type = 'select', label = 'Quyền hạn', options = {
                        { value = 'Advanced',   label = 'Advanced' },
                        { value = 'Simple',     label = 'Simple' },
                    }
                },
            })
            if not input then return end

            response = lib.callback.await('Whiteboard:server:EditPermission', source, input)
            if response.results then
                vlib:Notify(playerId, 6000, 'success', 'Đã chỉnh sửa quyền hạn', ('Bạn đã chỉnh sửa quyền hạn của %s thành %s.'):format(input[2], input[3]))
            else
                vlib:Notify(playerId, 6000, 'error', 'Không thể chỉnh sửa quyền hạn', ('Không thể chỉnh sửa quyền hạn vì hệ thống đã phát hiện lỗi ERROR %s.'):format(response.error))
            end
        elseif input[1] == 'remove_user' then
            local response = lib.callback.await('Whiteboard:server:GetPlayers')

            local players = {}
            for i, v in pairs(response) do
                table.insert(players, {label = v.name, value = v.name})
            end

            input = lib.inputDialog('Whiteboard Permission', {
                { type = 'input', label = 'Tùy chọn', default = 'Xóa người dùng', disabled = true },
                { type = 'select', label = 'Người dùng', default = players[1].value, options = players},
            })
            if not input then return end

            response = lib.callback.await('Whiteboard:server:RemovePermission', source, input)
            if response.results then
                vlib:Notify(playerId, 6000, 'success', 'Đã xóa quyền hạn', ('Bạn đã xóa quyền hạn của %s.'):format(input[2]))
            else
                vlib:Notify(playerId, 6000, 'error', 'Không thể xóa quyền hạn', ('Không thể chỉnh sửa quyền hạn vì hệ thống đã phát hiện lỗi ERROR %s.'):format(response.error))
            end
        end
    end
end)

RegisterNetEvent('Whiteboard:client:UpdateStateBag', function(type, value)
    if type == 'add' then
        LocalPlayer.state:set('Whiteboard', value, true)
    elseif type == 'edit' then
        LocalPlayer.state:set('Whiteboard', value, true)
    elseif type == 'remove' then
        LocalPlayer.state:set('Whiteboard', value or nil, true)
    else
        LocalPlayer.state:set('Whiteboard', value or nil, true)
    end
end)