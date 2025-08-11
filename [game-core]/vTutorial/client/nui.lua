-- Global variable để lưu trữ roadmap data (ví dụ)
-- Trong thực tế, dữ liệu này có thể được tải từ database hoặc logic game
local roadmapData = {
    {
        categoryName = "Khởi đầu",
        tasks = {
            { id = "kd1", text = "Thuê 1 phương tiện bất kỳ", completed = false },
            { id = "kd2", text = "Mua 1 vật phẩm bất kỳ tại Mart", completed = false },
            { id = "kd3", text = "Đăng ký ID Card tại Mission Row Police Station", completed = false },
            { id = "kd4", text = "Tiến hành thi bằng lái", completed = false },
            { id = "kd5", text = "Hãy mua 1 phương tiện bất kỳ", completed = false },
            { id = "kd6", text = "Tiến hành thao tác đậu phương tiện", completed = false },
            { id = "kd7", text = "Đăng ký bảo hiệm tại bệnh viện", completed = false },
            { id = "kd8", text = "Đến Gym và tập một bài bất kỳ", completed = false },
            { id = "kd9", text = "Tiến hành đầu tư thử một lần", completed = false },
            { id = "kd10", text = "Tiến hành thuê 1 căn chung cư bất kỳ", completed = false },
            { id = "kd11", text = "Hãy đi gặp Smoke và nói chuyện", completed = false },
        },
        isExpanded = true
    }
}

-- UPDATE users SET tutorial ...
-- [{
--   "categoryName": "Khởi đầu",
--   "tasks": [
--     { "id": "kd1", "text": "Thuê 1 phương tiện bất kỳ", "completed": false },
--     { "id": "kd2", "text": "Mua 1 vật phẩm bất kỳ tại Mart", "completed": false },
--     { "id": "kd3", "text": "Đăng ký ID Card tại Mission Row Police Station", "completed": false },
--     { "id": "kd4", "text": "Tiến hành thi bằng lái", "completed": false },
--     { "id": "kd5", "text": "Hãy mua 1 phương tiện bất kỳ", "completed": false },
--     { "id": "kd6", "text": "Tiến hành thao tác đậu phương tiện", "completed": false },
--     { "id": "kd7", "text": "Đăng ký bảo hiệm tại bệnh viện", "completed": false },
--     { "id": "kd8", "text": "Đến Gym và tập một bài bất kỳ", "completed": false },
--     { "id": "kd9", "text": "Tiến hành đầu tư thử một lần", "completed": false },
--     { "id": "kd10", "text": "Tiến hành thuê 1 căn chung cư bất kỳ", "completed": false },
--     { "id": "kd11", "text": "Hãy đi gặp Smoke và nói chuyện", "completed": false }
--   ],
--   "isExpanded": true
-- }]


-- Hàm gửi dữ liệu roadmap xuống NUI
function sendRoadmapDataToNUI()
    local results = lib.callback.await('vTutorial:callback:GetPlayerTask', source)
    SendNUIMessage({
        type = "setRoadmapData",
        data = results -- Gửi toàn bộ roadmapData
    })
end

RegisterNetEvent('vTutorial:client:UpdateRoadMap', function()
    sendRoadmapDataToNUI()
    return
end)

-- Lắng nghe sự kiện từ JavaScript (khi UI gửi tín hiệu task đã được cập nhật)
RegisterNUICallback('taskUpdated', function(data, cb)
    local taskId = data.taskId
    local completed = data.completed
    local taskName = data.taskName
    -- Cập nhật roadmapData trong Lua
    for i, category in ipairs(roadmapData) do
        for j, task in ipairs(category.tasks) do
            if task.id == taskId then
                task.completed = completed
                -- Có thể thêm logic khác ở đây, ví dụ:
                -- - Lưu trạng thái vào database
                -- - Gửi sự kiện đến server (TriggerServerEvent)
                -- - Cập nhật trạng thái nhiệm vụ trong game
                break
            end
        end
    end

    -- Nếu bạn muốn gửi lại dữ liệu đã cập nhật xuống UI ngay lập tức
    -- sendRoadmapDataToNUI()

    cb('ok') -- Phản hồi lại JavaScript (callback)
end)

-- Lắng nghe sự kiện từ JavaScript (khi UI đã sẵn sàng)
RegisterNUICallback('uiReady', function(data, cb)
    sendRoadmapDataToNUI() -- Gửi dữ liệu ngay khi UI sẵn sàng
    cb('ok')
end)

local isVisible = false
-- Lệnh để mở/đóng UI (ví dụ)
RegisterCommand('tutorial', function(source, args)
    -- local isVisible = not IsNuiFocused() -- Kiểm tra trạng thái NUI hiện tại
    -- SetNuiFocus(isVisible, isVisible) -- Mở/đóng NUI focus

    ShowPlayerTask()
end, false)

function ShowPlayerTask()
    isVisible = not isVisible
    SendNUIMessage({
        type = 'uiVisible',
        visible = isVisible
    })

    if isVisible then
        sendRoadmapDataToNUI() -- Gửi dữ liệu khi UI mở
    end

    -- ControlNUI()
end

RegisterNUICallback("altPressed", function(data, cb)
    Wait(500)
    SetNuiFocus(false, false)
    Wait(500)
    -- ControlNUI()
    cb({})
end)

-- function ControlNUI()
--     while not IsNuiFocused() do
--         Wait(10)
--         if IsControlPressed(0, 19) then -- 19 = LEFT ALT
--             print('a')
--             SetNuiFocus(true, true)
--         end
--     end
-- end

function CheckPlayerTask(taskid) -- CheckPlayerTask('nc5')
    local results = lib.callback.await('vTutorial:callback:CheckPlayerTask', source, taskid)
    return results -- trả về true là hoàn thành task, trả về false là chưa hoặc taskid ko đúng.
end

function SetPlayerTask(taskid, boolen) -- CheckPlayerTask('nc5')
    local results = lib.callback.await('vTutorial:callback:SetPlayerTask', source, taskid, boolen)
    sendRoadmapDataToNUI()
    return results -- trả về true là set thành công, trả về false là có lỗi xảy ra (không đúng taskid)
end


-- if not CheckPlayerTask('kd1') then -- Check thử task này player đã hoàn thành chưa, nếu chưa thì sẽ set completed
--     SetPlayerTask('kd1', true)
--     print('Bạn đã thuê xe thành công và đã hoàn thành nhiệm vụ.')
-- end

