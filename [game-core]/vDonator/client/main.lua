RegisterCommand('getdonator', function(source)

    if not LocalPlayer.state.Donator then return Notify(6000, 'error', 'Bạn không phải là Donator') end

    local res = lib.callback.await('vDonator:callback:GetDonatorRewards', source, LocalPlayer.state.Donator)

    if res.type == 'taked' then
        Notify(6000, 'error', ('Bạn đã nhận quyền lợi %s Donator rồi!'):format(res.donator), ('Nhân vật: %s\n\nThời gian: %s'):format(res.character, res.time))
    elseif res.type == 'success' then
        Notify(15000, 'success', ('Nhận quyền lợi %s Donator.'):format(LocalPlayer.state.Donator), ('Bạn đã nhận được %s thẻ đổi tên.'):format(res.namechange))
    end
end)