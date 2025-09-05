-- File: my_alert/client/client.lua

local dialogCallbacks = {}

-- local results = exports.vDialog:OpenDialog({
--     title = '',
--     content = '',
--     labels = {
--         confirm = '',
--         cancel  = '',
--     }
-- })

function OpenDialog(data)
    local dialogId = tostring(math.random(100000, 999999))
    dialogCallbacks[dialogId] = {}


    local label = {confirm = 'Xác nhận', cancel = 'Hủy bỏ'}
    if data.labels and data.labels.confirm then
        label.confirm = data.labels.confirm
    end
    if data.labels and data.labels.cancel then
        label.cancel = data.labels.cancel
    end

    SendNUIMessage({
        type = 'showDialog',
        title = data.title or 'Chưa thiết lập tiêu đề',
        message = data.content or 'Chưa thiết lập nội dung',
        labelConfirm = label.confirm,
        labelCancel = label.cancel,
        dialogId = dialogId
    })
    
    SetNuiFocus(true, true)
    local results = false
    while dialogCallbacks[dialogId] do
        results = dialogCallbacks[dialogId].results
        Wait(150)
    end
    return results
end

-- Lắng nghe phản hồi từ HTML/JS
RegisterNUICallback('dialogCallback', function(data, cb)
    local result = data.result
    SetNuiFocus(false, false)
    dialogCallbacks[data.dialogId] = {results = result}
    Wait(300)
    dialogCallbacks[data.dialogId] = nil
    cb('ok')
end)

-- Khi người chơi nhấn phím E, bạn gọi hàm OpenDialog
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if IsControlJustReleased(0, 38) then
            print(OpenDialog({}))
        end
    end
end)