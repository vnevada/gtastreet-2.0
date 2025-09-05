-- =========================================
-- client.lua (full) - tom_exchange_machine
-- =========================================
local DEBUG = true

-- ============== CONFIG ==============
local Config = {
    Machines = {
        {
            -- Gợi ý model giống máy đổi tiền/chip
            model  = 'ch_prop_casino_slot_06a',                 -- đổi nếu muốn: 'prop_atm_01', 'vw_prop_casino_slot_06a', ...
            coords = vector4(489.94, -1530.31, 29.27, 316.2),      -- === THAY TOẠ ĐỘ CỦA BẠN ===
            heading = 45.0,
            anchorOffset = vector3(0.0, -0.25, 1.0),       -- điểm đứng trước máy
            label = 'Đổi Cash ⇄ Chip',
            prompt = '[G] Mở máy đổi chip',               -- dùng G để tránh đụng E của menu khác
            radius = 1.75,
            maxVisibleDist = 3.0,
            requireLos = false
        }
    }
}

-- ============== STATE ==============
local spawnedMachines = {}   -- [entity] = true
local anchors = {}           -- [anchorId] = true (để fallback nếu bản tom_interaction bắn event)
local machineList = {}       -- { {ent=entity, cfg=cfg}, ... } dùng cho check khoảng cách khi nhấn G
local isOpen = false

local function dbg(...)
    if not DEBUG then return end
    local msg = "[exchange] " .. table.concat({...}, " ")
    print(msg)
end

-- ============== HELPERS ==============
local function loadModel(model)
    local hash = (type(model) == 'number') and model or joaat(model)
    RequestModel(hash)
    local t = 0
    while not HasModelLoaded(hash) and t < 100 do
        Wait(50); t = t + 1
    end
    if not HasModelLoaded(hash) then
        dbg("Không load được model:", tostring(model))
        return nil
    end
    return hash
end

-- ============== NUI OPEN/CLOSE ==============
local function OpenExchange()
    if isOpen then return end
    isOpen = true
    dbg("OpenExchange()")
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'show' }) -- JS: bật .card display:block
end

local function CloseExchange()
    if not isOpen then return end
    isOpen = false
    dbg("CloseExchange()")
    SendNUIMessage({ action = 'hide' }) -- JS: tắt .card display:none
    SetNuiFocus(false, false)
end

RegisterNUICallback('close', function(_, cb)
    dbg("NUICallback close")
    CloseExchange()
    if cb then cb('ok') end
end)

-- Cho phép nhấn ESC để đóng
CreateThread(function()
    while true do
        if isOpen and IsControlJustPressed(0, 200) then -- ESC
            CloseExchange()
        end
        Wait(0)
    end
end)

-- ============== SPAWN MACHINE + ANCHOR ==============
local function spawnMachine(cfg)
    local hash = loadModel(cfg.model)
    if not hash then return nil end

    SetEntityCoords(PlayerPedId(), cfg.coords.x, cfg.coords.y, cfg.coords.z)
    FreezeEntityPosition(PlayerPedId(), true)
    local x, y, z, h = cfg.coords.x, cfg.coords.y, cfg.coords.z, cfg.coords.w
    local obj = CreateObject(hash, x, y, z - 1.0, false, false, false)
    if h then SetEntityHeading(obj, h) end
    if not obj or obj == 0 then
        dbg("CreateObject fail")
        SetModelAsNoLongerNeeded(hash)
        return nil
    end

    SetEntityHeading(obj, 136.2)
    SetEntityInvincible(obj, true)
    SetEntityCanBeDamaged(obj, false)
    FreezeEntityPosition(obj, true)
    PlaceObjectOnGroundProperly(obj)
    SetModelAsNoLongerNeeded(hash)

    spawnedMachines[obj] = true
    machineList[#machineList+1] = { ent = obj, cfg = cfg }  -- lưu để check phím G
    dbg("Spawned machine entity:", obj)

    -- Tạo E Anchor (prompt hiển thị, onPress có thể bị resource phím E khác chặn)
    local anchorId
    local ok, result = pcall(function()
        return exports.tom_interaction:AddEAnchor({
            entity = obj,
            offset = cfg.anchorOffset or vector3(0.0, 0.5, 1.0),
            label  = cfg.label or 'Đổi Cash ⇄ Chip',
            radius = cfg.radius or 1.75,
            maxVisibleDist = cfg.maxVisibleDist or 12.0,
            requireLos = (cfg.requireLos ~= false),
            prompt = cfg.prompt or '[G] Mở máy đổi chip',
            hideKey = true,
            key = "G",
            callback = function()
                -- Có thể KHÔNG chạy nếu phím E bị resource khác bắt trước.
                dbg("onPress fired -> OpenExchange()")
                OpenExchange()
            end
        })
    end)

    if ok then
        anchorId = result
        dbg("AddEAnchor ok, id:", tostring(anchorId))
    else
        dbg("AddEAnchor error (có thể bản tom_interaction không có onPress). Sẽ fallback event.")
    end

    if anchorId ~= nil then
        anchors[anchorId] = true
    end

    return obj
end

-- Fallback: một số bản tom_interaction bắn event khi nhấn E
AddEventHandler('tom_interaction:ePressed', function(anchorId)
    if anchors[anchorId] then
        dbg("ePressed for anchorId", tostring(anchorId), "-> OpenExchange()")
        OpenExchange()
    end
end)

-- ============== NHẤN PHÍM G ĐỂ MỞ UI (tránh đụng E của resource khác) ==============
CreateThread(function()
    local KEY_G = 47 -- INPUT_DETONATE
    while true do
        if IsControlJustPressed(0, KEY_G) then
            local p = PlayerPedId()
            local pcoords = GetEntityCoords(p)
            for _, m in ipairs(machineList) do
                if DoesEntityExist(m.ent) then
                    local d = #(pcoords - GetEntityCoords(m.ent))
                    local r = (m.cfg.radius or 1.75) + 0.25
                    if d <= r then
                        dbg("G pressed near machine -> OpenExchange()")
                        OpenExchange()
                        break
                    end
                end
            end
        end
        Wait(0)
    end
end)

-- ============== BLIP: Hi-Man Bar LS ==============
CreateThread(function()
    local blip = AddBlipForCoord(489.94, -1530.31, 29.27) -- toạ độ quán bar, thay bằng toạ độ bạn muốn
    SetBlipSprite(blip, 93)          -- Icon quán bar
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, 0.7)          -- Kích thước
    SetBlipColour(blip, 48)          -- Màu tím hồng
    SetBlipAsShortRange(blip, true)  -- Chỉ hiện khi ở gần
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Hi-Man Bar LS")
    EndTextCommandSetBlipName(blip)
end)


-- ============== LIFE CYCLE ==============
CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(500) end
    for _, m in ipairs(Config.Machines) do
        spawnMachine(m)
        
        Wait(50)
    end
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    SetNuiFocus(false, false)
    for ent in pairs(spawnedMachines) do
        if DoesEntityExist(ent) then DeleteEntity(ent) end
    end
end)

-- THAY TOÀN BỘ callback này
RegisterNUICallback('exchange', function(data, cb)
    -- Không dùng lib.callback.await để tránh lỗi lib nil
    TriggerServerEvent('tom_exchange:serverExchangeEvent', data)
    cb({ ok = true, message = 'Đã gửi yêu cầu quy đổi...' })
end)

-- Giữ nguyên (hoặc thêm) event nhận kết quả từ server để hiện notify vào NUI
RegisterNetEvent('tom_exchange:result', function(res)
    SendNUIMessage({ action = 'notify', payload = res })
end)


