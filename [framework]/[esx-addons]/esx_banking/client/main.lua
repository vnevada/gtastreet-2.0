local BANK = {
    Data = {}
}

local activeBlips, bankPoints, atmPoints, markerPoints = {}, {}, {}, {}
local playerLoaded, uiActive, inMenu = false, false, false
local bankAnchorId = nil

-- ===== ATM via props (ox_target localEntity + IndicatorDot) =====
local ATM_MODELS = {
    `prop_atm_01`, `prop_atm_02`, `prop_atm_03`, `prop_fleeca_atm`,
}

local function _isAtmModel(hash)
    for i = 1, #ATM_MODELS do
        if hash == ATM_MODELS[i] then return true end
    end
    return false
end

local _atmTargets = {}  -- [ent] = { dotId="...", added=true }

local function _addAtmTarget(ent)
    if _atmTargets[ent] or not DoesEntityExist(ent) then return end

    -- 1) Target gắn trực tiếp vào entity
    exports.ox_target:addLocalEntity(ent, {
        {
            name     = ("atm:%d:open"):format(ent),
            icon     = "fa-solid fa-building-columns",
            label    = "Truy cập ATM",
            distance = 2.2,
            onSelect = function()
                if BANK and BANK.HandleUi then
                    BANK:HandleUi(true, true) -- atm = true
                end
            end
        }
    })

    -- 2) IndicatorDot đặt phía trước máy cho dễ thấy
    local pos = GetEntityCoords(ent)
    local fwd = GetEntityForwardVector(ent)
    local dotPos = vec3(pos.x + fwd.x * 0.45, pos.y + fwd.y * 0.45, pos.z + 0.90)
    local dotId  = ("atm_dot_%d"):format(ent)
    exports.ox_target:RemoveIndicatorDot(dotId)
    exports.ox_target:AddIndicatorDot(dotId, dotPos, { distance = 3.0, zOffset = 0.0 })

    _atmTargets[ent] = { dotId = dotId, added = true }
end

local function _removeAtmTarget(ent)
    local rec = _atmTargets[ent]
    if not rec then return end
    if rec.dotId then pcall(function() exports.ox_target:RemoveIndicatorDot(rec.dotId) end) end
    pcall(function() exports.ox_target:removeLocalEntity(ent) end)
    _atmTargets[ent] = nil
end

-- quét pool và sync target ATM
local function _syncAtmTargets()
    local pool = GetGamePool('CObject')
    local seen = {}

    for i = 1, #pool do
        local ent = pool[i]
        if DoesEntityExist(ent) and _isAtmModel(GetEntityModel(ent)) then
            seen[ent] = true
            if not _atmTargets[ent] then _addAtmTarget(ent) end
        end
    end

    for ent, _ in pairs(_atmTargets) do
        if (not DoesEntityExist(ent)) or (not seen[ent]) or (not _isAtmModel(GetEntityModel(ent))) then
            _removeAtmTarget(ent)
        end
    end
end

-- dọn ATM khi resource dừng
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for ent, _ in pairs(_atmTargets) do _removeAtmTarget(ent) end
end)


--Functions
    -- General data collecting thread
    function BANK:Thread()
        self:CreateBlips()
        local data = self.Data
        data.ped = PlayerPedId()
        data.coord = GetEntityCoords(data.Ped)
        playerLoaded = true

        CreateThread(function ()
            while playerLoaded do
                -- Nên lấy ped trước rồi mới lấy coord
                data.ped   = PlayerPedId()
                data.coord = GetEntityCoords(data.ped)

                -- ATM dùng props: bỏ atmPoints
                bankPoints, markerPoints = {}, {}

                if (IsPedOnFoot(data.ped) and not ESX.PlayerData.dead) and not inMenu then
                    -- ===== ATM: theo props (entity) =====
                    -- Gắn ox_target cho tất cả cây ATM gần bạn (đã định nghĩa _syncAtmTargets() ở phần helpers)
                    _syncAtmTargets()

                    -- ===== BANK COUNTER: theo toạ độ như cũ =====
                    for i = 1, #Config.Banks do
                        local bankDistance = #(data.coord - Config.Banks[i].Position.xyz)
                        if bankDistance <= 0.7 then
                            bankPoints[#bankPoints+1] = Config.Banks[i].Position.xyz
                        end
                        if Config.ShowMarker and bankDistance <= (Config.DrawMarker or 10) then
                            markerPoints[#markerPoints+1] = Config.Banks[i].Position.xyz
                        end
                    end
                end

                -- Bank counter: dùng TextUi (ox_target dot+zone) như bạn đã chuyển
                if next(bankPoints) and not uiActive then
                    self:TextUi(true)                    -- mở UI nhắc tương tác cho quầy
                end

                -- KHÔNG gọi TextUi cho ATM nữa (ATM mở trực tiếp từ addLocalEntity)
                -- if next(atmPoints) and not uiActive then
                --     self:TextUi(true, true)
                -- end

                -- Khi rời quầy thì tắt TextUi
                if not next(bankPoints) and uiActive then
                    self:TextUi(false)
                end

                Wait(1000)
            end
        end)

        if not Config.ShowMarker then return end

        CreateThread(function()
            local wait = 1000
            while playerLoaded do
                if next(markerPoints) then
                    for i = 1, #markerPoints do
                        DrawMarker(20, markerPoints[i].x, markerPoints[i].y, markerPoints[i].z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.2, 187, 255, 0, 255, false, true, 2, false, nil, nil, false)
                    end
                    wait = 0
                end
                Wait(wait)
            end
        end)
    end

    -- Handle text ui / Keypress
    function BANK:TextUi(state)
        uiActive = state

        -- Tắt UI/interaction -> gỡ dot/zone nếu có
        if not state then
            if bankAnchorId then
                exports.ox_target:removeZone(bankAnchorId)
                bankAnchorId = nil
            end
            return
        end

        -- Xác định toạ độ quầy ngân hàng gần nhất
        local pos = nil
        if bankPoints and bankPoints[1] then
            pos = bankPoints[1]
        end
        if not pos then return end

        -- Gỡ zone cũ để tránh trùng
        if bankAnchorId then
            exports.ox_target:removeZone(bankAnchorId)
            bankAnchorId = nil
        end

        -- Prompt hiển thị
        local promptText = "Truy cập ngân hàng"

        -- Tạo zone ở quầy
        bankAnchorId = exports.ox_target:addSphereZone({
            coords      = pos,
            radius      = 2.0,
            debug       = false,
            drawSprite  = false,
            showRadius  = false,
            zOffset     = 0.9,
            options     = {
                {
                    name     = "bank:open",
                    icon     = "fa-solid fa-building-columns",
                    label    = promptText,
                    distance = 2.5,
                    onSelect = function()
                        self:HandleUi(true, false) -- false = không phải ATM
                        self:TextUi(false)
                    end
                }
            }
        })
    end


    -- Create Blips
    function BANK:CreateBlips()
        local tmpActiveBlips = {}
        for i = 1, #Config.Banks do
            if type(Config.Banks[i].Blip) == 'table' and Config.Banks[i].Blip.Enabled then
                local position = Config.Banks[i].Position
                local bInfo = Config.Banks[i].Blip
                local blip = AddBlipForCoord(position.x, position.y, position.z)
                SetBlipSprite(blip, bInfo.Sprite)
                SetBlipScale(blip, bInfo.Scale)
                SetBlipColour(blip, bInfo.Color)
                SetBlipAsShortRange(blip, true)
                BeginTextCommandSetBlipName('STRING')
                AddTextComponentSubstringPlayerName(bInfo.Label)
                EndTextCommandSetBlipName(blip)
                tmpActiveBlips[#tmpActiveBlips + 1] = blip
            end
        end

        activeBlips = tmpActiveBlips
    end

    -- Remove blips
    function BANK:RemoveBlips()
        for i = 1, #activeBlips do
            if DoesBlipExist(activeBlips[i]) then
                RemoveBlip(activeBlips[i])
            end
        end
        activeBlips = {}
    end

    -- Open / Close ui
    function BANK:HandleUi(state, atm)
        atm = atm or false
        SetNuiFocus(state, state)
        inMenu = state
        ClearPedTasks(PlayerPedId())
        if not state then
            SendNUIMessage({
                showMenu = false
            })
            return
        end
        ESX.TriggerServerCallback('esx_banking:getPlayerData', function(data)
            SendNUIMessage({
                showMenu = true,
                openATM = atm,
                datas = {
                    your_money_panel = {
                        accountsData = {{
                            name = "cash",
                            amount = data.money
                        }, {
                            name = "bank",
                            amount = data.bankMoney
                        }}
                    },
                    bankCardData = {
                        bankName = TranslateCap('bank_name'),
                        cardNumber = "2232 2222 2222 2222",
                        createdDate = "08/08",
                        name = data.playerName
                    },
                    transactionsData = data.transactionHistory
                }
            })
        end)
    end

    function BANK:LoadNpc(index, netID)
        CreateThread(function()
            while not NetworkDoesEntityExistWithNetworkId(netID) do
                Wait(200)
            end
            local npc = NetworkGetEntityFromNetworkId(netID)
            TaskStartScenarioInPlace(npc, Config.Peds[index].Scenario, 0, true)
            SetEntityProofs(npc, true, true, true, true, true, true, true, true)
            SetBlockingOfNonTemporaryEvents(npc, true)
            FreezeEntityPosition(npc, true)
            SetPedCanRagdollFromPlayerImpact(npc, false)
            SetPedCanRagdoll(npc, false)
            SetEntityAsMissionEntity(npc, true, true)
            SetEntityDynamic(npc, false)
        end)
    end

-- Events
RegisterNetEvent('esx_banking:closebanking', function()
    BANK:HandleUi(false)
end)

RegisterNetEvent('esx_banking:pedHandler', function(netIdTable)
    for i = 1, #netIdTable do
        BANK:LoadNpc(i, netIdTable[i])
    end
end)

RegisterNetEvent('esx_banking:updateMoneyInUI', function(doingType, bankMoney, money)
    SendNUIMessage({
        updateData = true,
        data = {
            type = doingType,
            bankMoney = bankMoney,
            money = money
        }
    })
end)

-- Handlers
    -- Resource starting
    AddEventHandler('onResourceStart', function(resource)
        if resource ~= GetCurrentResourceName() then return end
        BANK:Thread()
    end)

    -- Enable the script on player loaded 
    RegisterNetEvent('esx:playerLoaded', function()
        BANK:Thread()
    end)

    -- Disable the script on player logout
    RegisterNetEvent('esx:onPlayerLogout', function()
        playerLoaded = false
    end)

    -- Resource stopping
    AddEventHandler('onResourceStop', function(resource)
        if resource ~= GetCurrentResourceName() then return end
        BANK:RemoveBlips()
        if uiActive then BANK:TextUi(false) end
    end)

    RegisterNetEvent('esx:onPlayerDeath', function() BANK:TextUi(false) end)

-- Nui Callbacks
RegisterNUICallback('close', function(data, cb)
    BANK:HandleUi(false)
    cb('ok')
end)

RegisterNUICallback('clickButton', function(data, cb)
    if not data or not inMenu then
        return cb('ok')
    end

    TriggerServerEvent("esx_banking:doingType", data)
    cb('ok')
end)

RegisterNUICallback('checkPincode', function(data, cb)
    if not data or not inMenu then
        return cb('ok')
    end

    ESX.TriggerServerCallback("esx_banking:checkPincode", function(pincode)
        if pincode then
            cb({
                success = true
            })
            ESX.ShowNotification(TranslateCap('pincode_found'), "success")

        else
            cb({
                error = true
            })
            ESX.ShowNotification(TranslateCap('pincode_not_found'), "error")
        end
    end, data)
end)
