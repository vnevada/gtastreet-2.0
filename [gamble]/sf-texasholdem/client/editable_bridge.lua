Citizen.CreateThread(function()
    -- ƯU TIÊN tom_interaction nếu đang chạy
    local tiState = GetResourceState("tom_interaction")
    if tiState == "started" or tiState == "starting" then
        -- Dùng cơ chế E-anchor (không cần target raycast)
        -- ensureAnchorForTable / EnsureTcpDetectionThread là các hàm mình đã thêm ở trên
        EnsureTcpDetectionThread()
        return
    end

    -- Giữ nguyên các target khác làm fallback
    if GetResourceState("ox_target") ~= "missing" then
        exports['ox_target']:addModel(TxhModels, {
            {
                name = 'useTexas',
                icon = 'fa-solid fa-coins',
                label = _L("use_table"),
                onSelect = function(resp)
                    TriggerEvent("sf-txh:onUse", resp.entity)
                end,
                canInteract = function(entity)
                    return GetTxhId({ coords = GetEntityCoords(entity), model = GetEntityModel(entity) }) ~= nil
                end
            },
        })

    elseif GetResourceState("qtarget") ~= "missing" then
        exports['qtarget']:AddTargetModel(TxhModels, {
            options = {
                {
                    name = 'useTexas',
                    icon = 'fa-solid fa-coins',
                    label = _L("use_table"),
                    action = function(resp)
                        TriggerEvent("sf-txh:onUse", type(resp) == "number" and resp or resp.entity)
                    end,
                    canInteract = function(entity)
                        return GetTxhId({ coords = GetEntityCoords(entity), model = GetEntityModel(entity) }) ~= nil
                    end
                }
            },
            distance = 2.0
        })

    elseif GetResourceState("qb-target") ~= "missing" then
        exports['qb-target']:AddTargetModel(TxhModels, {
            options = {
                {
                    name = 'useTexas',
                    icon = 'fa-solid fa-coins',
                    label = _L("use_table"),
                    action = function(resp)
                        TriggerEvent("sf-txh:onUse", type(resp) == "number" and resp or resp.entity)
                    end,
                    canInteract = function(entity)
                        return GetTxhId({ coords = GetEntityCoords(entity), model = GetEntityModel(entity) }) ~= nil
                    end
                }
            },
            distance = 2.0
        })

    else
        -- Không có target nào: fallback phím E kiểu cũ hoặc E-anchor tự quét
        RegisterKeys()
        EnsureTcpDetectionThread()
    end
end)


local detectedTables = {}
local closestIndex = -1
local closestDist = 99999
local input = string.gsub(string.format("~INPUT_%s~", string.upper(string.format("%x", joaat("+usetxh")))), "FFFFFFFF", "")

-- Giữ sẵn callback khi nhấn E vào 1 bàn (bạn gắn vào logic hiện có)
local function OnUseDetectedTable(idx)
    local entry = detectedTables[idx]
    if entry and entry.entity then
        TriggerEvent("sf-txh:onUse", entry.entity)
    end
end


-- Lưu anchor để remove khi xa/refresh
local _tableAnchors = {}  -- [index] = anchorId

local function removeAllTableAnchors()
    for idx, aId in pairs(_tableAnchors) do
        if aId then
            exports['tom_interaction']:RemoveEAnchor(aId)
        end
    end
    _tableAnchors = {}
end

local function ensureAnchorForTable(index, entry, promptText)
    if _tableAnchors[index] then return end
    _tableAnchors[index] = exports['tom_interaction']:AddEAnchorAtCoords(
        entry.coords,
        "E",
        {
            offset         = vector3(0.0, 0.0, 0.8),
            radius         = 3.0,     -- ~ phạm vi bấm E tương đương trước đây
            maxVisibleDist = 15.0,    -- xa hơn thì ẩn E
            requireLos     = false,
            prompt         = promptText or "Bấm E để tương tác",
            callback       = function()
                OnUseDetectedTable(index)
            end
        }
    )
end

function EnsureTcpDetectionThread()
    CreateThread(function()
        Citizen.Wait(500)
        RefreshObjectPool()
        local lastRefresh = GetGameTimer()

        while true do
            if (CurrentTable and CurrentTable.coords) then
                removeAllTableAnchors()
                Citizen.Wait(300)
            else
                if (GetGameTimer() - lastRefresh > 10000) then
                    RefreshObjectPool()
                    lastRefresh = GetGameTimer()
                end

                local ped = PlayerPedId()
                local p   = GetEntityCoords(ped)

                local list = detectedTables or {}
                for i, v in ipairs(list) do
                    local d = #(p - v.coords)
                    if d < 30.0 then
                        local prompt = (_L and (_L("use_txh_help", input) or _L("use_table"))) or "Bấm E để sử dụng"
                        ensureAnchorForTable(i, v, prompt) -- nhớ offset/radius như gợi ý
                    else
                        if _tableAnchors[i] then
                            exports['tom_interaction']:RemoveEAnchor(_tableAnchors[i])
                            _tableAnchors[i] = nil
                        end
                    end
                end

                -- dọn anchor mồ côi
                for idx, aId in pairs(_tableAnchors) do
                    if not list[idx] then
                        exports['tom_interaction']:RemoveEAnchor(aId)
                        _tableAnchors[idx] = nil
                    end
                end

                Citizen.Wait(400)
            end
        end
    end)
end




function RefreshObjectPool()
    detectedTables = {}
    local models = {}
    for k, v in pairs(TxhModels) do
        models[v] = true
    end
    local objects = GetGamePool("CObject")
    for k, v in ipairs(objects) do
        if(models[GetEntityModel(v)]) then
            table.insert(detectedTables, { coords = GetEntityCoords(v), entity = v })
        end
        if(k % 50 == 0) then
            Citizen.Wait(0)
        end
    end
end

function RegisterKeys()
    RegisterKeyMapping('+usetxh', "Use poker", 'keyboard', "E")
    RegisterCommand('+usetxh', function()

    end, false)
    RegisterCommand('-usetxh', function()
        if(closestIndex ~= -1 and closestDist < 3.0 and detectedTables[closestIndex]) then
            TriggerEvent("sf-txh:onUse", detectedTables[closestIndex].entity)
        end
    end, false)
end