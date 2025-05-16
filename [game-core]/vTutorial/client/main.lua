local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('atutorial', function(source)
    if vlib:GetPlayerAdmin() > 1 then 
        LocalPlayer.state:set('Tutorial', tonumber(1), true)
        lib.callback.await('vTutorial:callback:SetPlayerTutorial', source, tonumber(1))
        StartTutorial(false)
    end
end)

RegisterCommand('huyhuongdan', function(source, args)
    local results = lib.callback.await('vTutorial:callback:GetPlayerTutorial', source)

    if results.tutorial > 0 then
        LocalPlayer.state:set('Tutorial', tonumber(args[1]), true)
        lib.callback.await('vTutorial:callback:SetPlayerTutorial', source, 0)
        StartTutorial(false)
        ClearBlip()
        Notify(6000, 'success', 'Hủy bài hướng dẫn', 'Bạn đã hủy bỏ bài hướng dẫn dành cho Newbie.')
    else
        Notify(6000, 'error', 'Không thể thực hiện thao tác', 'Bạn đã hoàn thành bài hướng dẫn hoặc đã hủy bỏ nó rồi.')
    end
end)

-- RegisterCommand('ttr', function(source, args)
--     LocalPlayer.state:set('Tutorial', tonumber(args[1]), true)
--     lib.callback.await('vTutorial:callback:SetPlayerTutorial', source, tonumber(args[1]))
--     StartTutorial(false)
-- end)

-- RegisterCommand('rstutorial', function(source)
--     ResetTutorial()
-- end)