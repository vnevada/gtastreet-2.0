local Client = {}

RegisterCommand('fixbug', function(source)
    local content = ''
    local count = 0
    for i, v in pairs(Config.Option) do
        if v.Enable then
            count += 1
            content = ('%s\n\n%s'):format(content, (v.Content):format(count))
        end
    end

    local alert = lib.alertDialog({
        header = 'Tính năng Fix Bug',
        content = ('Xin chào %s. Sau đây là một số tính năng có sẵn của hệ thống Fix Bug do máy chủ tạo ra nhầm hỗ trợ người chơi%s\n\n**Việc lạm dụng các tính năng này sẽ bị xử lý bởi Admin, mọi thao tác liên quan sẽ được gửi về Server Logs**'):format(LocalPlayer.state.playerName, content),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tiếp tục',
            cancel  = 'Hủy bỏ'
        }
    })
     
    if alert == 'confirm' then
        Client.Menulist()
    end
end)

Client.Menulist = function()
    local options = {}
    for i, v in pairs(Config.Option) do
        if v.Enable then
            table.insert(options, {value = i, label = i .. ' Bug'})
        end
    end

    local input = lib.inputDialog('Lựa chọn Fixbug', {
        { type = 'select',   label = 'Lựa chọn có sẵn',  options = options, required = true },

    })
    if not input then return end

    for i, v in pairs(Config.Option) do
        if input[1] == i then
            v.onFunction()
            SendDiscordLog('yellow', ('%s đã sử dụng %s Fix Bug'):format(LocalPlayer.state.playerName, i), ('%s'):format(GetEntityCoords(PlayerPedId())))
        end
    end
end

SendDiscordLog = function(color, title, content)
    if Config.Logs.Enable then
        TriggerServerEvent('vFixBug:server:SendDiscordEmbed', color, title, content)
    end
end