-- CONFIG
local tapeModel = `prop_police_tape_01`

local placing = false
local previewing = false       -- trạng thái preview
local pointA = nil             -- được chọn khi nhấn E lần đầu
local previewPointB = nil      -- snapshot điểm kết thúc khi preview được kích hoạt
local markerPos = nil          -- vị trí con trỏ (chưa preview)
local placedLines = {}
local previewTapeLine = {}     -- lưu lại các netId preview

local holdStart = nil
local holdThreshold = 600 -- ms

-- Offset để điều chỉnh điểm khi preview
local startOffset = 0.2
-- Offset để mở rộng tia laser (hai đầu)
local extendedOffset = 0.2

-- Load model khi khởi động (chỉ chạy một lần)
Citizen.CreateThread(function()
    RequestModel(tapeModel)
    while not HasModelLoaded(tapeModel) do 
        Citizen.Wait(0) 
    end
end)

-- Nhận dây từ server
RegisterNetEvent("policeline:addLine")
AddEventHandler("policeline:addLine", function(owner, id, from, to)
    SpawnTapeLine(from, to, function(objectNets)
        table.insert(placedLines, {owner = owner, id = id, from = from, to = to, objectNets = objectNets})
    end)
end)

RegisterNetEvent("policeline:clearLines")
AddEventHandler("policeline:clearLines", function(owner)
    for i = #placedLines, 1, -1 do
        if placedLines[i].owner == owner then
            for _, netId in ipairs(placedLines[i].objectNets) do
                DeleteEntity(NetworkGetEntityFromNetworkId(netId))
            end
            table.remove(placedLines, i)
        end
    end
end)

RegisterNetEvent("policeline:removeLine")
AddEventHandler("policeline:removeLine", function(owner, lineId)
    for i = #placedLines, 1, -1 do
        if placedLines[i].owner == owner and placedLines[i].id == lineId then
            for _, netId in ipairs(placedLines[i].objectNets) do
                DeleteEntity(NetworkGetEntityFromNetworkId(netId))
            end
            table.remove(placedLines, i)
            break
        end
    end
end)

-- Lệnh /policeline
RegisterCommand("policeline", function()
    placing = true
    previewing = false
    pointA = nil
    previewPointB = nil
    previewTapeLine = {}  -- reset preview
    TriggerEvent("chat:addMessage", {
        color = {0, 255, 255},
        args = {
            "Đặt dây cảnh sát:",
            "Nhấn [E] để chọn điểm đầu và điểm kết thúc (Preview sẽ được hiển thị và marker sẽ đóng băng).",
            "Giữ [E] để hủy thao tác."
        }
    })
end)

-- Nhấn giữ E để bắt đầu 
RegisterCommand("+selectPoint", function()
    if not placing then return end
    holdStart = GetGameTimer()
end, false)

-- Thả phím E
RegisterCommand("-selectPoint", function()
    if not placing or not holdStart then return end

    local holdTime = GetGameTimer() - holdStart
    holdStart = nil

    -- Nếu giữ quá lâu, hủy thao tác
    if holdTime >= holdThreshold then
        if previewing then
            -- Hủy preview: xóa các object preview và reset preview
            for _, netId in ipairs(previewTapeLine) do
                DeleteEntity(NetworkGetEntityFromNetworkId(netId))
            end
            previewTapeLine = {}
            previewing = false
            previewPointB = nil
            TriggerEvent("chat:addMessage", {
                color = {255, 100, 100},
                args = {"Preview đã bị hủy."}
            })
        else
            placing = false
            pointA = nil
            TriggerEvent("chat:addMessage", {
                color = {255, 100, 100},
                args = {"Dây đã bị hủy."}
            })
        end
        return
    end

    markerPos = GetForwardMarkerCenter(2.0)
    if not pointA then
        -- Điểm đầu
        pointA = markerPos
        TriggerEvent("chat:addMessage", {
            color = {0, 255, 0},
            args = {"Điểm đầu đã chọn. Nhấn [E] lần nữa để chọn điểm kết thúc và xem preview."}
        })
    else
        if not previewing then
            -- Khi đã có điểm đầu, nhấn E lần thứ hai sẽ snapshot điểm kết thúc cho preview
            previewing = true
            previewPointB = markerPos  -- đóng băng vị trí điểm kết thúc
            previewTapeLine = SpawnTapeLinePreview(pointA, previewPointB)
            TriggerEvent("chat:addMessage", {
                color = {0, 255, 0},
                args = {"Preview hiển thị. Nếu ổn, nhấn [E] để xác nhận đặt dây, hoặc giữ [E] để hủy preview."}
            })
        else
            -- Nếu đang ở chế độ preview, nhấn E xác nhận đặt dây
            TriggerServerEvent("policeline:placeLine", pointA, previewPointB)
            -- Xóa preview line
            for _, netId in ipairs(previewTapeLine) do
                DeleteEntity(NetworkGetEntityFromNetworkId(netId))
            end
            previewTapeLine = {}
            placing = false
            previewing = false
            pointA = nil
            previewPointB = nil
            TriggerEvent("chat:addMessage", {
                color = {0, 255, 0},
                args = {"Dây đã được đặt thành công."}
            })
        end
    end
end, false)

RegisterKeyMapping("+selectPoint", "Đặt dây / giữ E để huỷ", "keyboard", "E")

-- Thread xử lý vẽ marker (vẽ theo trạng thái đặt)
Citizen.CreateThread(function()
    while true do
        if placing then
            -- Nếu chưa vào preview, markerPos được cập nhật từ con trỏ
            if not previewing then
                markerPos = GetForwardMarkerCenter(2.0)
            end

            if pointA then
                if previewing then
                    -- Ở trạng thái preview, sử dụng pointA và previewPointB đã "đóng băng"
                    local dirVec = (previewPointB - pointA)
                    local dist = #dirVec
                    if dist > 0 then
                        local dir = dirVec / dist
                        local adjustedPointA = pointA - (dir * startOffset)
                        local adjustedPointB = previewPointB - (dir * startOffset)
                        
                        DrawMarker(27, adjustedPointA.x, adjustedPointA.y, adjustedPointA.z - 0.1, 0, 0, 0, 0, 0, 0,
                            0.25, 0.25, 0.5, 0, 150, 255, 200, false, true, 2, nil, nil, false)
                        DrawMarker(27, adjustedPointB.x, adjustedPointB.y, adjustedPointB.z - 0.1, 0, 0, 0, 0, 0, 0,
                            0.25, 0.25, 0.5, 0, 150, 255, 200, false, true, 2, nil, nil, false)
                        
                        local extendedFrom = adjustedPointA - (dir * extendedOffset)
                        local extendedTo   = adjustedPointB - (dir * extendedOffset)
                        DrawLine(extendedFrom.x, extendedFrom.y, extendedFrom.z, 
                                 extendedTo.x, extendedTo.y, extendedTo.z, 0, 150, 255, 255)
                    else
                        DrawLine(pointA.x, pointA.y, pointA.z, previewPointB.x, previewPointB.y, previewPointB.z, 0, 150, 255, 255)
                    end
                else
                    -- Chưa vào preview, cập nhật marker theo con trỏ
                    DrawMarker(27, pointA.x, pointA.y, pointA.z - 0.1, 0, 0, 0, 0, 0, 0,
                        0.25, 0.25, 0.5, 255, 0, 0, 200, false, true, 2, nil, nil, false)
                    DrawMarker(27, markerPos.x, markerPos.y, markerPos.z - 0.1, 0, 0, 0, 0, 0, 0,
                        0.25, 0.25, 0.5, 0, 255, 255, 180, false, true, 2, nil, nil, false)
                    DrawLine(pointA.x, pointA.y, pointA.z,
                             markerPos.x, markerPos.y, markerPos.z,
                             0, 255, 0, 255)
                end
            else
                -- Nếu chưa chọn điểm đầu, chỉ hiện marker con trỏ
                DrawMarker(27, markerPos.x, markerPos.y, markerPos.z - 0.1, 0, 0, 0, 0, 0, 0,
                    0.25, 0.25, 0.5, 0, 255, 255, 180, false, true, 2, nil, nil, false)
            end

            Citizen.Wait(1)
        else
            Citizen.Wait(1000)
        end
    end
end)

-- xóa dây theo ID
RegisterCommand("removeline", function(_, args)
    local id = tonumber(args[1])
    if id then
        TriggerServerEvent("policeline:removeLine", id)
        TriggerEvent("chat:addMessage", {
            color = {255, 255, 0},
            args = {"\u{1F6AB} Đã gửi yêu cầu xoá dây ID: " .. id}
        })
    else
        TriggerEvent("chat:addMessage", {
            color = {255, 0, 0},
            args = {"[Lỗi] Cú pháp: /removeline [id]"}
        })
    end
end)

RegisterCommand("lineinfo", function()
    local myId = GetPlayerServerId(PlayerId())
    local found = false
    for _, line in ipairs(placedLines) do
        if line.owner == myId then
            found = true
            TriggerEvent("chat:addMessage", {
                color = {0, 255, 0},
                args = {"Dây ID: " .. line.id .. " | Vị trí trung tâm: (" ..
                    string.format("%.2f", (line.from.x + line.to.x) / 2) .. ", " ..
                    string.format("%.2f", (line.from.y + line.to.y) / 2) .. ")"}
            })
        end
    end
    if not found then
        TriggerEvent("chat:addMessage", {
            color = {255, 100, 0},
            args = {"Bạn chưa đặt dây nào."}
        })
    end
end)

-- UTILITY FUNCTIONS

function GetForwardMarkerCenter(dist)
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local dir = RotationToDirection(GetGameplayCamRot(2))
    return pos + (dir * dist) + vector3(0.0, 0.0, 0.9)
end

function RotationToDirection(rot)
    local z = math.rad(rot.z)
    local x = math.rad(rot.x)
    local cosx = math.abs(math.cos(x))
    return vector3(-math.sin(z) * cosx, math.cos(z) * cosx, math.sin(x))
end

-- Hàm SpawnTapeLine dùng để đặt dây khi xác nhận, như cũ
function SpawnTapeLine(from, to, cb)
    if not HasModelLoaded(tapeModel) then return end

    local segmentLength = 1.0
    local distance = #(to - from)
    if distance <= 0 then return end

    local dir = (to - from) / distance
    local count = math.floor(distance / segmentLength)
    local spawned = {}

    for i = 0, count do
        local pos = from + dir * (i * segmentLength)
        local obj = CreateObject(tapeModel, pos.x, pos.y, pos.z, true, true, false)

        local heading = GetHeadingFromVector_2d(dir.x, dir.y)
        local pitch = math.deg(math.atan2(dir.z, math.sqrt(dir.x * dir.x + dir.y * dir.y)))
        SetEntityRotation(obj, pitch, 0.0, heading, 2, true)

        FreezeEntityPosition(obj, true)
        SetEntityCompletelyDisableCollision(obj, true)
        SetEntityAlpha(obj, 255, false)
        SetEntityDynamic(obj, false)
        SetEntityProofs(obj, true, true, true, true, true, true, true, true)

        local netId = NetworkGetNetworkIdFromEntity(obj)
        SetNetworkIdExistsOnAllMachines(netId, true)
        SetEntityAsMissionEntity(obj, true, true)

        table.insert(spawned, netId)
    end

    if cb then cb(spawned) end
end

function SpawnTapeLinePreview(from, to)
    if not HasModelLoaded(tapeModel) then return {} end

    local segmentLength = 1.0
    local distance = #(to - from)
    if distance <= 0 then return {} end

    local dir = (to - from) / distance
    local count = math.floor(distance / segmentLength)
    local spawned = {}

    for i = 0, count do
        local pos = from + dir * (i * segmentLength)
        local obj = CreateObject(tapeModel, pos.x, pos.y, pos.z, true, true, false)

        local heading = GetHeadingFromVector_2d(dir.x, dir.y)
        local pitch = math.deg(math.atan2(dir.z, math.sqrt(dir.x * dir.x + dir.y * dir.y)))
        SetEntityRotation(obj, pitch, 0.0, heading, 2, true)

        FreezeEntityPosition(obj, true)
        SetEntityCompletelyDisableCollision(obj, true)
        SetEntityAlpha(obj, 255, false)
        SetEntityDynamic(obj, false)
        SetEntityProofs(obj, true, true, true, true, true, true, true, true)

        local netId = NetworkGetNetworkIdFromEntity(obj)
        SetNetworkIdExistsOnAllMachines(netId, true)
        SetEntityAsMissionEntity(obj, true, true)

        table.insert(spawned, netId)
    end

    return spawned
end
