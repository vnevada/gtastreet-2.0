--[[────────────────────────────────────────────────────────────────────
 🟡 AutoTaxi Configuration
 🔗 Discord Support: https://discord.gg/gbJ5SyBJBv
────────────────────────────────────────────────────────────────────]]

Config = {}

-- ========== CORE SETTINGS ==========
Config.Debug = false              -- Hiển thị log debug
Config.Framework = 'auto'         -- 'esx', 'qb', 'qbx', 'auto'
Config.Language = 'en'            -- Ngôn ngữ: 'en', 'vi'

-- ========== UI SYSTEM ==========
Config.UISystem = {
    Notify = 'ox',                -- 'ox', 'qb', 'esx', 'custom'
    TextUI = 'ox',                -- 'ox' hoặc hệ thống tuỳ chỉnh
    AlertDialog = 'ox',           -- 'ox', 'qb', 'esx'
}

-- ========== TAXI SYSTEM ==========
Config.Taxi = {
    MaxActiveTaxis = 5,           -- Số taxi tối đa có thể spawn cùng lúc
    Models = { 'taxi' },          -- Danh sách model xe taxi
    DriverModels = {              -- Danh sách NPC tài xế
        'a_m_y_stlat_01',
        'a_m_m_socenlat_01',
        'a_m_m_eastsa_01',
        'a_m_m_indian_01'
    },
    PlateFormat = 'TAXI####',     -- Định dạng biển số (# = số, @ = chữ)
    SpawnRadius = 100.0,          -- Bán kính tìm điểm spawn taxi
    MaxSpawnAttempts = 10,        -- Số lần thử spawn hợp lệ
    DrivingStyle = 786475,        -- Style lái: 786475 = bình thường (có tuân luật)
    MaxSpeed = 27.78,             -- Tốc độ tối đa (m/s) ~ 100 km/h
    StuckCheckInterval = 5000,    -- Kiểm tra kẹt mỗi 5 giây
    StuckThreshold = 3.0,         -- Ngưỡng khoảng cách để xác định kẹt
    ArrivalDistance = 10.0,       -- Khoảng cách để tính là “đến nơi”
    DespawnTimeout = 60000        -- ⏱️ Thời gian (ms) taxi chờ người chơi lên xe trước khi rời đi (mặc định 60 giây)
}

-- ========== FARE SETTINGS ==========
Config.Fare = {
    BaseFare = 50,                -- Giá cơ bản khi gọi taxi
    PerKmRate = 80,               -- Giá/km
    Currency = 'bank',            -- Hình thức thanh toán: 'cash' hoặc 'bank'
    PaymentOnArrival = true,      -- true = trả sau khi đến, false = trả khi vào xe
    ShowFareEstimate = true,      -- Hiển thị ước tính chi phí trước khi xác nhận
    MaxFare = 10000               -- Giới hạn tối đa một chuyến (chống exploit)
}

-- ========== COOLDOWNS ==========
Config.Cooldown = {
    CancelCooldown = 60,          -- Thời gian chờ sau khi hủy chuyến
    LeaveCooldown = 60,           -- Thời gian chờ sau khi rời giữa chừng
    CommandCooldown = 5           -- Cooldown giữa các lần dùng lệnh /autotaxi
}

-- ========== BLIPS ==========
Config.Blips = {
    ShowTaxiBlip = true,          -- Hiện blip taxi
    ShowRouteBlip = true,         -- Hiện route đến điểm đến
    TaxiBlip = {
        Sprite = 198,
        Color = 5,
        Scale = 0.8,
        Label = 'Auto Taxi'
    },
    DestinationBlip = {
        Sprite = 1,
        Color = 5,
        Scale = 0.8,
        Label = 'Taxi Destination'
    }
}

-- ========== BLACKLIST AREAS ==========
Config.BlacklistedAreas = {
    { coords = vector3(105.34, -1940.68, 20.80), radius = 100.0 },
    -- Thêm khu vực cấm gọi taxi tại đây
    -- { coords = vector3(-75.0, -818.0, 326.0), radius = 80.0 },
}

-- ========== OPTIONAL ADMIN OVERRIDES ==========
Config.AdminBypass = true         -- Cho phép admin (ACE: group.admin) bỏ qua giới hạn / cooldown
Config.AdminCheckGroup = 'admin'  -- Nhóm quyền admin trong server
