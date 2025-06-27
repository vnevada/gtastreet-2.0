-- Global variable để lưu trữ roadmap data (ví dụ)
-- Trong thực tế, dữ liệu này có thể được tải từ database hoặc logic game
local roadmapData = {
    {
        categoryName = "Khởi đầu",
        tasks = {
            { id = "kd1", text = "Thuê phương tiện bất kỳ", completed = false },
            { id = "kd2", text = "Mua 1 chiếc điện thoại tại 24/7", completed = false },
            { id = "kd3", text = "Đăng ký ID Card tại Los Santos Hall", completed = false },
            { id = "kd4", text = "Thi bằng lái", completed = false },
            { id = "kd5", text = "Hướng dẫn mua phương tiện cá nhân", completed = false },
        },
        isExpanded = true
    },
    {
        categoryName = "Công việc",
        tasks = {
            { id = "cv1", text = "Đến vị trí công việc Pizza Delivery", completed = false },
            { id = "cv2", text = "Đến vị trí công việc Go Postal", completed = false },
            { id = "cv3", text = "Đến vị trí công việc Garbage Collector", completed = false },
            { id = "cv4", text = "Đến vị trí công việc Trucker Delivery", completed = false }
        },
        isExpanded = true
    },
    {
        categoryName = "Nâng cao",
        tasks = {
            { id = "nc1", text = "Tìm hiểu về Black Market & Territory (Turf)", completed = false },
            { id = "nc2", text = "Tìm hiểu về cách đóng phạt & trình báo với Police", completed = false },
            { id = "nc3", text = "Mua bảo hiểm và chữa trị tại bệnh viện", completed = false },
            { id = "nc4", text = "Tập luyện & sức khỏe", completed = false },
            { id = "nc5", text = "Đầu tư sinh lời", completed = false },
        },
        isExpanded = true
    }
    -- Thêm các category khác tại đây
}

-- Hàm gửi dữ liệu roadmap xuống NUI
local function sendRoadmapDataToNUI()
    -- Gửi dữ liệu xuống JavaScript (ui.html/script.js)
    SendNUIMessage({
        type = "setRoadmapData",
        data = roadmapData -- Gửi toàn bộ roadmapData
    })
end

-- Lắng nghe sự kiện từ JavaScript (khi UI gửi tín hiệu task đã được cập nhật)
RegisterNUICallback('taskUpdated', function(data, cb)
    local taskId = data.taskId
    local completed = data.completed
    local taskName = data.taskName

    print(string.format("Task ID '%s' updated to completed: %s", taskId, tostring(completed)))
    print(string.format("Task Name: %s", taskName))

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
    print("UI is ready, sending initial roadmap data.")
    sendRoadmapDataToNUI() -- Gửi dữ liệu ngay khi UI sẵn sàng
    cb('ok')
end)

-- -- Lệnh để mở/đóng UI (ví dụ)
-- RegisterCommand('openroadmap', function(source, args)
--     local isVisible = not IsNuiFocused() -- Kiểm tra trạng thái NUI hiện tại
--     -- SetNuiFocus(isVisible, isVisible) -- Mở/đóng NUI focus
--     SendNUIMessage({
--         type = 'uiVisible',
--         visible = isVisible
--     })

--     if isVisible then
--         sendRoadmapDataToNUI() -- Gửi dữ liệu khi UI mở
--     end
-- end, false)

RegisterNetEvent('vTutorial:client:ShowTutorial', function()
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'uiVisible',
        visible = true
    })
end)

function CheckPlayerTask(taskid) -- CheckPlayerTask('nc5')
    local results = lib.callback.await('vTutorial:callback:CheckPlayerTask', source, taskid)
    return results -- trả về true là hoàn thành task, trả về false là chưa hoặc taskid ko đúng.
end

function SetPlayerTask(taskid, boolen) -- CheckPlayerTask('nc5')
    local results = lib.callback.await('vTutorial:callback:SetPlayerTask', source, taskid, boolen)
    return results -- trả về true là set thành công, trả về false là có lỗi xảy ra (không đúng taskid)
end