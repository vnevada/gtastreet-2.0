local Cooldown = false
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
AddEventHandler("Opto_dispatch:Client:SendAlert", function(title, text, coords, panic, id)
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
            id = id
        });

        table.insert(Calls, {
            text = text,
            coords = coords,
            title = title,
            panic = panic,
            id = id,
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
            id = id
        });

        table.insert(Calls, {
            text = text,
            coords = coords,
            title = title,
            panic = panic,
            id = id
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
        Wait(150)
    end
end)

-- CreateThread(function()
--     while true do
--         local ped = PlayerPedId()
--         if Config.ShootingAlerts and IsPedShooting(ped) then
--             for k, v in pairs(Config.Jobs) do
--                 local job = v
--                 local coords = GetEntityCoords(ped)
--                 local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
--                 local streetname = GetStreetNameFromHashKey(substreet)
--                 local id = GetPlayerServerId(PlayerId())
--                 local text = LC['Shooting_Alert'] .. " " .. streetname
--                 local title = LC['Shotting_Title']
--                 local panic = true

--                 if Cooldown == false then
--                     TriggerServerEvent('Opto_dispatch:Server:SendAlert', job, title, text, coords, panic, id)
--                     ShootingBlip()
--                     TriggerEvent('Opto_dispatch:Client:Cooldown')
--                 end
--             end
--         end
--         Wait(1)
--     end
-- end)

AddEventHandler("CEventShockingGunshotFired", function(entities, eventEntity, args)
    local Coords = vector3(args[1][1], args[1][2], args[1][3])

    if Config.ShootingAlerts then
        local player = lib.getNearbyPlayers(Coords, 50, true)
        for k, v in pairs(Config.Jobs) do
            local job = v
            local coords = GetEntityCoords(PlayerPedId())
            local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
            local streetname = GetStreetNameFromHashKey(substreet)
            local id = GetPlayerServerId(PlayerId())
            local text = ('Phát hiện có tiếng súng tại %s, nghi vấn trong khu vực có hơn %s đối tượng.'):format(streetname, #player)
            local title = LC['Shotting_Title']
            local panic = true

            TriggerEvent('Opto_dispatch:Client:Cooldown')
            TriggerServerEvent('Opto_dispatch:Server:SendAlert', job, title, text, coords, panic, id)
        end
    end
end)

local ShootingBlips = {}

RegisterNetEvent('Opto_dispatch:client:SetShootingBlip', function(coords)
    local randomX = math.random(-50, 50)
    local randomY = math.random(-50, 50)

    local id = 1
    if json.encode(ShootingBlips) == '[]' then id = 1
    else id = #ShootingBlips + 1 end

    ShootingBlips[id] = AddBlipForRadius(coords.x+randomX, coords.y+randomY, coords.z, 200.0) -- you can use a higher number for a bigger zone
    
    SetBlipHighDetail(ShootingBlips[id], true)
    SetBlipColour(ShootingBlips[id], 6)
    SetBlipAlpha(ShootingBlips[id], 150)

    Wait(60000)
    SetBlipAlpha(ShootingBlips[id], 100)
    Wait(60000)
    SetBlipAlpha(ShootingBlips[id], 50)
    Wait(60000)

    RemoveBlip(ShootingBlips[id])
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
    
    local blip = AddBlipForRadius(coords.x+randomX, coords.y+randomY, coords.z, 200.0) -- you can use a higher number for a bigger zone
    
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