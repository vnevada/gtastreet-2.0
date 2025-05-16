Citizen.CreateThread(function()
    if(GetResourceState("ox_target") ~= "missing") then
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
    elseif(GetResourceState("qtarget") ~= "missing") then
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
    elseif(GetResourceState("qb-target") ~= "missing") then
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
        RegisterKeys()
        EnsureTcpDetectionThread()
    end
end)

local detectedTables = {}
local closestIndex = -1
local closestDist = 99999
local input = string.gsub(string.format("~INPUT_%s~", string.upper(string.format("%x", joaat("+usetxh")))), "FFFFFFFF", "")

function Draw3DText(coords, text)
    SetTextColour(217, 103, 74, 255)
    SetTextScale(0.0, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+1, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()

end

function EnsureTcpDetectionThread()
    Citizen.Wait(500)
    local lastRefresh = 0
    local waitTime = 1000
    local playerCoords = GetEntityCoords(PlayerPedId())
    local dist = 99999
    while true do
        waitTime = 1000
        closestIndex = -1
        closestDist = 99999
        playerCoords = GetEntityCoords(PlayerPedId())
        if(CurrentTable.coords) then
            goto continue
        end
        if(GetGameTimer() - lastRefresh > 10000) then
            RefreshObjectPool()
            lastRefresh = GetGameTimer()
        end
        for k, v in ipairs(detectedTables) do
            dist = #(playerCoords - v.coords)
            if(dist < closestDist) then
                closestDist = dist
                closestIndex = k
                if(closestDist < 5.0) then
                    waitTime = 5
                    Draw3DText(v.coords, '~w~Bam ~b~[E]~w~ de ngoi vao ban')
                else
                    waitTime = 75
                end
            end
        end
        ::continue::
        Citizen.Wait(waitTime)
    end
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