-- =========================================
-- client.lua (ox_target version) - exchange machine
-- =========================================
local DEBUG = true

-- ============== CONFIG ==============
local Config = {
    Machines = {
        {
            model  = 'ch_prop_casino_slot_06a',
            coords = vector4(489.94, -1530.31, 29.27, 316.2),
            heading = 90.0,
            anchorOffset = vector3(0.0, -0.25, 1.0),
            label = 'Đổi Cash ⇄ Chip',
            prompt = 'Mở máy đổi chip',
            radius = 1.75
        }
    }
}

-- ============== STATE ==============
local spawnedMachines = {}   -- [entity] = true
local machineList = {}       -- { {ent=entity, cfg=cfg}, ... } dùng cho check khoảng cách khi nhấn G
local isOpen = false

local function dbg(...)
    if not DEBUG then return end
    print("[exchange]", ...)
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
    SendNUIMessage({ action = 'show' })
end

local function CloseExchange()
    if not isOpen then return end
    isOpen = false
    dbg("CloseExchange()")
    SendNUIMessage({ action = 'hide' })
    SetNuiFocus(false, false)
end

RegisterNUICallback('close', function(_, cb)
    dbg("NUICallback close")
    CloseExchange()
    if cb then cb('ok') end
end)

CreateThread(function()
    while true do
        if isOpen and IsControlJustPressed(0, 200) then -- ESC
            CloseExchange()
        end
        Wait(0)
    end
end)

-- ============== SPAWN MACHINE + TARGET ==============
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

    SetEntityInvincible(obj, true)
    SetEntityCanBeDamaged(obj, false)
    FreezeEntityPosition(obj, true)
    PlaceObjectOnGroundProperly(obj)
    SetModelAsNoLongerNeeded(hash)

    spawnedMachines[obj] = true
    machineList[#machineList+1] = { ent = obj, cfg = cfg }

    dbg("Spawned machine entity:", obj)

    -- === OX_TARGET DOT + ZONE ===
    local idBase = ("exchange_%d"):format(obj)

    -- Dot hiển thị
    exports.ox_target:AddIndicatorDot(idBase, GetEntityCoords(obj) + (cfg.anchorOffset or vector3(0.0, 0.0, 1.0)), {
        distance = 3.0,
        zOffset  = 0.55,
    })

    -- Zone để eye bám
    exports.ox_target:addSphereZone({
        coords      = GetEntityCoords(obj),
        radius      = cfg.radius or 1.75,
        debug       = false,
        drawSprite  = false,
        showRadius  = false,
        zOffset     = 0.55,
        options     = {
            {
                name     = idBase .. ":open",
                icon     = "fa-solid fa-coins",
                label    = cfg.label or 'Đổi Cash ⇄ Chip',
                distance = 2.5,
                onSelect = function()
                    dbg("onSelect -> OpenExchange()")
                    OpenExchange()
                end
            }
        }
    })

    return obj
end

-- ============== BLIP: Hi-Man Bar LS ==============
CreateThread(function()
    local blip = AddBlipForCoord(489.94, -1530.31, 29.27)
    SetBlipSprite(blip, 93)
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, 0.7)
    SetBlipColour(blip, 48)
    SetBlipAsShortRange(blip, true)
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

-- Callback exchange
RegisterNUICallback('exchange', function(data, cb)
    TriggerServerEvent('tom_exchange:serverExchangeEvent', data)
    cb({ ok = true, message = 'Đã gửi yêu cầu quy đổi...' })
end)

RegisterNetEvent('tom_exchange:result', function(res)
    SendNUIMessage({ action = 'notify', payload = res })
end)
