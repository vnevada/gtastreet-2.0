-- File: client/client.lua

-- Ẩn giao diện khi resource khởi động
Citizen.CreateThread(function()
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'hideUI'
    })
end)

function OpenGroupPanel()
    -- Gửi tin nhắn để hiện panel chính
    SendNUIMessage({
        type = 'showUI'
    })
    -- Hiển thị panel tạo nhóm
    SendNUIMessage({
        type = 'showCreatePanel'
    })
    SetNuiFocus(true, true)
end

RegisterNUICallback('closeGroupPanel', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'hideUI'
    })
    cb('ok')
end)

RegisterNUICallback('createGroup', function(data, cb)
    local StateBag = {
        Created = LocalPlayer.state.playerName,
        Vehicle = 'none',
        Members = {
            {Name = LocalPlayer.state.playerName, ID = GetPlayerServerId(PlayerId()), Role = 'Leader'}
        }
    }
    TriggerNetEvent('GoPostal:server:SetPlayerStateBag', GetPlayerServerId(PlayerId()), 'Party', StateBag)
    SendNUIMessage({
        type = 'showManagePanel',
        members = StateBag.Members,
        progress = 0
    })
    cb('ok')
end)

RegisterNUICallback('inviteToGroup', function(data, cb)
    local playerId = data.playerId
    print("Yêu cầu mời người chơi có ID: " .. playerId)
    cb('ok')
end)

RegisterNUICallback('kickMember', function(data, cb)
    local memberId = data.memberId
    print("Yêu cầu xóa thành viên có ID: " .. memberId)
    cb('ok')
end)

RegisterCommand('managegroup', function(source, args, rawCommand)
    OpenGroupPanel()
end, false)

-- Lệnh để cập nhật thanh tiến trình (Chỉ để test)
RegisterCommand('updateprogress', function(source, args, rawCommand)
    local newProgress = tonumber(args[1])
    if newProgress then
        SendNUIMessage({
            type = 'updateProgress',
            progress = newProgress
        })
        print("Đã cập nhật progress bar lên: " .. newProgress)
    else
        print("Vui lòng nhập giá trị progress. Ví dụ: /updateprogress 50")
    end
end, false)