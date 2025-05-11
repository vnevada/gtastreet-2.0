local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('ab', function(source, args)
    local option = args[1]:lower()

    if vlib:GetPlayerAdmin() < 5 then return vlib:noAccess(5) end

    if option == 'set' then
        local TargetId = tonumber(args[2])
        if type(TargetId) ~= 'number' then return Notify(6000, 'error', 'Vui lòng nhập giá trị là chữ số') end

        local TargetData = lib.callback.await('BusinessCore:callback:GetPlayerFromId', source, TargetId)
        if not TargetData then return Notify(6000, 'error', 'Người chơi không hợp lệ.') end

        local input = lib.inputDialog(('Set %s (%s) to Business'):format(TargetData.name, TargetData.id), {
            {type = 'input', label = 'Nhập Tag của Business', description = 'Lưu ý rằng hãy nhập Tag của doanh nghiệp chứ không phải tên.', required = true, min = 2, max = 16},
        })
        if not input then return end

        local BusinessData = lib.callback.await('BusinessCore:callback:GetBusinessFromTag', source, string.upper(input[1]))
        local data = {
            name     = BusinessData[1].name,
            tag      = BusinessData[1].tag,
            type     = BusinessData[1].type,
            category = BusinessData[1].category,
            rank     = 0,
            division = 1,
            colour   = BusinessData[1].colour,
        }
        for i, v in pairs(json.decode(BusinessData[1].rank)) do data.rank = v.id end

        TriggerNetEvent('BusinessCore:server:SetPlayerStateBag', TargetData.id, TargetData.name, data)
    end
end)