local Cooldown = false
local lastGunshotAlertAt = 0
local lastGunshotCoords = nil
local GUNSHOT_DISTANCE_BUCKET = 75.0 
LC = Locales[Config.Locale]

Calls = {}
Numcall = 0
Allcalls = 0
Show = false
ShowLarg = false

-----------------------
---- TriggerEvents ----
-----------------------

RegisterNetEvent("Opto_dispatch:Client:SendAlert")
AddEventHandler("Opto_dispatch:Client:SendAlert", function(title, text, coords, panic, id, color)
    Numcall = Numcall + 1
    Allcalls = Allcalls + 1

    if Numcall == Allcalls then
        SendNUIMessage({
            type = 'alert',
            title = title,
            content = text,
            numcall = Numcall,
            allcalls = Allcalls,
            panic = panic,
            id = id,
            color = color
        });

        table.insert(Calls, {
            text = text,
            coords = coords,
            title = title,
            panic = panic,
            id = id,
            color = color
        })

        if Config.Sound then
            PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", 0)
        end
    else
        Numcall = Allcalls
        SendNUIMessage({
            type = 'alert',
            title = title,
            content = text,
            panic = panic,
            numcall = Numcall,
            allcalls = Allcalls,
            id = id,
            color = color
        });

        table.insert(Calls, {
            text = text,
            coords = coords,
            title = title,
            panic = panic,
            id = id,
            color = color
        })

        if Config.Sound then
            PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", 0)
        end
    end
end)

RegisterNetEvent("Opto_dispatch:Client:SendVehRob")
AddEventHandler("Opto_dispatch:Client:SendVehRob", function(coords, model, plate, color, id)
    Numcall = Numcall + 1
    Allcalls = Allcalls + 1

    local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    local streetname = GetStreetNameFromHashKey(substreet)

    if Numcall == Allcalls then
        SendNUIMessage({
            type = 'alert',
            title = LC['Vehicle_Title'],
            content = LC['Veh_Rob_01'] ..
                model .. " plate: " .. plate .. LC['Veh_Rob_02'] .. streetname,
            numcall = Numcall,
            allcalls = Allcalls,
            color = color,
            id = id
        });

        table.insert(Calls, {
            text = LC['Veh_Rob_01'] ..
                model .. " plate: " .. plate .. LC['Veh_Rob_02'] .. streetname,
            coords = coords,
            title = LC['Vehicle_Title'],
            color = color,
            id = id
        })

        if Config.Sound then
            PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", 0)
        end
    else
        Numcall = Allcalls

        SendNUIMessage({
            type = 'alert',
            title = LC['Vehicle_Title'],
            content = LC['Veh_Rob_01'] ..
            model .. " plate: " .. plate .. LC['Veh_Rob_02'] .. streetname,
            numcall = Numcall,
            allcalls = Allcalls,
            color = color,
            id = id
        });

        table.insert(Calls, {
            text = LC['Veh_Rob_01'] ..
            model .. " plate: " .. plate .. LC['Veh_Rob_02'] .. streetname,
            coords = coords,
            title = LC['Vehicle_Title'],
            color = color,
            id = id
        })

        if Config.Sound then
            PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", 0)
        end
    end
end)

RegisterNetEvent('Opto_dispatch:Client:Cooldown')
AddEventHandler('Opto_dispatch:Client:Cooldown', function()
    Cooldown = true
    local timeRemaining = Config.ShootingCooldown
    local temp = Config.ShootingCooldown
    for i = 1, temp do
        Wait(1000)
        timeRemaining = timeRemaining - 1
    end
    Cooldown = false
end)

RegisterNUICallback('closeLarge', function()
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'openLargeDis',
        bool = false
    });
    ShowLarg = false
end)

-- Chuẩn hoá mọi kiểu coords (table/vec3/vec4) -> vector3
local function toVec3(c)
    local t = type(c)
    if t == 'vector3' then
        return c
    elseif t == 'vector4' then
        return vector3(c.x, c.y, c.z)
    elseif t == 'table' then
        local x = c.x or c[1] or 0.0
        local y = c.y or c[2] or 0.0
        local z = c.z or c[3] or 0.0
        return vector3(x, y, z)
    end
    -- fallback: trả về vị trí người chơi để tránh crash
    return GetEntityCoords(PlayerPedId())
end


-----------------------------------
------------ Threads --------------
-----------------------------------

CreateThread(function()
    while true do
        if Show and Numcall ~= 0 then
            local ply = GetEntityCoords(PlayerPedId())
            local target = toVec3(Calls[Numcall]['coords'])
            local dist = #(ply - target)

            if Config.Measurement then
                SendNUIMessage({
                    type = 'dist',
                    distance = string.format("%.2f", (dist / 1000)),
                    text = LC['Dist_tl'],
                    med = 'km'
                });
            else
                SendNUIMessage({
                    type = 'dist',
                    distance = string.format("%.2f", (dist / 1000)),
                    text = LC['Dist_tl'],
                    med = 'mi'
                });
            end
        end
        Wait(500)
    end
end)


local currentWeapon = nil
local shootingCooldown = false

AddEventHandler('ox_inventory:currentWeapon', function(data)
    if data then
        currentWeapon = data.name
        if data.name == 'WEAPON_PBGUN' or data.name == 'WEAPON_STUNGUN' or data.name == 'WEAPON_ACIDPACKAGE' or data.name == 'WEAPON_FIREEXTINGUISHER' or data.name == 'WEAPON_SNOWBALL' then
            currentWeapon = nil
        end
        -- print(('[DEBUG] Equipped weapon: %s'):format(data.name))
    else
        currentWeapon = nil
    end
end)


CreateThread(function()
    while true do
        Wait(5)

        if not Config.ShootingAlerts or not currentWeapon then
            Wait(1000)
            goto continue
        end

        local ped = PlayerPedId()
        if IsPedShooting(ped) and not shootingCooldown then
            local coords = GetEntityCoords(ped)
            local streetHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
            local streetName = GetStreetNameFromHashKey(streetHash)
            local id = GetPlayerServerId(PlayerId())
            local text = LC['Shooting_Alert'] .. " " .. streetName
            local title = LC['Shotting_Title']
            local panic = true

            for _, job in pairs(Config.Jobs) do
                TriggerServerEvent('Opto_dispatch:Server:SendAlert', job, title, text, coords, panic, id)
            end

            shootingCooldown = true
            TriggerEvent('Opto_dispatch:Client:Cooldown')

            SetTimeout(3000, function()
                shootingCooldown = false
            end)
        end

        ::continue::
    end
end)


-- AddEventHandler("CEventShockingGunshotFired", function(entities, eventEntity, args)
--     if not Config.ShootingAlerts then return end
-- 
--     -- Toạ độ phát hiện tiếng súng (từ event)
--     local Coords = vector3(args[1][1], args[1][2], args[1][3])
-- 
--     -- Debounce theo thời gian
--     local now = GetGameTimer()
--     local minGap = (Config.ShootingCooldown or 10) * 1000
--     if Cooldown or (now - lastGunshotAlertAt) < minGap then
--         return
--     end
-- 
--     -- Debounce theo khoảng cách (chặn spam nhiều event cùng chỗ)
--     if lastGunshotCoords then
--         if #(Coords - lastGunshotCoords) < (GUNSHOT_DISTANCE_BUCKET or 75.0) then
--             return
--         end
--     end
-- 
--     -- Đánh dấu trạng thái trước khi gửi để chống race
--     Cooldown = true
--     lastGunshotAlertAt = now
--     lastGunshotCoords = Coords
-- 
--     -- Gom info và gửi 1 lần
--     local nearbyPlayers = lib.getNearbyPlayers(Coords, 50, true)
--     local mycoords = GetEntityCoords(PlayerPedId())
--     local streetHash = GetStreetNameAtCoord(mycoords.x, mycoords.y, mycoords.z)
--     local streetname = GetStreetNameFromHashKey(streetHash)
--     local id = GetPlayerServerId(PlayerId())
--     local text = ('Phát hiện có tiếng súng tại %s, nghi khu vực có khoảng %s đối tượng.'):format(streetname, #nearbyPlayers)
--     local title = LC['Shotting_Title']
--     local panic = true
-- 
--     -- (Tuỳ chọn) Giới hạn job nhận alert chỉ police (tránh double gửi cho medic)
--     -- for _, job in ipairs(Config.Jobs) do  -- cũ: {'police','medic'}
--     --     if job == 'police' then
--     --         TriggerServerEvent('Opto_dispatch:Server:SendAlert', job, title, text, mycoords, panic, id)
--     --     end
--     -- end
-- 
--     -- Nếu bạn vẫn muốn gửi cho cả police + medic, dùng vòng lặp cũ:
--     for _, job in ipairs(Config.Jobs) do
--         TriggerServerEvent('Opto_dispatch:Server:SendAlert', job, title, text, mycoords, panic, id)
--     end
-- 
--     -- Hết cooldown sau X giây
--     SetTimeout((Config.ShootingCooldown or 10) * 1000, function()
--         Cooldown = false
--     end)
-- end)


local ShootingBlips = {}

RegisterNetEvent('Opto_dispatch:client:SetShootingBlip', function(coords)
    local randomX = math.random(-50, 50)
    local randomY = math.random(-50, 50)

    local id = 1
    if json.encode(ShootingBlips) == '[]' then id = 1
    else id = #ShootingBlips + 1 end

    local blip = AddBlipForRadius(coords.x+randomX, coords.y+randomY, coords.z, 100.0)
    ShootingBlips[id] = blip
    
    SetBlipHighDetail(blip, true)
    SetBlipColour(blip, 1)
    SetBlipAlpha(blip, 150)

    SetTimeout(30000, function()
        RemoveBlip(blip)
    end)
end)

CreateThread(function()
    while true do
        if ShowLarg then
            UpdateUserData()
        end
        Wait(400)
    end
end)

-----------------------------------
------------ Functions ------------
-----------------------------------

ShootingBlip = function ()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    -- local blip = AddBlipForCoord(coords.x, coords.y, coords.z)

    local randomX = math.random(-50, 50)
    local randomY = math.random(-50, 50)
    
    local blip = AddBlipForRadius(coords.x+randomX, coords.y+randomY, coords.z, 100.0)
    
    SetBlipHighDetail(blip, true)
    SetBlipColour(blip, 6)
    SetBlipAlpha(blip, 150)


    -- SetBlipSprite(blip, 156)
    -- SetBlipColour(blip, 4)
    -- SetBlipDisplay(blip, 4)
    -- SetBlipScale(blip, 1.5)
    -- SetBlipFlashes(blip, true)

    -- BeginTextCommandSetBlipName('STRING')
    -- AddTextComponentSubstringPlayerName(LC['Blip_Label'])
    -- EndTextCommandSetBlipName(blip)

    -- Wait(Config.BlipDeletion * 1000)
    -- RemoveBlip(blip)
end

-----------------------------------
------------ Callbacks ------------
-----------------------------------

RegisterNUICallback('updateUserUnit', function(data)
    TriggerServerEvent('Opto_dispatch:Server:updateUserUnit', GetPlayerServerId(PlayerId()), data.type, data.value)
end)

-----------------------------------
---- Suggestion and KeyMapping ----
-----------------------------------

RegisterKeyMapping(Config.CommandShow.command, Config.CommandShow.description, 'keyboard', 'L')
RegisterKeyMapping('dispatchLarge', 'Open the Large Dispatch', 'keyboard', 'I')

RegisterKeyMapping("rightdisp", LC['rightdisp'], 'keyboard', 'RIGHT')
RegisterKeyMapping("leftdisp", (LC['leftdisp']), 'keyboard', 'LEFT')
RegisterKeyMapping("enterdisp", (LC['enterdisp']), 'keyboard', 'RETURN')

TriggerEvent("chat:addSuggestion", "/" .. Config.VehicleRob.command, (Config.VehicleRob.description))
TriggerEvent("chat:addSuggestion", "/" .. Config.CommandShow.command, (Config.CommandShow.description))
TriggerEvent("chat:addSuggestion", "/" .. Config.CommandClear.command, (Config.CommandClear.description))
TriggerEvent("chat:addSuggestion", "/" .. Config.CommandPanic.command, (Config.CommandPanic.description))
TriggerEvent("chat:addSuggestion", "/" .. 'dispatchLarge', LC['large_dispatchopen'])

-- for k, v in pairs(Config.Jobs) do
--     print(Config.AllowedJobs[v].command, Config.AllowedJobs[v].descriptcommand)
--     TriggerEvent("chat:addSuggestion", ("/%s"):format(Config.AllowedJobs[v].command), Config.AllowedJobs[v].descriptcommand, { {
--         name = (LC['alert']),
--         help = (LC['alert_1'])
--     } })
-- end