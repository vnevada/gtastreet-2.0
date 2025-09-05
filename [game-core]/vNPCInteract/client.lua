-- ╔═ CẤU HÌNH NPC NHIỀU CHỖ ════════════════════════════════════════
local npcList = {
    {
        model     = "s_m_y_valet_01",
        coords    = vector3(-1008.297, -2691.126, 13.989),
        heading   = 155.183,
        scenario  = "WORLD_HUMAN_CLIPBOARD",
        name      = "Rick Tran",
        subtitle  = "Chào mừng đến với Los Santos. Mới chân ướt chân ráo tới đây hả? Muốn đi lại thì phải có phương tiện chớ. Los Santos không có ai bưng xe tới tận nơi đâu. Có chỗ thuê ngay góc kia kìa, xe cũ, chạy ổn, giá rẻ á. Lại đó mà thuê.",
        soundUrl  = "https://files.catbox.moe/6cclc5.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 18
    },
    {
        model     = "a_m_y_eastsa_02",
        coords    = vector3(32.626, -1345.646, 29.497),
        heading   = 167.47,
        scenario  = "WORLD_HUMAN_STAND_IMPATIENT",
        name      = "Johnny Le",
        subtitle  = "Mới vô mà chưa có gì trong người luôn hả? Gì cũng thiếu là không sống nổi đâu nha. Ghé vào quầy, mua nước, mua đồ ăn với cái điện thoại cho có liên lạc. Đừng để xỉu giữa đường nha bro.",
        soundUrl  = "https://files.catbox.moe/ai2r5g.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 16
    },
    {
        model     = "a_m_y_downtown_01",
        coords    = vector3(-268.452, -957.056, 31.223),
        heading   = 204.342,
        scenario  = "WORLD_HUMAN_AA_COFFEE",
        name      = "Jonathan Smith",
        subtitle  = "Không có tiền thì làm ăn gì được, lo mà kiếm cái job đi. Thành phố này không nuôi ai rảnh đâu. Mở bảng đồ lên, đến từng chỗ làm trong thành phố mà đi xin việc. Làm chăm chỉ rồi từ từ cũng có nhà có xe, hiểu không?",
        soundUrl  = "https://files.catbox.moe/ogsdrk.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 16
    },
    {
        model     = "g_m_m_armgoon_01",
        coords    = vector3(-43.325, -1231.502, 29.335),
        heading   = 265.494,
        scenario  = "WORLD_HUMAN_DRUG_DEALER",
        name      = "Smoke",
        subtitle  = "Nghe này, thành phố này không sạch như mày tưởng. Có hàng, có lãnh thổ, có luật ngầm. Mày đi lạc vào hood tụi nó, mặc sai màu, thở sai chỗ là xác định. Đừng hỏi tao ai bán gì. Nếu mày quan sát kỹ, thì mày sẽ thấy tụi nó bán hàng cấm ở đường phố. Mày thích kiếm tiền nhiều thì thử xem. ",
        soundUrl  = "https://files.catbox.moe/u54205.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 26
    },
    {
        model     = "s_m_y_cop_01",
        coords    = vector3(427.419, -974.345, 30.709),
        heading   = 83.91,
        scenario  = "WORLD_HUMAN_COP_IDLES",
        name      = "Officer Nobert",
        subtitle  = "Los Santos không phải chỗ để muốn làm gì thì làm. Bị phạt thì đến đây đóng. Mất xe thì báo. Bị đe dọa thì trình. Bọn tôi không quan tâm nghèo hay giàu. Sai là xử. ",
        soundUrl  = "https://files.catbox.moe/c8itw4.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 15
    },
    {
        model     = "s_f_y_scrubs_01",
        coords    = vector3(337.377, -1402.766, 32.509),
        heading   = 46.827,
        scenario  = "WORLD_HUMAN_HANG_OUT_STREET",
        name      = "Nurse Nancy",
        subtitle  = "Mạng sống không phải để đùa. Té xe, bị bắn, tai nạn, phải gọi cấp cứu. Ở đây có bán bảo hiểm lần sau đi khám, hoặc chữa bệnh sẽ rẻ hơn nhiều đấy. Bây giờ vào trong đó mua đi.",
        soundUrl  = "https://files.catbox.moe/boewfs.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 16
    },
    {
        model     = "a_m_y_musclbeac_01",
        coords    = vector3(-1196.093, -1568.021, 4.620),
        heading   = 125.475,
        scenario  = "WORLD_HUMAN_MUSCLE_FLEX",
        name      = "Coach D",
        subtitle  = "Nhìn ốm yếu vậy ai nể? Vô gym tập đi, cho khỏe người với lại tăng lực. Ở đây đánh tay không phải cho vui đâu. Mạnh thì sống, yếu thì ăn hành. Tập càng nhiều, đấm càng đau, khỏi nói nhiều.",
        soundUrl  = "https://files.catbox.moe/otudnb.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 16
    },
    {
        model     = "a_f_y_business_01",
        coords    = vector3(-266.034, -696.717, 33.555),
        heading   = 9.051,
        scenario  = "WORLD_HUMAN_CLIPBOARD",
        name      = "Miss Kim",
        subtitle  = "Chào bạn, để điều khiển phương tiện hợp pháp tại Los Santos, bạn cần thi bằng lái tại đây. Hãy di chuyển đến góc bên phải để tiến hành thi bằng lái. Ngoài ra, bạn nên đăng ký thẻ ID để xác minh danh tính khi cần thiết. Điều này bắt buộc theo luật thành phố.",
        soundUrl  = "https://files.catbox.moe/tvdi5l.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 16
    },
    {
        model     = "a_m_y_business_03",
        coords    = vector3(-118.153, -607.231, 36.280),
        heading   = 247.197,
        scenario  = "WORLD_HUMAN_STAND_MOBILE_UPRIGHT",
        name      = "Jordan Blake",
        subtitle  = "Los Santos là nơi đầy cơ hội, nếu bạn biết nắm bắt. Bạn có thể đầu tư vào đây hoặc mở doanh nghiệp hợp pháp. Tuy nhiên, hãy cân nhắc kỹ lưỡng và tìm hiểu thông tin trước khi quyết định. Đầu tư luôn đi kèm rủi ro. ",
        soundUrl  = "https://files.catbox.moe/onaztw.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 15
    },
    {
        model     = "a_m_y_busicas_01",
        coords    = vector3(-54.802, -1088.593, 26.422),
        heading   = 162.174,
        scenario  = "WORLD_HUMAN_AA_SMOKE",
        name      = "Ray Carter",
        subtitle  = "Nếu bạn đã có một khoản tài chính ổn định, hãy cân nhắc sở hữu phương tiện cá nhân. Tại showroom, bạn có thể chọn các dòng xe phù hợp với nhu cầu và ngân sách. Đừng quên đăng ký biển số và mua bảo hiểm để tránh rắc rối về sau.",
        soundUrl  = "https://audio.jukehost.co.uk/DxVqhVPtPvbdoJG9ctd8e2B3eCOWQ6dx",
        offsetX   = 0.2,
        subtitleSpeed = 15,
        action    = "open_vehicle_shop"
    },
    {
        model     = "s_m_m_security_01",
        coords    = vector3(215.790, -810.331, 30.723),
        heading   = 244.064,
        scenario  = "WORLD_HUMAN_GUARD_STAND",
        name      = "Frank Johnson",
        subtitle  = "Việc đậu xe đúng nơi quy định là bắt buộc tại Los Santos. Bạn nên sử dụng các bãi đậu xe công cộng hoặc garage nhà riêng để giữ an toàn cho phương tiện. Xe đậu sai vị trí sẽ bị kéo về bãi tạm giữ, kèm theo phí chuộc không hề nhỏ.",
        soundUrl  = "https://files.catbox.moe/eqk4a6.mp3",
        offsetX   = 0.2,
        subtitleSpeed = 17
    },

    -- NPC Shop Nam 
    {
        model     = "a_m_y_vinewood_02",
        coords    = vector3(-780.46, -589.52, 30.13),
        heading   = 182.296,
        scenario  = "WORLD_HUMAN_STAND_IMPATIENT",
        name      = "Tony",
        subtitle  = "Chào anh! hôm nay anh muốn mua gì?",
        soundUrl  = "https://audio.jukehost.co.uk/5KdzwoBQHUDo7FQvLZUQQWEQ2yBbsuCf",
        action    = "shop_clothing_male",
        subtitleSpeed = 24
    },

    -- NPC Shop Nữ
    {
        model     = "a_f_y_bevhills_01",
        coords    = vector3(-772.02, -590.84, 30.13),
        heading   = 171.526,
        scenario  = "WORLD_HUMAN_STAND_MOBILE",
        name      = "Linda",
        subtitle  = "Chào chị yêu! Hôm nay tụi em mới về vài mẫu cực xinh luôn á~",
        soundUrl  = "https://audio.jukehost.co.uk/5BQ0Hdvo2gqGtwtLGVyKrlg00K8kSZ0z",
        action    = "shop_clothing_female",
        subtitleSpeed = 24
    },
    -- NPC Shop Nam Luxury
    {
        model     = "a_m_y_vinewood_02",
        coords    = vector3(-782.15, -573.03, 30.11),
        heading   = 319.724,
        scenario  = "WORLD_HUMAN_STAND_IMPATIENT",
        name      = "Tony",
        subtitle  = "Chào anh! hôm nay anh muốn mua gì?",
        soundUrl  = "https://audio.jukehost.co.uk/5KdzwoBQHUDo7FQvLZUQQWEQ2yBbsuCf",
        action    = "shop_clothing_male_luxury",
        subtitleSpeed = 24
    },

    -- NPC Shop Nữ Luxury
    {
        model     = "a_f_y_bevhills_01",
        coords    = vector3(-786.18, -574.24, 30.1),
        heading   = 60.771,
        scenario  = "WORLD_HUMAN_STAND_MOBILE",
        name      = "Linda",
        subtitle  = "Chào chị yêu! Hôm nay tụi em mới về vài mẫu cực xinh luôn á~",
        soundUrl  = "https://audio.jukehost.co.uk/5BQ0Hdvo2gqGtwtLGVyKrlg00K8kSZ0z",
        action    = "shop_clothing_female_luxury",
        subtitleSpeed = 24
    }
}


-- ╔═ SUBTITLE CONFIG ════════════════════════════════════════════════
local subtitleSpeed    = 30
local subtitleHold     = 5000
local charWidth        = 0.01
local marginX          = 0.05
local lineSpacing      = 0.03
local subtitleNpcOffset = 0 -- lưu offsetX riêng cho từng NPC
local subtitleCurrentSpeed = 30 -- mặc định nếu NPC không có

local subtitleActive   = false
local subtitleText     = ""
local subtitleTimer    = 0
local subtitleStartX   = 0.5
local wrapMaxChars     = math.floor((1.0 - 2 * marginX) / charWidth)

-- ╔═ NPC Shop ════════════════════════════════════════════════
local npcActions = {}

function RegisterNpcAction(actionName, callback)
    npcActions[actionName] = callback
end

-- ╔═ SPAWN NHIỀU NPC ════════════════════════════════════════════════
local spawnedNpcs = {}
CreateThread(function()
    for _, npc in ipairs(npcList) do
        local hash = GetHashKey(npc.model)
        RequestModel(hash)
        while not HasModelLoaded(hash) do Wait(1) end

        local ped = CreatePed(4, hash, npc.coords.x, npc.coords.y, npc.coords.z - 1.0, npc.heading or 0.0, false, true)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        npc.ped = ped
        npc.isTalking = false
        table.insert(spawnedNpcs, npc)
    end
end)

-- ╔═ VẼ 3D TEXT ═════════════════════════════════════════════════════
function Draw3DText(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if not onScreen then return end

    SetTextScale(0.35, 0.35)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextOutline()
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(_x, _y)
end

-- ╔═ TEXT WRAP FUNCTION ═════════════════════════════════════════════
local function WrapText(str, maxChars)
    local lines, line = {}, ""
    for word in str:gmatch("%S+") do
        if #line == 0 then line = word
        elseif #line + #word + 1 <= maxChars then line = line .. " " .. word
        else table.insert(lines, line); line = word end
    end
    if #line > 0 then table.insert(lines, line) end
    return lines
end

-- ╔═ DRAW MULTILINE SUBTITLE ════════════════════════════════════════
local function DrawSubtitleLines(lines, startX, baseY)
    for i, txt in ipairs(lines) do
        SetTextFont(0) -- ✅ Thử font 4 (hoặc 7 nếu vẫn lỗi)
        SetTextScale(0.35, 0.35)
        SetTextCentre(false)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(2, 2, 0, 0, 0)
        SetTextEdge(1, 0, 0, 0, 205)
        BeginTextCommandDisplayText("STRING")
        AddTextComponentSubstringPlayerName("<font face='Roboto'>"..txt.."</font>")
        EndTextCommandDisplayText(startX + subtitleNpcOffset, baseY + (i - 1) * lineSpacing)
    end
end

-- ╔═ MAIN LOOP: VẼ NPC & PHÁT ÂM THANH ══════════════════════════════
CreateThread(function()
    local lastTick = GetGameTimer()
    while true do
        local Sleep = 5000
        local now = GetGameTimer()
        local dt = now - lastTick
        lastTick = now

        -- VẼ SUBTITLE
        -- if subtitleActive then
        --     subtitleTimer = subtitleTimer + dt
        --     local totalChars = #subtitleText
        --     local fullTime = (totalChars / subtitleCurrentSpeed) * 1000
        --     local revealLen = math.floor(math.min(subtitleTimer, fullTime) / 1000 * subtitleCurrentSpeed)
        --     local revealed = subtitleText:sub(1, revealLen)

        --     local fullLines = WrapText(subtitleText, wrapMaxChars)
        --     local maxLen = 0 for _, l in ipairs(fullLines) do maxLen = math.max(maxLen, #l) end
        --     subtitleStartX = 0.5 - (maxLen * charWidth) / 2

        --     local displayLines = WrapText(revealed, wrapMaxChars)
        --     DrawSubtitleLines(displayLines, subtitleStartX, 0.85)

        --     if subtitleTimer > fullTime + subtitleHold then subtitleActive = false end
        -- end

        -- VẼ 3D TEXT VÀ TƯƠNG TÁC
        for _, npc in ipairs(spawnedNpcs) do
            if npc.ped and DoesEntityExist(npc.ped) then
                Sleep = 1
                local playerPed = PlayerPedId()
                local pCoords   = GetEntityCoords(playerPed)
                local nCoords   = GetEntityCoords(npc.ped)

                -- Hiển thị [E] Talk khi gần và NPC không đang nói
                if #(pCoords - nCoords) < 5.0 and not npc.isTalking then
                    Draw3DText(nCoords.x, nCoords.y, nCoords.z + 0.9, "[~g~E~s~] Talk")
                end

                -- Bắt phím E tương tác khi gần và NPC không đang nói
                if #(pCoords - nCoords) < 2.0 
                   and IsControlJustReleased(0, 38) 
                   and not npc.isTalking then

                    if npc.name == 'Nurse Nancy' then
                        if GetResourceState('vTutorial'):find("start") ~= nil and  not exports.vTutorial:CheckPlayerTask('kd7') then
                            exports.vTutorial:SetPlayerTask('kd7', true)
                            TriggerEvent('vTutorial:client:StartTutorial')
                        end
                    end

                    npc.isTalking = true  -- Đánh dấu đang nói

                    -- Tính thời gian hiển thị subtitle
                    local subtitleText = npc.subtitle or ""
                    local speed        = npc.subtitleSpeed or 30
                    local duration     = math.floor((#subtitleText / speed) * 1000 + 1000)

                    -- Phát scenario hoặc animation
                    if npc.scenario then
                        TaskStartScenarioInPlace(npc.ped, npc.scenario, 0, true)
                    elseif npc.animDict and npc.animName then
                        RequestAnimDict(npc.animDict)
                        while not HasAnimDictLoaded(npc.animDict) do Wait(0) end
                        TaskPlayAnim(npc.ped, npc.animDict, npc.animName, 8.0, -8.0, -1, 1, 0, false, false, false)
                    end

                    -- Facial animation để NPC “mở miệng”
                    PlayFacialAnim(npc.ped, "mic_chatter", "facials@gen_male@variations@normal")

                    -- Xử lý âm thanh
                    local soundId = "npc_" .. tostring(nCoords)
                    if exports.xsound and exports.xsound:soundExists(soundId) then
                        exports.xsound:Destroy(soundId)
                    end
                    exports.xsound:PlayUrlPos(soundId, npc.soundUrl, 0.5, nCoords)
                    exports.xsound:Distance(soundId, 15.0)

                    -- Hiển thị subtitle qua NUI
                    SendNUIMessage({
                        action = "showSubtitle",
                        text   = ("%s: %s"):format(npc.name or "NPC", subtitleText),
                        speed  = speed,
                        hold   = duration
                    })

                    -- Thread con để reset sau khi xong
                    CreateThread(function()
                        Wait(duration)
                        ClearPedTasks(npc.ped)
                        ClearFacialIdleAnimOverride(npc.ped)
                        SendNUIMessage({ action = "hideSubtitle" })
                        npc.isTalking = false  -- Cho phép tương tác lại

                        
                        if npc.action and npcActions[npc.action] then
                            npcActions[npc.action]() -- gọi hàm tương ứng đã đăng ký
                        end
                    end)
                end
            end
        end
        Wait(Sleep)
    end
end)

RegisterNpcAction("open_vehicle_shop", function()
    -- Gửi lệnh đến server mở UI
    TriggerServerEvent("d3x_vehicleshop:RequestVehicleData")
end)

-- Shop quần áo NAM (thường)
RegisterNpcAction("shop_clothing_male", function()
    TriggerEvent("tom_clothes:openShop", "male")
end)

-- Shop quần áo NỮ (thường)
RegisterNpcAction("shop_clothing_female", function()
    TriggerEvent("tom_clothes:openShop", "female")
end)

-- Shop quần áo NAM Luxury
RegisterNpcAction("shop_clothing_male_luxury", function()
    TriggerEvent("tom_clothes:openLuxuryShop", "male")
end)

-- Shop quần áo NỮ Luxury
RegisterNpcAction("shop_clothing_female_luxury", function()
    TriggerEvent("tom_clothes:openLuxuryShop", "female")
end)


exports("RegisterNpcAction", RegisterNpcAction)