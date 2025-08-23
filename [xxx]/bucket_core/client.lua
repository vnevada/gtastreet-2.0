local v = exports.core_function
local rcinfoOn = false

RegisterCommand('rcinfo', function()
    local playerId = GetPlayerServerId(PlayerId())

    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    if not LocalPlayer.state.AdminOnDuty then
        return v:SendErrorMessage(playerId, 'Bạn cần bật Duty trước.')
    end

    rcinfoOn = not rcinfoOn
    v:SendClientMessage(playerId, rcinfoOn and 0 or 200, rcinfoOn and 200 or 0, 0, ('RCINFO: %s'):format(rcinfoOn and 'ON' or 'OFF'))
end)

CreateThread(function()
    while true do
        if rcinfoOn then
            Wait(0)
            local ent = RCInfo.raycastEntity(25.0)
            if ent then
                local entId = ent
                local netId = NetworkGetNetworkIdFromEntity(ent)
                local label = ("(rcinfo): Entity ID  ~g~%s~s~    Network ID  ~g~%s")
                    :format(entId, (netId ~= 0 and netId or 'N/A'))
                RCInfo.drawGreenBar(label, { y = 0.08 }) 
            else
                RCInfo.drawGreenBar("(rcinfo): Không thấy entity", { y = 0.08 })
            end
        else
            Wait(250)
        end
    end
end)

RegisterCommand('getPlayerRoutingBucket', function(_, args)
    local playerId = GetPlayerServerId(PlayerId())
    local targetId = tonumber(args[1]) or playerId
    if v:GetPlayerAdmin() < 5 then 
        return v:noAccess(5) 
    end

    if not v:GetPlayerOnline(targetId) then
        return v:SendClientMessage(playerId, 255, 255, 255, '~r~Người chơi không tồn tại.')
    end

    if not LocalPlayer.state.AdminOnDuty then
        return v:SendErrorMessage(playerId, 'Bạn cần bật Duty trước.')
    end

    TriggerServerEvent('bucket_core:getPlayerRoutingBucket', targetId)
end)

RegisterCommand('getEntityRoutingBucket', function(_, args)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    if not LocalPlayer.state.AdminOnDuty then
        return v:SendErrorMessage(playerId, 'Bạn cần bật Duty trước.')
    end

    local netId = tonumber(args[1])
    if not netId then
        local ent = RCInfo.raycastEntity(25.0)
        if not ent then
            return v:SendClientMessage(playerId, 255, 255, 255, '~r~Không tìm thấy entity trước mặt.')
        end
        netId = NetworkGetNetworkIdFromEntity(ent)
        if netId == 0 then
            return v:SendClientMessage(playerId, 255, 255, 255, '~r~Entity không được networked, không thể xem bucket.')
        end
    end

    TriggerServerEvent('bucket_core:getEntityRoutingBucketByNetId', netId)
end)

RegisterNetEvent('bucket_core:replyRoutingBucket', function(targetId, bucket)
    local playerId = GetPlayerServerId(PlayerId())
    v:SendClientMessage(playerId, 91, 146, 163, ('Player %s routing bucket is %s.'):format(targetId, bucket))
end)

RegisterNetEvent('bucket_core:notifyError', function(msg)
    local playerId = GetPlayerServerId(PlayerId())
    v:SendErrorMessage(playerId, msg or 'Có lỗi xảy ra.')
end)
