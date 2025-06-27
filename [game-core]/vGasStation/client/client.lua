-- ===============================================
-- FiveM Client-Side Script (client.lua)
-- Dùng để gửi dữ liệu Gas Station và Fuel Dispenser
-- tới giao diện web (NUI)
-- ===============================================

-- Tên của resource của bạn (quan trọng để NUI giao tiếp đúng)
local GetCurrentResourceName = GetCurrentResourceName

-- ==============================================
-- 1. Hàm giả định để lấy dữ liệu trạm xăng
--    Bạn cần thay thế logic này bằng cách bạn lấy dữ liệu thực tế
--    từ hệ thống game của mình (ví dụ: database, các object trong game)
-- ==============================================
function GetGasStationsDataFromGame()
    -- Đây là dữ liệu mẫu.
    -- Trong ứng dụng thực tế, bạn sẽ truy vấn database hoặc lấy từ các entity/object trong game.
    return {
        { id = "idlewood1", name = "Idlewood Station", address = "123 Grove St", status = "Active", manager = "Jonhien" },
        { id = "ganton2", name = "Ganton Gas", address = "456 Forum Dr", status = "Inactive", manager = "Michael V." },
        { id = "lsia3", name = "LSIA Fuel", address = "Airport Rd", status = "Maintenance", manager = "Trevor P." }
    }
end

-- ==============================================
-- 2. Hàm giả định để lấy dữ liệu trụ bơm
--    Bạn cần thay thế logic này bằng cách bạn lấy dữ liệu thực tế
--    từ hệ thống game của mình.
-- ==============================================
function GetFuelDispensersDataFromGame()
    -- Dữ liệu mẫu
    return {
        { id = "disp1_idlewood", stationId = "idlewood1", name = "Pump 1", fuelType = "Gasoline 95", status = "Operational" },
        { id = "disp2_idlewood", stationId = "idlewood1", name = "Pump 2", fuelType = "Gasoline E5", status = "Operational" },
        { id = "disp3_idlewood", stationId = "idlewood1", name = "Pump 3", fuelType = "Diesel", status = "Maintenance" },
        { id = "disp1_ganton", stationId = "ganton2", name = "Pump A", fuelType = "Gasoline 95", status = "Out of Order" },
        { id = "disp2_ganton", stationId = "ganton2", name = "Pump B", fuelType = "Diesel", status = "Operational" },
        { id = "disp1_lsia", stationId = "lsia3", name = "Jet Fuel Pump", fuelType = "Premium Diesel", status = "Operational" }
    }
end

-- ==============================================
-- 3. Hàm gửi dữ liệu ban đầu (tất cả trạm và trụ) tới NUI
--    Bạn có thể gọi hàm này khi giao diện web được mở,
--    hoặc khi client join server.
-- ==============================================
function SendInitialDataToNUI()
    local gasStations = GetGasStationsDataFromGame()
    local fuelDispensers = GetFuelDispensersDataFromGame()

    SendNUIMessage({
        type = "initialData", -- Loại tin nhắn để JS nhận biết
        payload = {
            gasStations = gasStations,
            fuelDispensers = fuelDispensers
        }
    })
    print("[NUI] Sent initial gas station and dispenser data.")
end

-- ==============================================
-- 4. Hàm gửi cập nhật một trạm xăng cụ thể tới NUI
--    Gọi hàm này khi một trạm xăng được thêm, sửa hoặc xóa
-- ==============================================
function SendGasStationUpdateToNUI(stationData)
    SendNUIMessage({
        type = "updateGasStation",
        payload = stationData
    })
    print("[NUI] Sent gas station update: " .. json.encode(stationData))
end

-- ==============================================
-- 5. Hàm gửi cập nhật một trụ bơm cụ thể tới NUI
--    Gọi hàm này khi một trụ bơm được thêm, sửa hoặc xóa
-- ==============================================
function SendFuelDispenserUpdateToNUI(dispenserData)
    SendNUIMessage({
        type = "updateFuelDispenser",
        payload = dispenserData
    })
    print("[NUI] Sent fuel dispenser update: " .. json.encode(dispenserData))
end

-- ==============================================
-- 6. Hàm gửi thông tin giao dịch đổ xăng tới NUI
--    Gọi hàm này khi một người chơi hoàn tất việc đổ xăng
-- ==============================================
function SendFuelTransactionToNUI(dispenserId, playerId, fuelAmount, fuelType)
    SendNUIMessage({
        type = "addFuelTransaction",
        payload = {
            dispenserId = dispenserId,
            playerId = playerId,
            fuelAmount = fuelAmount,
            fuelType = fuelType
        }
    })
    print(string.format("[NUI] Sent fuel transaction: Dispenser=%s, Player=%s, Amount=%.2fL, Type=%s",
                        dispenserId, playerId, fuelAmount, fuelType))
end

-- ==============================================
-- 7. Các lệnh / ví dụ để kích hoạt gửi dữ liệu
--    Bạn có thể sử dụng các lệnh này để kiểm tra trong game.
--    Trong môi trường thực tế, bạn sẽ gọi các hàm Send...ToNUI
--    từ logic game của bạn (ví dụ: khi người chơi tương tác với UI,
--    hoặc khi admin thay đổi dữ liệu trong game).
-- ==============================================

-- Lệnh để gửi tất cả dữ liệu ban đầu (khi bạn mở panel hoặc muốn refresh)
RegisterCommand('sendpaneldata', function(source, args, rawCommand)
    SendInitialDataToNUI()
    SetNuiFocus(true, true)
    print("Attempting to send all panel data.")
end, false)

-- -- Lệnh ví dụ để thêm một trạm xăng mới (thay thế bằng logic game của bạn)
-- RegisterCommand('addteststation', function(source, args, rawCommand)
--     local newStation = {
--         id = "new_station_" .. math.random(1000, 9999),
--         name = "New Test Station " .. math.random(1, 100),
--         address = "Test St " .. math.random(1, 100),
--         status = "Active",
--         manager = "Test Manager " .. math.random(1, 5)
--     }
--     SendGasStationUpdateToNUI(newStation)
-- end, false)

-- -- Lệnh ví dụ để thêm một trụ bơm mới (thay thế bằng logic game của bạn)
-- RegisterCommand('addtestdispenser', function(source, args, rawCommand)
--     local stationToAttachTo = "idlewood1" -- Gắn vào trạm Idlewood Station
--     if #args > 0 then stationToAttachTo = args[1] end -- Cho phép chỉ định ID trạm

--     local newDispenser = {
--         id = "new_dispenser_" .. math.random(1000, 9999),
--         stationId = stationToAttachTo,
--         name = "New Pump " .. math.random(1, 20),
--         fuelType = {"Gasoline 95", "Diesel", "Gasoline E5"}[math.random(1,3)],
--         status = {"Operational", "Out of Order"}[math.random(1,2)]
--     }
--     SendFuelDispenserUpdateToNUI(newDispenser)
-- end, false)

-- -- Lệnh ví dụ để mô phỏng một giao dịch đổ xăng (thay thế bằng logic game của bạn)
-- RegisterCommand('testfueltrans', function(source, args, rawCommand)
--     local dispenserId = args[1] or "disp1_idlewood"
--     local fuelAmount = tonumber(args[2]) or 40.0
--     local fuelType = args[3] or "Gasoline 95"
--     local playerId = GetPlayerServerId(PlayerId()) or "TEST_PLAYER_" .. math.random(100, 999)

--     SendFuelTransactionToNUI(dispenserId, playerId, fuelAmount, fuelType)
-- end, false)


-- ==============================================
-- 8. Lắng nghe các tin nhắn từ NUI (JavaScript)
--    Khi JavaScript gửi tin nhắn, bạn có thể nhận nó ở đây
--    (ví dụ: để yêu cầu dữ liệu từ server hoặc đóng UI)
-- ==============================================
RegisterNuiCallback('requestInitialData', function(data, cb)
    -- NUI yêu cầu dữ liệu ban đầu. Gửi nó đi.
    SendInitialDataToNUI()
    -- Callback rỗng nếu không cần trả về ngay lập tức cho JS
    cb({})
end)

RegisterNuiCallback('hidePanel', function(data, cb)
    -- Khi JS muốn đóng Panel
    SetNuiFocus(false, false)
    cb({})
end)

-- Ví dụ: Mở/Đóng Panel (tùy thuộc vào cách bạn quản lý UI trong FiveM)
RegisterCommand('openpanel', function()
    SetNuiFocus(true, true) -- Mở NUI Focus
    -- Gửi dữ liệu ban đầu khi panel được mở
    SendInitialDataToNUI()
end, false)

RegisterKeyMapping('openpanel', 'Open Gas Station Panel', 'keyboard', 'F5') -- Gán phím F5 để mở panel

-- Đảm bảo NUI Focus được hủy khi thoát UI (ví dụ: nhấn Esc)
RegisterCommand('closepanel', function()
    SetNuiFocus(false, false)
    -- Thông báo cho NUI rằng nó nên ẩn đi (nếu bạn có logic ẩn trong JS)
    SendNUIMessage({ type = "closeGasStationPanel" })
end, false)

RegisterKeyMapping('closepanel', 'Close Gas Station Panel', 'keyboard', 'escape') -- Gán phím Esc để đóng panel

-- Lắng nghe sự kiện NUI Cancel (khi người chơi nhấn ESC hoặc click ra ngoài NUI focus)
RegisterNuiCallback('__cfx_nui:escape', function(data, cb)
    -- Đóng NUI focus
    SetNuiFocus(false, false)
    -- Gửi lại callback để xác nhận
    cb(true)
end)

-- Khi tài nguyên được khởi động, bạn có thể gửi dữ liệu ban đầu
-- hoặc chờ lệnh/sự kiện để gửi nó.
-- citizen.setTick(function()
--    -- Ví dụ: Tự động gửi dữ liệu khi người chơi vào game (có thể quá tải nếu quá thường xuyên)
-- end)