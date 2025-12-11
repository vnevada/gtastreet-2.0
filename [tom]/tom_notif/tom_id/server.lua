-- server.lua
local ESX = exports["es_extended"]:getSharedObject()

local function formatDateDMY(dateStr)
    if not dateStr or type(dateStr) ~= "string" then return "Không rõ" end
    local y, m, d = dateStr:match("(%d+)%-(%d+)%-(%d+)")
    if y and m and d then
        return string.format("%02d.%02d.%04d", tonumber(d), tonumber(m), tonumber(y))
    end
    return "Không rõ"
end

-- 🔁 Tạo ID ngẫu nhiên không trùng
local function generateUniqueIDNumber(cb)
    local function generate()
        return tostring(math.random(1000000000, 9999999999))
    end

    local try = 0
    local function check()
        local newID = generate()
        exports.oxmysql:query("SELECT 1 FROM id_cards WHERE id_number = ?", { newID }, function(result)
            if result and result[1] then
                try = try + 1
                if try < 10 then
                    check() -- Thử lại tối đa 10 lần
                else
                    cb(nil) -- Thất bại
                end
            else
                cb(newID) -- Thành công
            end
        end)
    end

    check()
end

-- 🔁 Tạo số ID ngẫu nhiên 10 chữ số, không trùng với bất kỳ id_number nào của ID Card hoặc Driver License
local function generateUniqueLicenseNumber(cb)
    local function generate()
        return tostring(math.random(1000000000, 9999999999))
    end

    local tries = 0
    local function check()
        local newID = generate()
        -- Kiểm tra trùng trong cả hai bảng
        exports.oxmysql:query([[
            SELECT 1 FROM id_cards WHERE id_number = ?
            UNION ALL
            SELECT 1 FROM driver_licenses WHERE id_number = ?
        ]], { newID, newID }, function(result)
            if result and result[1] then
                tries = tries + 1
                if tries < 10 then
                    check()  -- thử lại
                else
                    cb(nil) -- thất bại sau 10 lượt
                end
            else
                cb(newID) -- thành công
            end
        end)
    end

    check()
end

-- Đặt lên đầu file
local function isAdmin(xPlayer)
    return xPlayer.getGroup and xPlayer.getGroup() == "admin"
end

-- Hiển thị ID Card
local function showIDCardFor(source)
    local xPlayer  = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local firstname = xPlayer.get("firstName")
    local lastname  = xPlayer.get("lastName")
    --print(("[tom_id] DEBUG: showIDCardFor %s %s src=%s"):format(firstname, lastname, source))

    exports.oxmysql:query([[
        SELECT *, DATE_FORMAT(created_at, '%Y-%m-%d') AS formatted_created_at
        FROM id_cards
        WHERE identifier = ?
        ORDER BY created_at DESC LIMIT 1
    ]], { xPlayer.getIdentifier() }, function(result)
        if result and result[1] then
            local data = result[1]

            -- Xử lý ngày issue/expiry
            local createdAt   = data.created_at
            local issueDate, expiryDate
            if type(createdAt) == "number" then
                local ts = math.floor(createdAt/1000)
                issueDate  = os.date("%Y-%m-%d", ts)
                expiryDate = os.date("%Y-%m-%d", ts + 86400 * 90)
            else
                local dateOnly = tostring(createdAt):sub(1,10)
                local y,m,d    = dateOnly:match("(%d+)%-(%d+)%-(%d+)")
                local ts       = os.time({year=tonumber(y), month=tonumber(m), day=tonumber(d)})
                issueDate  = dateOnly
                expiryDate = os.date("%Y-%m-%d", ts + 86400 * 90)
            end

            -- Xử lý DOB
            local dob = data.formatted_dob or data.dob
            if type(dob) == "number" then
                dob = os.date("%Y-%m-%d", math.floor(dob/1000))
            end
            if not dob or dob == "" or dob == "0000-00-00" then dob = "Không rõ" end

            -- Gửi về client
            TriggerClientEvent("tom_id:showIDCard", source, {
                firstname = data.firstname,
                lastname  = data.lastname,
                dob       = formatDateDMY(dob),
                gender    = data.gender,
                address   = data.address,
                avatar    = data.avatar_url,
                id        = data.id_number or data.id,
                issued    = formatDateDMY(issueDate),
                expired   = formatDateDMY(expiryDate),
                viewer    = "self" -- ✅ thêm dòng này
            })
        else
            TriggerClientEvent("chat:addMessage", source, {
                args = { "^1ID Card", "Không tìm thấy giấy tờ của bạn!" }
            })
        end
    end)
end

-- Hiển thị Driver License
local function showDriverLicenseFor(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local identifier = xPlayer.getIdentifier()
    --print(("[tom_id] DEBUG: showDriverLicenseFor identifier=%s src=%s"):format(identifier, source))

    exports.oxmysql:query([[
        SELECT
            firstname,
            lastname,
            gender,
            licenseClass,
            address,
            avatar_url,
            id_number AS license_id,
            -- issue date
            DATE_FORMAT(created_at, '%Y-%m-%d') AS issued_date,
            -- expiry = issue + 90 days
            DATE_FORMAT(DATE_ADD(created_at, INTERVAL 90 DAY), '%Y-%m-%d') AS expiry_date,
            -- dob
            DATE_FORMAT(dob, '%Y-%m-%d') AS dob_date
        FROM driver_licenses
        WHERE identifier = ?
        ORDER BY created_at DESC
        LIMIT 1
    ]], { identifier }, function(results)
        if results and results[1] then
            local d = results[1]

            -- gửi về client
            TriggerClientEvent("tom_id:showDriverLicense", source, {
                firstname    = d.firstname,
                lastname     = d.lastname,
                dob          = formatDateDMY(d.dob_date or "0000-00-00"),
                gender       = d.gender,
                licenseClass = d.licenseClass,
                address      = d.address,
                avatar       = d.avatar_url,
                id           = d.license_id or "N/A",
                issued       = formatDateDMY(d.issued_date or "0000-00-00"),
                expired      = formatDateDMY(d.expiry_date or "0000-00-00"),
                viewer       = "self"
            })
        else
            --print(("[tom_id] ERROR: No driver_license for identifier=%s"):format(identifier))
            TriggerClientEvent("chat:addMessage", source, {
                args = { "^1Driver License", "Không tìm thấy giấy phép lái xe của bạn!" }
            })
        end
    end)
end

local function showFirearmsLicenseFor(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end
    local identifier = xPlayer.getIdentifier()

    exports.oxmysql:query([[
        SELECT
            firstname, lastname, gender, address, avatar_url,
            id_number AS license_id,
            DATE_FORMAT(created_at, '%Y-%m-%d') AS issued_date,
            DATE_FORMAT(DATE_ADD(created_at, INTERVAL 90 DAY), '%Y-%m-%d') AS expiry_date,
            DATE_FORMAT(dob, '%Y-%m-%d') AS dob_date
        FROM weapon_licenses
        WHERE identifier = ?
        ORDER BY created_at DESC
        LIMIT 1
    ]], { identifier }, function(results)
        if results and results[1] then
            local d = results[1]
            TriggerClientEvent("tom_id:showFirearmsLicense", source, {
                firstname = d.firstname,
                lastname  = d.lastname,
                dob       = formatDateDMY(d.dob_date or "0000-00-00"),
                gender    = d.gender,
                address   = d.address,
                avatar    = d.avatar_url,
                id        = d.license_id or "N/A",
                issued    = formatDateDMY(d.issued_date or "0000-00-00"),
                expired   = formatDateDMY(d.expiry_date or "0000-00-00"),
                viewer    = "self"
            })
        else
            TriggerClientEvent("chat:addMessage", source, {
                args = { "^1Firearms License", "Không tìm thấy Firearms License của bạn!" }
            })
        end
    end)
end



-- ===========================
-- 1. Lưu ID Card
-- ===========================
RegisterNetEvent('tom_id:saveIdCard', function(data)
    local _src = source
    local xPlayer = ESX.GetPlayerFromId(_src)
    local identifier = xPlayer.getIdentifier()

    if not data.firstName or not data.lastName or not data.phoneNumber then
        --print("[ERROR] Thiếu dữ liệu khi lưu ID Card.")
        return
    end

    local insertData = {
        identifier, -- 👈 thêm dòng này
        data.firstName,
        data.lastName,
        data.phoneNumber,
        data.gender,
        data.dob,
        data.address,
        data.features,
        data.avatar,
        'pending'
    }

    exports.oxmysql:insert([[
        INSERT INTO id_cards
            (identifier, firstname, lastname, phoneNumber, gender, dob, address, features, avatar_url, status)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ]], insertData, function(insertId)
        if insertId then
            TriggerClientEvent('tom_id:onSaved', _src, ' Đơn đăng ký ID Card của bạn đã được gửi đi hãy chờ duyệt.')
        else
            --print("[ERROR] Không insert được vào id_cards.")
        end
    end)
end)

-- ===========================
-- 2. Lưu Driver License
-- ===========================
RegisterNetEvent('tom_id:saveDriverLicense', function(data)
    local _src = source
    local xPlayer = ESX.GetPlayerFromId(_src)
    local identifier = xPlayer.getIdentifier()

    if not data.firstName or not data.lastName or not data.phoneNumber then
        --print("[ERROR] Thiếu dữ liệu khi lưu Driver License.")
        return
    end

    local insertData = {
        xPlayer.getIdentifier(),
        data.firstName,
        data.lastName,
        data.phoneNumber,
        data.licenseClass,
        data.gender,
        data.dob,
        data.address,
        data.avatar,
        'pending'
    }

    exports.oxmysql:insert([[
        INSERT INTO driver_licenses
            (identifier, firstname, lastname, phoneNumber, licenseClass, gender, dob, address, avatar_url, status)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ]], insertData, function(insertId)
        if insertId then
            TriggerClientEvent('tom_id:onSaved', _src, ' Đơn đăng ký bằng lái xe của bạn đã được gửi đi hãy chờ duyệt.')
        else
            --print("[ERROR] Không insert được vào driver_licenses.")
        end
    end)
end)

-- ===========================
-- 2b. Lưu Firearms License
-- ===========================
RegisterNetEvent('tom_id:saveFirearmsLicense', function(data)
    local _src = source
    local xPlayer = ESX.GetPlayerFromId(_src)
    if not xPlayer then return end

    if not data.firstName or not data.lastName or not data.phoneNumber then
        return
    end

    local insertData = {
        xPlayer.getIdentifier(),
        data.firstName,
        data.lastName,
        data.phoneNumber,
        data.gender,
        data.dob,
        data.address,
        data.avatar,
        'pending'
    }

    exports.oxmysql:insert([[
        INSERT INTO weapon_licenses
            (identifier, firstname, lastname, phoneNumber, gender, dob, address, avatar_url, status)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    ]], insertData, function(insertId)
        if insertId then
            TriggerClientEvent('tom_id:onSaved', _src, ' Đơn đăng ký giấy phép sử dụng súng của bạn đã được gửi đi hãy chờ duyệt.')
        end
    end)
end)


RegisterNetEvent("tom_id:useIDCard", function()
    local src = source
    --print("[SERVER] 🪪 Người chơi dùng ID Card | Source:", src)
    TriggerClientEvent("tom_id:openNearbyList", src, "idcard")
end)

RegisterNetEvent("tom_id:useDriverLicense", function()
    local src = source
    --print("[SERVER] 🚗 Người chơi dùng Driver License | Source:", src)
    TriggerClientEvent("tom_id:openNearbyList", src, "driverlicense")
end)

RegisterNetEvent("tom_id:openNearbyList", function(docType)
    local src = source
    --print("[SERVER] 📥 Nhận yêu cầu mở danh sách gần từ client:", src, "| Loại:", docType)
    TriggerClientEvent("tom_id:openNearbyList", src, docType)
end)


RegisterNetEvent("tom_id:getCharacterName", function(targetId)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    local name = ("%s %s"):format(
        xTarget.get("firstName") or "",
        xTarget.get("lastName") or ""
    )

    TriggerClientEvent("tom_id:addNearbyEntry", source, {
        id = targetId,
        name = name
    })
end)

RegisterNetEvent("tom_id:showMyOwnID", function(data)
    local src = source
    local docType = data and data.docType or "idcard"

    if docType == "driverlicense" then
        showDriverLicenseFor(src)
    elseif docType == "firearmslicense" then
        showFirearmsLicenseFor(src)
    else
        showIDCardFor(src)
    end
end)





RegisterNetEvent("tom_id:sendMyIDToTarget", function(targetId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if not xPlayer or not xTarget then return end

    local identifier = xPlayer.getIdentifier()
    if not identifier then return end

    exports.oxmysql:query(
        [[SELECT * FROM id_cards WHERE identifier = ? ORDER BY created_at DESC LIMIT 1]],
        { identifier },
        function(result)
            if result and result[1] then
                local card = result[1]

                -- 🔧 Format DOB
                local dob = card.dob
                if type(dob) == "number" then
                    dob = os.date("%d.%m.%Y", math.floor(dob / 1000))
                elseif type(dob) == "string" and #dob > 10 then
                    local ts = tonumber(dob)
                    if ts then dob = os.date("%d.%m.%Y", math.floor(ts / 1000)) end
                end

                -- 🔧 Format Created/Issued
                local issued = card.created_at
                if type(issued) == "number" then
                    issued = os.date("%d.%m.%Y", math.floor(issued / 1000))
                elseif type(issued) == "string" and #issued > 10 then
                    local ts = tonumber(issued)
                    if ts then issued = os.date("%d.%m.%Y", math.floor(ts / 1000)) end
                end

                -- 🔧 Format Expiry = Issued + 90 days
                local expired = "N/A"
                if issued and #issued == 10 then
                    local d, m, y = issued:match("(%d+)%.(%d+)%.(%d+)")
                    if y and m and d then
                        local t = os.time({year=tonumber(y), month=tonumber(m), day=tonumber(d)})
                        expired = os.date("%d.%m.%Y", t + 86400 * 90)
                    end
                end


                local cardData = {
                    avatar    = card.avatar_url or "",
                    firstname = card.firstname or "",
                    lastname  = card.lastname or "",
                    dob       = dob or "Không rõ",
                    gender    = card.gender or "",
                    address   = card.address or "",
                    issued    = issued or "Không rõ",
                    expired   = expired,
                    id        = card.id_number or card.id,
                    viewer    = "other"
                }

                -- 🎯 Gửi cho người được xem
                TriggerClientEvent("tom_id:showIDCard", targetId, cardData)

                -- 👤 Gửi lại cho người gửi (nếu muốn thấy mình đã show)
                cardData.viewer = "owner"
                TriggerClientEvent("tom_id:showIDCard", src, cardData)
            else
                TriggerClientEvent("chat:addMessage", src, {
                    args = { "[ID]", "Bạn chưa có ID để đưa." }
                })
            end
        end
    )
end)

RegisterNetEvent("tom_id:sendMyLicenseToTarget", function(targetId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if not xPlayer or not xTarget then return end

    local identifier = xPlayer.getIdentifier()
    if not identifier then return end

    exports.oxmysql:query(
        [[SELECT * FROM driver_licenses WHERE identifier = ? ORDER BY created_at DESC LIMIT 1]],
        { identifier },
        function(result)
            if result and result[1] then
                local license = result[1]

                local dob = license.dob
                if type(dob) == "number" then
                    dob = os.date("%d.%m.%Y", math.floor(dob / 1000))
                elseif type(dob) == "string" and #dob > 10 then
                    local ts = tonumber(dob)
                    if ts then dob = os.date("%d.%m.%Y", math.floor(ts / 1000)) end
                end

                local issued = license.created_at
                if type(issued) == "number" then
                    issued = os.date("%d.%m.%Y", math.floor(issued / 1000))
                elseif type(issued) == "string" and #issued > 10 then
                    local ts = tonumber(issued)
                    if ts then issued = os.date("%d.%m.%Y", math.floor(ts / 1000)) end
                end

                local expired = "N/A"
                if issued and #issued == 10 then
                    local d, m, y = issued:match("(%d+)%.(%d+)%.(%d+)")
                    if y and m and d then
                        local t = os.time({year=tonumber(y), month=tonumber(m), day=tonumber(d)})
                        expired = os.date("%d.%m.%Y", t + 86400 * 90)
                    end
                end

                local licenseData = {
                    avatar    = license.avatar_url or "",
                    firstname = license.firstname or "",
                    lastname  = license.lastname or "",
                    dob       = dob or "Không rõ",
                    gender    = license.gender or "",
                    address   = license.address or "",
                    issued    = issued or "Không rõ",
                    expired   = expired,
                    id        = license.id_number or license.license_id or license.id,
                    licenseClass = license.licenseClass or "N/A",
                    viewer    = "target"
                }

                --print(("[tom_id] DEBUG licenseClass (share): %s"):format(license.licenseClass))
                -- Gửi cho người xem
                TriggerClientEvent("tom_id:showDriverLicense", targetId, licenseData)

                -- Gửi lại cho người gửi
                licenseData.viewer = "owner"
                TriggerClientEvent("tom_id:showDriverLicense", src, licenseData)
            else
                TriggerClientEvent("chat:addMessage", src, {
                    args = { "[License]", "Bạn chưa có Bằng lái để đưa." }
                })
            end
        end
    )
end)

RegisterNetEvent("tom_id:sendMyFirearmsToTarget", function(targetId)
    local src     = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xPlayer or not xTarget then return end

    local identifier = xPlayer.getIdentifier()
    exports.oxmysql:query(
        [[SELECT * FROM weapon_licenses WHERE identifier = ? ORDER BY created_at DESC LIMIT 1]],
        { identifier },
        function(result)
            if result and result[1] then
                local lic = result[1]

                local function toDMY(tsOrStr)
                    if type(tsOrStr) == "number" then
                        return os.date("%d.%m.%Y", math.floor(tsOrStr / 1000))
                    elseif type(tsOrStr) == "string" and #tsOrStr > 10 then
                        local ts = tonumber(tsOrStr)
                        if ts then return os.date("%d.%m.%Y", math.floor(ts / 1000)) end
                    end
                    return tsOrStr
                end

                local issued  = toDMY(lic.created_at) or "Không rõ"
                local expired = "N/A"
                if issued and #issued == 10 then
                    local d,m,y = issued:match("(%d+)%.(%d+)%.(%d+)")
                    if y and m and d then
                        local t = os.time({year=tonumber(y), month=tonumber(m), day=tonumber(d)})
                        expired = os.date("%d.%m.%Y", t + 86400*90)
                    end
                end

                local data = {
                    avatar    = lic.avatar_url or "",
                    firstname = lic.firstname or "",
                    lastname  = lic.lastname or "",
                    dob       = toDMY(lic.dob) or "Không rõ",
                    gender    = lic.gender or "",
                    address   = lic.address or "",
                    issued    = issued,
                    expired   = expired,
                    id        = lic.id_number or lic.id,
                    viewer    = "target"
                }

                TriggerClientEvent("tom_id:showFirearmsLicense", targetId, data)
                data.viewer = "owner"
                TriggerClientEvent("tom_id:showFirearmsLicense", src, data)
            else
                TriggerClientEvent("chat:addMessage", src, {
                    args = { "[Firearms]", "Bạn chưa có Firearms License để đưa." }
                })
            end
        end
    )
end)


-- ===========================
-- 3. Hàm dùng chung để duyệt / từ chối
-- ===========================
local function handleSubmission(type, id, newStatus)
    local src = source
    local tableName =
        (type == "ID Card") and "id_cards" or
        (type == "Driver License") and "driver_licenses" or
        (type == "Firearms License") and "weapon_licenses" or
        "id_cards"

    if newStatus == "approved" then
        local generator =
            (type == "ID Card") and generateUniqueIDNumber or
            generateUniqueLicenseNumber  -- dùng chung cho Driver/Firearms

        generator(function(uniqueID)
            if not uniqueID then return end
            exports.oxmysql:execute(
                ("UPDATE %s SET status = ?, id_number = ? WHERE id = ?"):format(tableName),
                { newStatus, uniqueID, id },
                function(_) refreshSubmissions(src) end
            )
        end)
    else
        exports.oxmysql:execute(
            ("UPDATE %s SET status = ? WHERE id = ?"):format(tableName),
            { newStatus, id },
            function(_) refreshSubmissions(src) end
        )
    end
end



function refreshSubmissions(src)
    local submissions = {}

    exports.oxmysql:query("SELECT id, firstname, lastname, phoneNumber, gender, dob, address, features, avatar_url, status, collected, created_at FROM id_cards", {}, function(idResults)
        for _, row in ipairs(idResults) do
            table.insert(submissions, {
                id = row.id,
                type = "ID Card",
                name = row.lastname .. " " .. row.firstname,
                date = row.created_at or os.date("%Y-%m-%d"),
                status = row.status,
                collected = row.collected,
                details = {
                    phoneNumber = row.phoneNumber,
                    gender = row.gender,
                    dob = row.dob,
                    address = row.address,
                    features = row.features or "N/A",
                    avatar = row.avatar_url
                }
            })
        end

        exports.oxmysql:query("SELECT id, firstname, lastname, phoneNumber, licenseClass, gender, dob, address, avatar_url, status, collected, created_at FROM driver_licenses", {}, function(dlResults)
            for _, row in ipairs(dlResults) do
                table.insert(submissions, {
                    id = row.id,
                    type = "Driver License",
                    name = row.lastname .. " " .. row.firstname,
                    date = row.created_at or row.dob,
                    status = row.status,
                    collected = row.collected,
                    details = {
                        phoneNumber = row.phoneNumber,
                        gender = row.gender,
                        dob = row.dob,
                        address = row.address,
                        features = "N/A",
                        avatar = row.avatar_url
                    }
                })
            end

            -- 🔫 Firearms License
            exports.oxmysql:query("SELECT id, firstname, lastname, phoneNumber, gender, dob, address, avatar_url, status, collected, created_at FROM weapon_licenses", {}, function(flResults)
                for _, row in ipairs(flResults) do
                    table.insert(submissions, {
                        id = row.id,
                        type = "Firearms License",
                        name = row.lastname .. " " .. row.firstname,
                        date = row.created_at or row.dob,
                        status = row.status,
                        collected = row.collected,
                        details = {
                            phoneNumber = row.phoneNumber,
                            gender = row.gender,
                            dob = row.dob,
                            address = row.address,
                            features = "N/A",
                            avatar = row.avatar_url
                        }
                    })
                end

                TriggerClientEvent("tom_id:refreshAllSubmissions", src, submissions)
            end)
        end)
    end)
end



-- ===========================
-- 4. Sự kiện duyệt & từ chối
-- ===========================
RegisterNetEvent('tom_id:approveSubmission')
AddEventHandler('tom_id:approveSubmission', function(type, id)
    handleSubmission(type, id, 'approved')
end)

RegisterNetEvent('tom_id:rejectSubmission')
AddEventHandler('tom_id:rejectSubmission', function(type, id)
    handleSubmission(type, id, 'rejected')
end)

-- ===========================
-- 5. Callback lấy toàn bộ submissions (cho UI)
-- ===========================
ESX.RegisterServerCallback('tom_id:getAllSubmissions', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return cb({}) end

    local job = xPlayer.getJob() and xPlayer.getJob().name or "unknown"
    local submissions = {}

    --print("[DEBUG] factionCategory:", Player(source).state.factionCategory)

    -- 🔧 Hàm lọc dữ liệu an toàn
    local function safeValue(value, fallback)
        if type(value) == "userdata" or type(value) == "function" then
            return fallback or nil
        else
            return value
        end
    end

    if Player(source).state.factionCategory == "police" then
        -- ✅ Cảnh sát lấy tất cả đơn
        exports.oxmysql:query("SELECT * FROM id_cards", {}, function(idResults)
            for _, row in ipairs(idResults) do
                table.insert(submissions, {
                    id = safeValue(row.id),
                    type = "ID Card",
                    name = safeValue(row.lastname, "") .. " " .. safeValue(row.firstname, ""),
                    identifier = safeValue(row.identifier),
                    date = safeValue(row.created_at, os.date("%Y-%m-%d")),
                    status = safeValue(row.status),
                    collected = safeValue(row.collected),
                    details = {
                        phoneNumber = safeValue(row.phoneNumber),
                        gender = safeValue(row.gender),
                        dob = safeValue(row.dob),
                        address = safeValue(row.address),
                        features = safeValue(row.features, "N/A"),
                        avatar = safeValue(row.avatar_url)
                    }
                })
            end

            exports.oxmysql:query("SELECT * FROM driver_licenses", {}, function(dlResults)
                for _, row in ipairs(dlResults) do
                    table.insert(submissions, {
                        id = safeValue(row.id),
                        type = "Driver License",
                        name = safeValue(row.lastname, "") .. " " .. safeValue(row.firstname, ""),
                        identifier = safeValue(row.identifier),
                        date = safeValue(row.created_at, row.dob),
                        status = safeValue(row.status),
                        collected = safeValue(row.collected),
                        details = {
                            phoneNumber = safeValue(row.phoneNumber),
                            gender = safeValue(row.gender),
                            dob = safeValue(row.dob),
                            address = safeValue(row.address),
                            features = "N/A",
                            avatar = safeValue(row.avatar_url)
                        }
                    })
                end

                exports.oxmysql:query("SELECT * FROM weapon_licenses", {}, function(flResults)
                    for _, row in ipairs(flResults) do
                        table.insert(submissions, {
                            id = safeValue(row.id),
                            type = "Firearms License",
                            name = safeValue(row.lastname, "") .. " " .. safeValue(row.firstname, ""),
                            identifier = safeValue(row.identifier),
                            date = safeValue(row.created_at, row.dob),
                            status = safeValue(row.status),
                            collected = safeValue(row.collected),
                            details = {
                                phoneNumber = safeValue(row.phoneNumber),
                                gender = safeValue(row.gender),
                                dob = safeValue(row.dob),
                                address = safeValue(row.address),
                                features = "N/A",
                                avatar = safeValue(row.avatar_url)
                            }
                        })
                    end
                    cb(submissions)
                end)
            end)
        end)
    else
        -- ✅ Người chơi chỉ lấy đơn của chính mình
        local identifier = xPlayer.getIdentifier()

        exports.oxmysql:query("SELECT * FROM id_cards WHERE identifier = ?", {identifier}, function(idResults)
            for _, row in ipairs(idResults) do
                table.insert(submissions, {
                    id = safeValue(row.id),
                    type = "ID Card",
                    name = safeValue(row.lastname, "") .. " " .. safeValue(row.firstname, ""),
                    identifier = safeValue(row.identifier),
                    date = safeValue(row.created_at, os.date("%Y-%m-%d")),
                    status = safeValue(row.status),
                    collected = safeValue(row.collected),
                    details = {
                        phoneNumber = safeValue(row.phoneNumber),
                        gender = safeValue(row.gender),
                        dob = safeValue(row.dob),
                        address = safeValue(row.address),
                        features = safeValue(row.features, "N/A"),
                        avatar = safeValue(row.avatar_url)
                    }
                })
            end

            exports.oxmysql:query("SELECT * FROM driver_licenses WHERE identifier = ?", {identifier}, function(dlResults)
                for _, row in ipairs(dlResults) do
                    table.insert(submissions, {
                        id = safeValue(row.id),
                        type = "Driver License",
                        name = safeValue(row.lastname, "") .. " " .. safeValue(row.firstname, ""),
                        identifier = safeValue(row.identifier),
                        date = safeValue(row.created_at, row.dob),
                        status = safeValue(row.status),
                        collected = safeValue(row.collected),
                        details = {
                            phoneNumber = safeValue(row.phoneNumber),
                            gender = safeValue(row.gender),
                            dob = safeValue(row.dob),
                            address = safeValue(row.address),
                            features = "N/A",
                            avatar = safeValue(row.avatar_url)
                        }
                    })
                end

                cb(submissions)
            end)
        end)
    end
end)



RegisterNetEvent('tom_id:markAsCollected', function(type, id)
    local src = source
    local tableName =
        (type == "ID Card") and "id_cards" or
        (type == "Driver License") and "driver_licenses" or
        (type == "Firearms License") and "weapon_licenses" or
        "id_cards"

    exports.oxmysql:query(("SELECT collected FROM %s WHERE id = ?"):format(tableName), { id }, function(result)
        if result and result[1] then
            local alreadyCollected = result[1].collected
            if alreadyCollected == 1 or alreadyCollected == true then
                return TriggerClientEvent("tom_id:onCollected", src, "Đơn đã được nhận trước đó.")
            end

            exports.oxmysql:execute(("UPDATE %s SET collected = 1 WHERE id = ? AND status = 'approved'"):format(tableName), { id }, function(execResult)
                if execResult and execResult.affectedRows > 0 then
                    local itemName = ""
                    if type == "ID Card" then
                        itemName = "id_card"
                    elseif type == "Driver License" then
                        itemName = "driver_license"
                    elseif type == "Firearms License" then
                        itemName = "firearms_license"      -- ✅ item cho firearms
                    end
                    if itemName ~= "" then
                        exports.ox_inventory:AddItem(src, itemName, 1)
                    end
                    TriggerClientEvent("tom_id:onCollected", src, type)
                else
                    TriggerClientEvent("tom_id:onCollected", src, "Lỗi cập nhật dữ liệu.")
                end
            end)
        else
            TriggerClientEvent("tom_id:onCollected", src, "Không tìm thấy đơn.")
        end
    end)
end)


RegisterCommand("showidcard", function(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not isAdmin(xPlayer) then
      return TriggerClientEvent('chat:addMessage', src, { args = {'^1Lỗi','Chỉ admin được dùng lệnh này'}})
    end
    showIDCardFor(src)
end)

RegisterCommand("showdriverlicenses", function(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not isAdmin(xPlayer) then
      return TriggerClientEvent('chat:addMessage', src, { args = {'^1Lỗi','Chỉ admin được dùng lệnh này'}})
    end
    showDriverLicenseFor(src)
end)

RegisterCommand("showfirearmslicense", function(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not isAdmin(xPlayer) then
      return TriggerClientEvent('chat:addMessage', src, { args = {'^1Lỗi','Chỉ admin được dùng lệnh này'}})
    end
    showFirearmsLicenseFor(src)
end)








