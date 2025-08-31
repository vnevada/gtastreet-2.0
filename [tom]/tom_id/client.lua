local ESX = exports["es_extended"]:getSharedObject()
local cityhall = vector3(453.5, -982.5, 30.661) -- vị trí đăng ký giấy tờ
local CityHallCoords = vector3(453.539, -982.549, 30.661)

-- Vòng lặp kiểm tra người chơi ở gần City Hall để hiển thị thông báo đăng ký
local cityhallAnchorId = nil
-- cityhall = vector3(x, y, z)  -- giả sử bạn đã có biến này

-- Hàm mở UI đăng ký giấy tờ (y như logic cũ)
local function OpenCityhallLicenseUI()
    local playerData = ESX.GetPlayerData()
    local job       = (playerData.job and playerData.job.name) or "unknown"
    local faction   = LocalPlayer.state.factionCategory or "unknown"
    local firstname = playerData.firstName or ""
    local lastname  = playerData.lastName or ""
    local identifier= playerData.identifier or ""

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = "openLicenseUI",
        job = job,
        factionCategory = faction,
        firstname = firstname,
        lastname = lastname,
        identifier = identifier
    })

    ESX.TriggerServerCallback('tom_id:getAllSubmissions', function(result)
        local pd = ESX.GetPlayerData()
        local job2     = (pd.job and pd.job.name) or "unknown"
        local faction2 = LocalPlayer.state.factionCategory or "unknown"

        SendNUIMessage({
            type = "refreshSubmissionList",
            submissions = result,
            job = job2,
            factionCategory = faction2
        })
    end)
end

local CITYHALL_DOT_ID = 'zone:cityhall'

CreateThread(function()
    Wait(500)

    if cityhallZoneId then
        exports.ox_target:removeZone(cityhallZoneId)
        cityhallZoneId = nil
    end

    -- Tuỳ chỉnh lệch vị trí dot:
    local dotCoords = vec3(cityhall.x, cityhall.y, cityhall.z)  -- có thể cộng X/Y nếu muốn lệch ngang
    local zBump     = 0.35                                     -- nâng dot lên 0.35m
    print('has AddIndicatorDot?', exports.ox_target and exports.ox_target.AddIndicatorDot)
    -- dùng exports thay cho Indicator_AddDot
    exports.ox_target:AddIndicatorDot(CITYHALL_DOT_ID, dotCoords, {
        distance = 2.2,
        zOffset  = zBump
    })

    cityhallZoneId = exports.ox_target:addSphereZone({
        coords = cityhall,
        radius = 2.5,
        debug = false,
        drawSprite = false,
        showRadius = false,
        options = {{
            name = 'cityhall_register',
            icon = 'fa-solid fa-id-card',
            label = 'Đăng ký giấy tờ',
            distance = 2.5,
            onSelect = function(_) OpenCityhallLicenseUI() end
        }}
    })
end)

-- Khi stop resource (tuỳ chọn):
AddEventHandler('onResourceStop', function(res)
    if res == GetCurrentResourceName() then
        exports.ox_target:RemoveIndicatorDot(CITYHALL_DOT_ID)
    end
end)



-- Khi dùng ID Card
exports('useIDCard', function(data, slot)
    --print("[CLIENT] 🔵 Dùng ID Card")
    TriggerServerEvent("tom_id:openNearbyList", "idcard")
    return false
end)

-- Khi dùng Driver License
exports('useDriverLicense', function(data, slot)
    --print("[CLIENT] 🟡 Dùng Driver License")
    TriggerServerEvent("tom_id:openNearbyList", "driverlicense")
    return false
end)

-- Khi dùng Firearms License
exports('useFirearmsLicense', function(data, slot)
    TriggerServerEvent("tom_id:openNearbyList", "firearmslicense")
    return false
end)



RegisterNetEvent("tom_id:openNearbyList", function(docType)
    --print("[CLIENT] 📬 Nhận yêu cầu mở danh sách với loại:", docType)
    currentDocType = docType or "idcard"

    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local nearby = {}

    for _, playerId in ipairs(GetActivePlayers()) do
        local targetPed = GetPlayerPed(playerId)
        local targetCoords = GetEntityCoords(targetPed)
        local distance = #(coords - targetCoords)

        if playerId ~= PlayerId() and distance < 2.0 then
            local sid = GetPlayerServerId(playerId)
            local name = GetPlayerName(playerId)

            -- 👇 Gắn luôn vào nearby thay vì đợi server trả về
            table.insert(nearby, {
                id = sid,
                name = name
            })
        end
    end

    -- Gửi sang UI
    SetNuiFocus(true, true)
    SendNUIMessage({
        type = "openNearbyIDList",
        nearby = nearby,
        docType = currentDocType
    })
end)



RegisterNetEvent("tom_id:addNearbyEntry", function(entry)
    SendNUIMessage({
        type = "addNearbyEntry",
        entry = entry
    })
end)

-- =======================
--  NUI CALLBACKS
-- =======================

RegisterNUICallback("close", function(_, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)

RegisterNUICallback("submitForm", function(data, cb)
    -- if not exports.vTutorial:CheckPlayerTask('kd3') then
    --     exports.vTutorial:SetPlayerTask('kd3', true)
    --     TriggerEvent('vTutorial:client:StartTutorial')
    -- end
    TriggerServerEvent("tom_id:saveIdCard", data)
    cb("ok")
end)

RegisterNUICallback("submitDriverLicense", function(data, cb)
    TriggerServerEvent("tom_id:saveDriverLicense", data)
    cb("ok")
end)

RegisterNUICallback("submitFirearmsLicense", function(data, cb)
    TriggerServerEvent("tom_id:saveFirearmsLicense", data)
    cb("ok")
end)


RegisterNUICallback("getSubmissions", function(_, cb)
    ESX.TriggerServerCallback('tom_id:getAllSubmissions', function(result)
        cb(result)
    end)
end)

RegisterNUICallback("approveSubmission", function(data, cb)
    TriggerServerEvent('tom_id:approveSubmission', data.type, data.id)
    cb("ok")
end)

RegisterNUICallback("rejectSubmission", function(data, cb)
    TriggerServerEvent('tom_id:rejectSubmission', data.type, data.id)
    cb("ok")
end)

RegisterNUICallback("markAsCollected", function(data, cb)
    TriggerServerEvent("tom_id:markAsCollected", data.type, data.id)
    cb("ok")
end)

RegisterNUICallback("showMyOwnID", function(data, cb)
    local docType = data and data.docType or "idcard"
    --print("[CLIENT] 🟢 NUI gọi showMyOwnID | docType:", docType)
    TriggerServerEvent("tom_id:showMyOwnID", { docType = docType })
    cb({})
end)


RegisterNetEvent("tom_id:showIDCard", function(data)
  --print("[CLIENT] ✅ Nhận ID Card:", json.encode(data))
  SendNUIMessage({
    type      = "showIDCard",      -- <--- phải khớp JS: data.type === "showIDCard"
    avatar    = data.avatar,
    firstname = data.firstname,
    lastname  = data.lastname,
    dob       = data.dob,
    gender    = data.gender,
    issued    = data.issued,
    expired   = data.expired,
    id        = data.id,
    address   = data.address,
    viewer    = data.viewer
  })
end)

RegisterNetEvent("tom_id:showDriverLicense", function(data)
  --print("[CLIENT] ✅ Nhận Driver License:", json.encode(data))
  SendNUIMessage({
    type      = "showDriverLicense", -- <--- khớp JS: data.type === "showDriverLicense"
    avatar    = data.avatar,
    firstname = data.firstname,
    lastname  = data.lastname,
    dob       = data.dob,
    gender    = data.gender,
    class     = data.licenseClass,
    issued    = data.issued,
    expired   = data.expired,
    id        = data.id,
    address   = data.address
  })
end)

-- Firearms License (self/target)
RegisterNetEvent("tom_id:showFirearmsLicense", function(data)
  SendNUIMessage({
    type      = "showFirearmsLicense",
    avatar    = data.avatar_url or data.avatar,
    firstname = data.firstname,
    lastname  = data.lastname,
    dob       = data.dob,
    gender    = data.gender,
    issued    = data.issued,
    expired   = data.expired,
    id        = data.id,
    address   = data.address,
    viewer    = data.viewer or "self"
  })
end)


RegisterNUICallback("sendMyIDToTarget", function(data, cb)
    local targetId = tonumber(data.id)
    local docType  = data.docType or "idcard"

    if docType == "driverlicense" then
        TriggerServerEvent("tom_id:sendMyLicenseToTarget", targetId)
    elseif docType == "firearmslicense" then
        TriggerServerEvent("tom_id:sendMyFirearmsToTarget", targetId)
    else
        TriggerServerEvent("tom_id:sendMyIDToTarget", targetId)
    end
    cb({})
end)


RegisterNUICallback("closeNearbyList", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)

-- =======================
--  SỰ KIỆN SERVER GỬI VỀ
-- =======================

RegisterNetEvent("tom_id:onSaved", function(msg)
    TriggerEvent('chat:addMessage', { args = { '^2Hệ Thống ', msg } })

    -- Lấy lại submissions để cập nhật giao diện
    ESX.TriggerServerCallback('tom_id:getAllSubmissions', function(result)
        local playerData = ESX.GetPlayerData()
        local job = playerData.job and playerData.job.name or "unknown"
        local faction = LocalPlayer.state.factionCategory or "unknown"

        --print("[DEBUG] Gửi job (onSaved):", job)
        --print("[DEBUG] Gửi factionCategory (onSaved):", faction)

        SendNUIMessage({
            type = "refreshSubmissionList",
            submissions = result,
            job = job,
            factionCategory = faction
        })
    end)
end)


RegisterNetEvent("tom_id:refreshAllSubmissions", function(submissions)
    --print("[DEBUG] 👮 Gửi refreshSubmissionList về NUI:", json.encode(submissions))
    SendNUIMessage({
        type = "refreshSubmissionList",
        submissions = submissions
    })
end)

-- Đóng UI khi resource stop
AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        SetNuiFocus(false, false)
        SendNUIMessage({ type = 'closeAll' }) -- đảm bảo UI JS được dọn dẹp
    end
end)

-- =======================
--  HÀM HỖ TRỢ
-- =======================
Citizen.CreateThread(function()
    CityHall = AddBlipForCoord(CityHallCoords)
    SetBlipSprite(CityHall, 419)
    SetBlipDisplay(CityHall, 4)
    SetBlipScale(CityHall, 1.0)
    SetBlipColour(CityHall, 0)
    SetBlipAsShortRange(CityHall, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Los Santos City Hall")
    EndTextCommandSetBlipName(CityHall)
end)

function DrawText3D(x, y, z, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextCentre(true)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    SetDrawOrigin(x, y, z, 0)
    DrawText(0.0, 0.0)
    ClearDrawOrigin()
end

RegisterNetEvent("tom_id:onCollected", function(msg)
    TriggerEvent('chat:addMessage', {
        args = { "^^2Hệ Thống ", tostring(msg) }
    })
end)

-- =======================
--  PHẦN SHOWID
-- =======================


RegisterNetEvent("tom_id:showIDCard")
AddEventHandler("tom_id:showIDCard", function(data)
    --print("[CLIENT] ✅ Nhận ID Card từ server:", json.encode(data))

    SendNUIMessage({
        type = "showIDCard",
        avatar = data.avatar_url or data.avatar, -- ✅ thêm fallback
        firstname = data.firstname,
        lastname = data.lastname,
        dob = data.dob,
        gender = data.gender,
        issued = data.issued,
        expired = data.expired,
        id = data.id,
        address = data.address,
        viewer = "target"
    })
end)


-- Khi server gửi license về, đẩy xuống NUI
RegisterNetEvent("tom_id:showDriverLicense")
AddEventHandler("tom_id:showDriverLicense", function(data)
    --print("[CLIENT] ✅ Nhận Driver License từ server:", json.encode(data))
    SendNUIMessage({
        type      = "showDriverLicense",    -- khớp với id_register.js
        avatar    = data.avatar_url or data.avatar,
        firstname = data.firstname,
        lastname  = data.lastname,
        dob       = data.dob,
        gender    = data.gender,
        class     = data.licenseClass,      -- id_register.js đọc data.class
        issued    = data.issued,
        expired   = data.expired,
        id        = data.id,
        address   = data.address,
        viewer    = "target"                -- để JS biết là đang share cho người khác
    })
end)

-- Khi server gửi Firearms License về, đẩy xuống NUI
RegisterNetEvent("tom_id:showFirearmsLicense")
AddEventHandler("tom_id:showFirearmsLicense", function(data)
    -- print("[CLIENT] ✅ Nhận Firearms License từ server:", json.encode(data))

    SendNUIMessage({
        type       = "showFirearmsLicense",           -- khớp với id_register.js
        avatar     = data.avatar_url or data.avatar,  -- fallback tương tự 2 loại kia
        firstname  = data.firstname,
        lastname   = data.lastname,
        dob        = data.dob,
        gender     = data.gender,
        issued     = data.issued or data.issued_date,   -- nếu server gửi issued_date
        expired    = data.expired or data.expired_date, -- nếu server gửi expired_date
        id         = data.id or data.id_number,         -- nếu server gửi id_number
        address    = data.address,
        weaponType = data.weaponType or data.typeText,  -- nếu có TYPE (GLOCK/PISTOL…)
        viewer     = data.viewer or "target"            -- "self" khi tự xem; "target" khi share
    })
end)


RegisterNUICallback("closeIdCard", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)

-- NUI callback để tắt NUI khi hết thời gian
RegisterNUICallback("closeDriverLicense", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)

RegisterNUICallback("closeFirearmsLicense", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)





