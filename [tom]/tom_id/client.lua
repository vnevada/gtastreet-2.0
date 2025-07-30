local ESX = exports["es_extended"]:getSharedObject()
local cityhall = vector3(453.5, -982.5, 30.661) -- vị trí đăng ký giấy tờ
local CityHallCoords = vector3(453.539, -982.549, 30.661)

-- Vòng lặp kiểm tra người chơi ở gần City Hall để hiển thị thông báo đăng ký
Citizen.CreateThread(function()
    while true do
        local sleep = 10000 -- mặc định ngủ 1 giây
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local dist = #(coords - cityhall)

        if dist < 10.0 then
            sleep = 5 -- gần City Hall, check thường xuyên

            if dist < 3.0 then
                DrawText3D(cityhall.x, cityhall.y, cityhall.z + 0.5, "<font face='Roboto'>[~g~E~s~]Đăng ký giấy tờ</font>")

                if IsControlJustReleased(0, 38) then
                    --print("[DEBUG] 🔘 Nhấn phím E gần City Hall")
                    local playerData = ESX.GetPlayerData()
                    local job = playerData.job and playerData.job.name or "unknown"
                    local faction = LocalPlayer.state.factionCategory or "unknown"
                    local firstname = playerData.firstName or ""
                    local lastname = playerData.lastName or ""
                    local identifier = playerData.identifier or ""

                    --print("[DEBUG] Gửi job:", job)
                    --print("[DEBUG] Gửi factionCategory:", faction)

                    SetNuiFocus(true, true)
                    SendNUIMessage({
                        type = "openLicenseUI",
                        job = job,
                        factionCategory = faction, -- 👈 đúng rồi
                        firstname = firstname,
                        lastname = lastname,
                        identifier = identifier
                    })

                    ESX.TriggerServerCallback('tom_id:getAllSubmissions', function(result)
                        local playerData = ESX.GetPlayerData()
                        local job = playerData.job and playerData.job.name or "unknown"
                        local faction = LocalPlayer.state.factionCategory or "unknown"

                        --print("[DEBUG] 🔍 Số lượng đơn:", #result)
                        for i, item in ipairs(result) do
                            --print("[DEBUG] ➤", i, json.encode(item))
                        end

                        --print("[DEBUG] ➕ Gửi job:", job)
                        --print("[DEBUG] ➕ Gửi factionCategory:", faction)

                        SendNUIMessage({
                            type = "refreshSubmissionList",
                            submissions = result,
                            job = job,
                            factionCategory = faction
                        })
                    end)



                    -- if not exports.vTutorial:CheckPlayerTask('kd3') then
                    --     exports.vTutorial:SetPlayerTask('kd3', true)
                    --     TriggerEvent('vTutorial:client:StartTutorial')
                    -- end
                end
            end
        end

        Wait(sleep)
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
    TriggerServerEvent("tom_id:saveIdCard", data)
    cb("ok")
end)

RegisterNUICallback("submitDriverLicense", function(data, cb)
    TriggerServerEvent("tom_id:saveDriverLicense", data)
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


RegisterNUICallback("sendMyIDToTarget", function(data, cb)
    local targetId = tonumber(data.id)
    local docType  = data.docType or "idcard"

    if docType == "driverlicense" then
         -- nếu đang share Driver License
        TriggerServerEvent("tom_id:sendMyLicenseToTarget", targetId)
    else
        -- default là ID Card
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
    TriggerEvent('chat:addMessage', { args = { '^2SYSTEM', msg } })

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
        args = { "^2SYSTEM", tostring(msg) }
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


RegisterNUICallback("closeIdCard", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)


-- NUI callback để tắt NUI khi hết thời gian
RegisterNUICallback("closeDriverLicense", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)




