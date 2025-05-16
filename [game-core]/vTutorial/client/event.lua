local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('vTutorial:client:StartTutorial', function()
    local alert = lib.alertDialog({
        header = 'Bạn có muốn tiếp tục Newbie Tutorial?',
        content = 'Bài hướng dẫn này sẽ giúp bạn làm hệ thống và địa điểm trong máy chủ GTA:Street nhanh hơn và mang lại nhiều kiến thức cho bạn.',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tiếp tục',
            cancel  = 'Hủy bỏ'
        }
    })
    if alert == 'confirm' then
        StartTutorial(false)
    else
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial Hint]~s~ Nếu bạn muốn hủy hoàn toàn thông báo này cho lần sau hãy ~y~/huyhuongdan~s~.')
    end
end)