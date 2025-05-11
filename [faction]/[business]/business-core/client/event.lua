local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

RegisterNetEvent('BusinessCore:client:SetPlayerStateBag', function(data)
    SetPlayerStateBag(data)
end)

RegisterNetEvent('BusinessCore:client:SendBusinessMessage', function(type, message)
    local PlayerData = GetPlayerData()
    local r, g, b = Until.Function.MapToRGBColour(PlayerData.colour)
    if type == 'br' then
        vlib:SendClientMessage(playerId, 255, 227, 157, message)
    elseif type == 'bo' then
        vlib:SendClientMessage(playerId, r, b, g, message)
    end
end)

local InviteData = {
    Inviter  = nil,
    Business = nil,
}

RegisterNetEvent('BusinessCore:client:InvtePlayer', function(inviteBy, bData)
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~b~[Business Invite]~s~ Bạn nhận được lời mời tham gia ~b~%s~s~ (%s) từ ~b~%s~s~.'):format(bData.name, bData.tag, inviteBy))
    vlib:SendClientMessage(playerId, 255, 255, 255, '~s~[HINT] ~g~/baccept~s~ để chấp nhận hoặc ~r~/bdenied~s~ để từ chối.')

    InviteData.Inviter = inviteBy
    InviteData.Business = bData
end)

RegisterNetEvent('BusinessCore:client:PlayerAcceptInvite', function(inviteBy, bData)
    if not InviteData.Inviter or not InviteData.Business then
        return Notify(6000, 'error', 'Không thể thực hiện lệnh này', 'Bạn không có lời mời tham gia từ doanh nghiệp nào cả.')
    end

    local res = lib.callback.await('BusinessCore:callback:InviteReback', source, 'accept', InviteData.Inviter, InviteData.Business)

    if res then Notify(6000, res.type, res.title, res.content)
    else Notify(6000, 'error', 'Có lỗi xảy ra...')
    end

    InviteData.Business.rank = 0
    InviteData.Business.division = 0

    LocalPlayer.state:set('Business', InviteData.Business, true)

    InviteData.Inviter  = nil
    InviteData.Business = nil
end)

RegisterNetEvent('BusinessCore:client:PlayerDeniedInvite', function(inviteBy, bData)
    if not InviteData.Inviter or not InviteData.Business then
        return Notify(6000, 'error', 'Không thể thực hiện lệnh này', 'Bạn không có lời mời tham gia từ doanh nghiệp nào cả.')
    end
    local res = lib.callback.await('BusinessCore:callback:InviteReback', source, 'denied', InviteData.Inviter)
    InviteData.Inviter  = nil
    InviteData.Business = nil

    if res then Notify(6000, res.type, res.title, res.content)
    else Notify(6000, 'error', 'Có lỗi xảy ra...')
    end
end)


