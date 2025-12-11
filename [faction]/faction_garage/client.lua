local NUI = {}

local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[Faction Garage] vCore loaded successfully!')
end)

-- RegisterCommand('fvlist', function(source)
--     ESX.TriggerServerCallback('VehicleFaction:server:GetFactionData', function(cb)
--         for i, v in pairs(cb) do
--             local garage = json.decode(v.garage)
--             for g = 1, #garage do
--                 local coords = GetEntityCoords(PlayerPedId())
--                 local garageCoords = vector3(garage[g].coords.x, garage[g].coords.y, garage[g].coords.z)
--                 local distance = #(coords - garageCoords)
--                 if distance < 3 then
--                     TriggerEvent('VehicleFaction:client:ShowVehicleMenu', 1, 0)
--                 end
--             end
--         end
--     end, LocalPlayer.state.factionTag)
-- end)
RegisterCommand('freset', function(_, args)
    local v = exports.core_function
    if v:GetPlayerAdmin() < 5 then
        return v:noAccess(5)
    end
    if not args[1] then return v:ArgsNull('/freset [LSPD/LSFD]', 'Reset toàn bộ phương tiện tổ chức.') end

    local input = lib.inputDialog('Xác nhận reset phương tiện', {
        { type = "input", label = "Gõ: 'reset'", required = true }
    })

    if not input or input[1]:lower() ~= "reset" then
        return lib.notify({ type = 'error', description = 'Hủy thao tác reset.' })
    end

    TriggerServerEvent('VehicleFaction:server:RestartVehicles', string.upper(args[1]))
end)



RegisterNetEvent('VehicleFaction:client:ShowVehicleMenu', function(garageId, type)
    ESX.TriggerServerCallback('VehicleFaction:server:GetGarageData', function(cb)
        NUI:ShowFactionVehicle(cb, garageId, type)
        -- for i, v in pairs(cb) do
        --     print(v.plate)
        -- end
    end, 'garage'..garageId, LocalPlayer.state.factionTag, type)
end)

function NUI:ShowFactionVehicle(data, garageId, type)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        reset = true,
        clear = true,
    })

    if #data == 0 then
        SendNUIMessage({
            display = true,
            reset = true,
            garageId = garageId,
            nomore = true, 
        })
    end

    local count = false
    local idd = 0  
    for i, v in pairs(data) do
        if v.status == type then
            count = true
            idd = idd + 1
            SendNUIMessage({
                idd = idd,
                display = true,
                results = true,
                type = type,
                id = v.id,
                garageId = garageId,
                lastDriver = v.lastDriver,
                status = v.status,
                model = v.name,
                plate = v.plate,
            })
        end
    end
    if not count then
        SendNUIMessage({
            display = true,
            reset = true,
            garageId = garageId,
            nomore = true, 
            type = type,
        })
    end
end

RegisterNUICallback('SelectVehicleMenu', function(data, cb)
    SendNUIMessage({
        clear = true,
    })
    TriggerEvent('VehicleFaction:client:ShowVehicleMenu', data.garageId, data.type)
end)

RegisterNUICallback('Clicked', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())
    SendNUIMessage({
        display = false,
        clear = true,
    })
    SetNuiFocus(false, false)

    if data.status == '0' then
        ESX.TriggerServerCallback('VehicleFaction:server:GetFactionVehicle', function(callback)
            if callback ~= nil then
                local vehicle = callback
                local allVehicles = ESX.Game.GetVehicles()
                local vehicleAvailable = true
                for i, v in ipairs(allVehicles) do
                    if GetVehicleNumberPlateText(v) == vehicle.plate then
                        vehicleAvailable = false
                    end
                end
                if vehicleAvailable then
                    local coords = GetEntityCoords(PlayerPedId())
                    local heading = GetEntityHeading(PlayerPedId())

                    ESX.Game.SpawnVehicle(vehicle.name, coords, heading, function(vehResults)
                        vehicleHealth = json.decode(vehicle.health)
                        
                        if not vehicleHealth.tank or vehicleHealth.tank < 0 then vehicleHealth.tank = 1000.0 end

                        -- if vehicleHealth.tank < 0 then vehicleHealth.tank = 1000.0 end
                        if vehicleHealth.engine < 0 then vehicleHealth.engine = -4000.0 end
                        
                        if vehicleHealth.body < 500.0 then
                            SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                            SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                            SetVehicleDamage(vehResults, -5000.0, 5000.0, 5000.0, 5000.0, 100.0, true)
                            SetVehicleDamage(vehResults, 5000.0, -5000.0, -5000.0, 5000.0, 100.0, true)
                        end
                        -- vehicleColour = json.decode(vehicle.colour)

                        -- SetVehicleCustomPrimaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                        -- SetVehicleCustomSecondaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                                                    
                        ESX.Game.SetVehicleProperties(vehResults, {
                            plate = vehicle.plate,
        
                            engineHealth = vehicleHealth.engine,
                            bodyHealth = vehicleHealth.body,
                            tankHealth = vehicleHealth.tank
                        })
                        ----------------------------- VEHICLE TIRES -----------------------------
                        vehicleData_Tires = json.decode(vehicle.tires)
                        for i, v in ipairs(vehicleData_Tires) do if v.status == 1 then
                                SetVehicleTyreBurst(vehResults, v.id, 0, 100.0)
                        end end
                        ----------------------------- VEHICLE BODY -----------------------------
                        vehicleData_Body = json.decode(vehicle.body)
                        for i, v in ipairs(vehicleData_Body) do if v.status == 1 then
                                SetVehicleDoorBroken(vehResults, v.id, false)
                        end end
                        ----------------------------- VEHICLE WINDOWS -----------------------------
                        vehicleData_Windows = json.decode(vehicle.windows)
                        for i, v in ipairs(vehicleData_Windows) do 
                            if v.status == 0 then SmashVehicleWindow(vehResults, v.id) end
                        end
                        
                        if vehicle.fuel == 0 then
                            vehicle.fuel = 10
                        end

                        Entity(vehResults).state:set('Locked', false, true)
                        Entity(vehResults).state:set('PlayerVehicle', true, true)
                        Entity(vehResults).state:set('fuel', vehicle.fuel, true)
                        SetVehicleDoorsLocked(vehResults, 1)

                        local vMod = json.decode(vehicle.tuner_data)
                        if json.encode(vMod) ~= '[]' then
                            SetVehicleModKit(vehResults, 0)
                            if vMod.exhaust     and vMod.exhaust    ~= -1 then SetVehicleMod(vehResults, 4, vMod.exhaust) end
                            if vMod.frame       and vMod.frame      ~= -1 then SetVehicleMod(vehResults, 5, vMod.frame) end
                            if vMod.bumper_f    and vMod.bumper_f   ~= -1 then SetVehicleMod(vehResults, 1, vMod.bumper_f) end
                            if vMod.bumper_r    and vMod.bumper_r   ~= -1 then SetVehicleMod(vehResults, 2, vMod.bumper_r) end
                            if vMod.xeon_light  and vMod.xeon_light ~= -1 then
                                ToggleVehicleMod(vehResults, 22, true) -- toggle xenon
                                SetVehicleHeadlightsColour(vehResults, vMod.xeon_light_id)
                            end
                            if vMod.plate       and vMod.plate      ~= -1 then  SetVehicleNumberPlateTextIndex(vehResults, vMod.plate) end

                            if vMod.hood        and vMod.hood       ~= -1 then  SetVehicleMod(vehResults, 7, vMod.hood) end
                            if vMod.horn        and vMod.horn       ~= -1 then  SetVehicleMod(vehResults, 14, vMod.horn) end
                            if vMod.roof        and vMod.roof       ~= -1 then  SetVehicleMod(vehResults, 10, vMod.roof) end
                            if vMod.skirts      and vMod.skirts     ~= -1 then  SetVehicleMod(vehResults, 3, vMod.skirts) end
                            if vMod.spoiler     and vMod.spoiler    ~= -1 then  SetVehicleMod(vehResults, 0, vMod.spoiler) end

                            if vMod.grille      and vMod.grille     ~= -1 then  SetVehicleMod(vehResults, 6, vMod.grille) end
                            if vMod.fenders     and vMod.fenders    ~= -1 then  SetVehicleMod(vehResults, 8, vMod.fenders) end

                            if vMod.plateholders    and vMod.plateholders   ~= -1 then  SetVehicleMod(vehResults, 25, vMod.plateholders) end
                            if vMod.vanityplate     and vMod.vanityplate    ~= -1 then  SetVehicleMod(vehResults, 26, vMod.vanityplate) end
                            if vMod.trimdesign      and vMod.trimdesign     ~= -1 then  SetVehicleMod(vehResults, 27, vMod.trimdesign) end
                            if vMod.ornaments       and vMod.ornaments      ~= -1 then  SetVehicleMod(vehResults, 28, vMod.ornaments) end
                            if vMod.dashboard       and vMod.dashboard      ~= -1 then  SetVehicleMod(vehResults, 29, vMod.dashboard) end
                            if vMod.dialdesign      and vMod.dialdesign     ~= -1 then  SetVehicleMod(vehResults, 30, vMod.dialdesign) end
                            if vMod.doorspeaker     and vMod.doorspeaker    ~= -1 then  SetVehicleMod(vehResults, 31, vMod.doorspeaker) end
                            if vMod.seats           and vMod.seats          ~= -1 then  SetVehicleMod(vehResults, 32, vMod.seats) end
                            if vMod.steeringwheel   and vMod.steeringwheel  ~= -1 then  SetVehicleMod(vehResults, 33, vMod.steeringwheel) end
                            if vMod.shifterleavers  and vMod.shifterleavers ~= -1 then  SetVehicleMod(vehResults, 34, vMod.shifterleavers) end
                            if vMod.plaques         and vMod.plaques        ~= -1 then  SetVehicleMod(vehResults, 35, vMod.plaques) end
                            if vMod.speakers        and vMod.speakers       ~= -1 then  SetVehicleMod(vehResults, 36, vMod.speakers) end

                            if vMod.engineblock  and vMod.engineblock   ~= -1 then  SetVehicleMod(vehResults, 39, vMod.engineblock) end
                            if vMod.airfilter    and vMod.airfilter     ~= -1 then  SetVehicleMod(vehResults, 40, vMod.airfilter) end
                            if vMod.struts       and vMod.struts        ~= -1 then  SetVehicleMod(vehResults, 41, vMod.struts) end
                            if vMod.archcover    and vMod.archcover     ~= -1 then  SetVehicleMod(vehResults, 42, vMod.archcover) end
                            if vMod.aerials      and vMod.aerials       ~= -1 then  SetVehicleMod(vehResults, 43, vMod.aerials) end
                            if vMod.trim         and vMod.trim          ~= -1 then  SetVehicleMod(vehResults, 44, vMod.trim) end
                            if vMod.tank         and vMod.tank          ~= -1 then  SetVehicleMod(vehResults, 45, vMod.tank) end
                            if vMod.windowsframe and vMod.windowsframe  ~= -1 then  SetVehicleMod(vehResults, 46, vMod.windowsframe) end

                            if vMod.modLivery ~= nil then
                                SetVehicleMod(vehResults, 48, vMod.modLivery, false)
                            end
                            
                            if vMod.livery ~= nil then
                                SetVehicleLivery(vehResults, vMod.livery)
                            end
                        

                            local neon_light = vMod.neon_light
                            if neon_light.left or neon_light.right or neon_light.front or neon_light.back then
                                SetVehicleNeonLightsColour(vehResults, neon_light.color[1], neon_light.color[2], neon_light.color[3])
                                if neon_light.left  then SetVehicleNeonLightEnabled(vehResults, 0, true) end
                                if neon_light.right then SetVehicleNeonLightEnabled(vehResults, 1, true) end
                                if neon_light.front then SetVehicleNeonLightEnabled(vehResults, 2, true) end
                                if neon_light.back  then SetVehicleNeonLightEnabled(vehResults, 3, true) end
                            end

                            local tire_smoke = vMod.tire_smoke
                            ToggleVehicleMod(vehResults, 20, tire_smoke.status or false)
                            if tire_smoke.status then
                                SetVehicleTyreSmokeColor(vehResults, tire_smoke.color[1], tire_smoke.color[2], tire_smoke.color[3])
                            end

                            if vMod.brakes and vMod.brakes ~= -1 then SetVehicleMod(vehResults, 12, vMod.brakes) end
                            if vMod.engine and vMod.engine ~= -1 then SetVehicleMod(vehResults, 11, vMod.engine) end
                            if vMod.suspension and vMod.suspension ~= -1 then SetVehicleMod(vehResults, 15, vMod.suspension) end
                            if vMod.transmission and vMod.transmission ~= -1 then SetVehicleMod(vehResults, 13, vMod.transmission) end

                            ToggleVehicleMod(vehResults, 18, vMod.turbo)
                        
                            if json.encode(vMod) ~= '[]' then
                                if vMod.window_tint then SetVehicleWindowTint(vehResults, vMod.window_tint) end
                                
                                local wheels = vMod.wheels
                                if wheels and wheels.type then
                                    SetVehicleWheelType(vehResults, wheels.type)
                                    SetVehicleMod(vehResults, 23, wheels.value)
                                    SetVehicleExtraColours(vehResults, wheels.pearlescent, wheels.color)
                                end
                            end
                        end
                        

                        ESX.TriggerServerCallback('FactionVehicle:server:UpdateStatusSpawn', function(callback)
                            local windows = json.decode(callback.windows)
                            TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), vehicle.plate)
                            TaskWarpPedIntoVehicle(PlayerPedId() , vehResults, -1)

                            Entity(vehResults).state:set('FactionVehicle', ('%s'):format(LocalPlayer.state.factionTag), true)

                            if LocalPlayer.state.factionCategory == 'police' then
                                if vehicle.name == 'polmav' then
                                    SetVehicleLivery(vehResults, 0)
                                elseif vehicle.name == 'vvpi' then
                                    SetVehicleLivery(vehResults, 0)
                                end
                            end

                            vehicleColour = json.decode(vehicle.colour)
                            vehicleColour2 = json.decode(vehicle.colour2)
                            
                            SetVehicleCustomPrimaryColour(vehResults, tonumber(vehicleColour.r), tonumber(vehicleColour.g), tonumber(vehicleColour.b))
                            SetVehicleCustomSecondaryColour(vehResults, tonumber(vehicleColour2.r), tonumber(vehicleColour2.g), tonumber(vehicleColour2.b))

                            Wait(500)
                            for i, v in ipairs(windows) do 
                                if v.status == 1 then FixVehicleWindow(vehResults, v.id) end
                            end
                            TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
                        end, vehicle.plate, playerId)
                        
                    end)
                end
            end
        end, data.plate)
    elseif data.status == '1' then
        local allVehicles = ESX.Game.GetVehicles()
        local vehicleId = nil
        for i, v in ipairs(allVehicles) do
            if data.plate == GetVehicleNumberPlateText(v) then
                vehicleId = v
            end
        end
        Wait(200)
        if vehicleId then
            ------------------------- SAVED VEHICLE COLOUR -------------------------
            local vProp = ESX.Game.GetVehicleProperties(vehicleId)

            local vehicleHealth = {
                ['engine'] = vProp.engineHealth,
                ['body'] = vProp.bodyHealth,
                ['tank'] = vProp.tankHealth,
            }
            ------------------------- SAVED VEHICLE TIRES -------------------------
            local wheel_lf, wheel_rf, wheel_lm, wheel_rm, wheel_lr, wheel_rr, wheel_45, wheel_47 = 0, 0, 0, 0, 0, 0, 0, 0
            if IsVehicleTyreBurst(vehicleId, 0, false) == 1 then wheel_lf = 1 end
            if IsVehicleTyreBurst(vehicleId, 1, false) == 1 then wheel_rf = 1 end
            if IsVehicleTyreBurst(vehicleId, 2, false) == 1 then wheel_lm = 1 end
            if IsVehicleTyreBurst(vehicleId, 3, false) == 1 then wheel_rm = 1 end
            if IsVehicleTyreBurst(vehicleId, 4, false) == 1 then wheel_lr = 1 end
            if IsVehicleTyreBurst(vehicleId, 5, false) == 1 then wheel_rr = 1 end
            if IsVehicleTyreBurst(vehicleId, 45, false) == 1 then wheel_45 = 1 end
            if IsVehicleTyreBurst(vehicleId, 47, false) == 1 then wheel_47 = 1 end
            local vehicleTire = {
                { ["name"] = "wheel_lf", ["id"] = 0,  ["status"] = wheel_lf },
                { ["name"] = "wheel_rf", ["id"] = 1,  ["status"] = wheel_rf },
                { ["name"] = "wheel_lm", ["id"] = 2,  ["status"] = wheel_lm },
                { ["name"] = "wheel_rm", ["id"] = 3,  ["status"] = wheel_rm },
                { ["name"] = "wheel_lr", ["id"] = 4,  ["status"] = wheel_lr },
                { ["name"] = "wheel_rr", ["id"] = 5,  ["status"] = wheel_rr },
                { ["name"] = "wheel_45", ["id"] = 45, ["status"] = wheel_45 },
                { ["name"] = "wheel_47", ["id"] = 47, ["status"] = wheel_47 },
            }
            ------------------------- SAVED VEHICLE DOORS -------------------------
            local door_lf, door_rf, door_lr, door_rr, hood, trunk = 0, 0, 0, 0, 0, 0
            if IsVehicleDoorDamaged(vehicleId, 0) == 1 then door_lf = 1 end
            if IsVehicleDoorDamaged(vehicleId, 1) == 1 then door_rf = 1 end
            if IsVehicleDoorDamaged(vehicleId, 2) == 1 then door_lr = 1 end
            if IsVehicleDoorDamaged(vehicleId, 3) == 1 then door_rr = 1 end
            if IsVehicleDoorDamaged(vehicleId, 4) == 1 then hood = 1 end
            if IsVehicleDoorDamaged(vehicleId, 5) == 1 then trunk = 1 end
            local vehicleBody = {
                { ['name'] = 'door_lf', ['id'] = 0, ['status'] = door_lf },
                { ['name'] = 'door_rf', ['id'] = 1, ['status'] = door_rf },
                { ['name'] = 'door_lr', ['id'] = 2, ['status'] = door_lr },
                { ['name'] = 'door_rr', ['id'] = 3, ['status'] = door_rr },
                { ['name'] = 'hood',    ['id'] = 4, ['status'] = hood    },
                { ['name'] = 'trunk',   ['id'] = 5, ['status'] = trunk   },
            }
            ------------------------- SAVED VEHICLE WINDOWS -------------------------
            local window_lf, window_rf, window_lr, window_rr, window_lm, window_rm, window_sc, window_scr = 1, 1, 1, 1, 1, 1, 1, 1
            if IsVehicleWindowIntact(vehicleId, 0) ~= 1 then window_lf = 0 end
            if IsVehicleWindowIntact(vehicleId, 1) ~= 1 then window_rf = 0 end
            if IsVehicleWindowIntact(vehicleId, 2) ~= 1 then window_lr = 0 end
            if IsVehicleWindowIntact(vehicleId, 3) ~= 1 then window_rr = 0 end
            if IsVehicleWindowIntact(vehicleId, 4) ~= 1 then window_lm = 0 end
            if IsVehicleWindowIntact(vehicleId, 5) ~= 1 then window_rm = 0 end
            if IsVehicleWindowIntact(vehicleId, 6) ~= 1 then window_sc = 0 end
            if IsVehicleWindowIntact(vehicleId, 7) ~= 1 then window_scr = 0 end
            local vehicleWindows = {
                { ['name'] = 'window_lf',  ['id'] = 0, ['status'] = window_lf  },
                { ['name'] = 'window_rf',  ['id'] = 1, ['status'] = window_rf  },
                { ['name'] = 'window_lr',  ['id'] = 2, ['status'] = window_lr  },
                { ['name'] = 'window_rr',  ['id'] = 3, ['status'] = window_rr  },
                { ['name'] = 'window_lm',  ['id'] = 4, ['status'] = window_lm  },
                { ['name'] = 'window_rm',  ['id'] = 5, ['status'] = window_rm  },
                { ['name'] = 'window_sc',  ['id'] = 6, ['status'] = window_sc  },
                { ['name'] = 'window_scr', ['id'] = 7, ['status'] = window_scr },
            }
            


            local fuel = vCore.Vehicle.GetFuel(vehicleId)
            print('fuel '..fuel)
            if fuel == nil or fuel == false then
                fuel = 100
            end

            Entity(vehicleId).state:set('FactionVehicle', nil, true)
            
            local r, g, b = GetVehicleCustomPrimaryColour(vehicleId)
            local r2, g2, b2 = GetVehicleCustomSecondaryColour(vehicleId)
            local vehicleColour = {r = r, g = g, b = b}
            local vehicleColour2 = {r = r2, g = g2, b = b2}

            ESX.TriggerServerCallback('VehicleFaction:server:Despawn', function(callback)
                if callback then
                    TriggerEvent('VehicleControl:client:RemoveKey', data.plate)
                    TriggerServerEvent('VehicleFaction:client:ShowVehicleMenu', playerId, data.plate)
                    TriggerServerEvent("FactionData:server:UpdateData", GetPlayerServerId(PlayerId()))
                end
            end, data.plate, vehicleCoords, vehicleColour, vehicleColour2, vehicleTire, vehicleBody, vehicleWindows, vehicleHealth, fuel)
        end
    end
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

-- local PoliceVehicle = {}

-- Citizen.CreateThread(function()
--     while true do
--         Wait(0)
--         if LocalPlayer.state.factionType == 'gov' then
--             if Entity(GetVehiclePedIsIn(PlayerPedId(), false)).state.FactionVehicle == LocalPlayer.state.factionTag then
--                 local response = lib.callback.await('VehicleFaction:server:GetVehicleFaction', source, LocalPlayer.state.factionTag)
--                 for i, data in pairs(response) do
--                     if PoliceVehicle[data.plate] then
--                         RemoveBlip(PoliceVehicle[data.plate])
--                     end
--                     PoliceVehicle[data.plate] = AddBlipForCoord(data.coords)
--                     SetBlipSprite(PoliceVehicle[data.plate], 1)
--                     SetBlipColour(PoliceVehicle[data.plate], 38)
--                     SetBlipDisplay(PoliceVehicle[data.plate], 4)
--                     SetBlipScale(PoliceVehicle[data.plate], 0.5)
--                     BeginTextCommandSetBlipName("STRING")
--                     AddTextComponentString("Police Vehicle")
--                     EndTextCommandSetBlipName(PoliceVehicle[data.plate])
--                 end
--             else
--                 for data, _ in pairs(PoliceVehicle) do
--                     RemoveBlip(PoliceVehicle[data])
--                 end
--             end
--         end
--     end
-- end)
-- Reload garage UI 
function ReloadFactionGarage(garageId, type)
    ESX.TriggerServerCallback('VehicleFaction:server:GetGarageData', function(cb)
        NUI:ShowFactionVehicle(cb, garageId, type)
    end, 'garage'..garageId, LocalPlayer.state.factionTag, type)
end

-- Thêm xe mới vào giao diện NUI
RegisterNetEvent('FactionVehicle:client:AddVehicleToNUI', function(data)
    SendNUIMessage({
        display = true,
        reset = false,
        results = true,
        plate = data.plate,
        model = data.model,
        garageId = data.garageId or 0,
        status = data.status or 0,
        lastDriver = data.lastDriver or "Chưa sử dụng",
        type = data.type or 0
    })
end)

-- Mở menu quản lý xe LSPD
RegisterNetEvent("FactionVehicle:client:OpenLSPDMenu", function()
    ESX.TriggerServerCallback('FactionVehicle:server:GetLSPDVehicles', function(vehicles)
        local menuOptions = {}

        -- Tuỳ chọn thêm xe
        table.insert(menuOptions, {
            title = 'Thêm xe mới',
            icon = 'plus',
            onSelect = function()
                AddVehiclePrompt()
            end
        })

        -- Danh sách xe hiện tại
        if vehicles and #vehicles > 0 then
            for _, v in pairs(vehicles) do
                table.insert(menuOptions, {
                    title = v.plate,
                    description = 'Model: ' .. v.name,
                    icon = 'car',
                    onSelect = function()
                        ConfirmDeleteVehicle(v.plate, v.name)
                    end
                })
            end
        end

        lib.registerContext({
            id = 'lspd_vehicle_list',
            title = 'Danh sách xe LSPD',
            options = menuOptions
        })

        lib.showContext('lspd_vehicle_list')
    end)
end)

-- Hiển thị hộp thoại thêm xe
function AddVehiclePrompt()
    local input = lib.inputDialog('Thêm xe vào LSPD', {
        {type = 'input', label = 'Model xe', placeholder = 'police3', required = true},
        {type = 'input', label = 'Biển số', placeholder = 'LSPD001', required = true}
    })

    if not input then return end

    local model = input[1]
    local plate = input[2]

    ESX.TriggerServerCallback('FactionVehicle:server:AddVehicle', function(result)
        if result == true or (type(result) == "table" and result.success) then
            lib.notify({type = 'success', description = 'Đã thêm xe mới vào LSPD!'})
            ReloadFactionGarage(0, 0)
        elseif type(result) == "table" and result.reason == "plate_exists" then
            lib.notify({type = 'error', description = 'Biển số đã tồn tại! Vui lòng chọn biển khác.'})
        else
            lib.notify({type = 'error', description = 'Không thể thêm xe.'})
        end
    end, {
        model = model,
        plate = plate
    })
end


function ConfirmDeleteVehicle(plate, model)
    local yes = lib.alertDialog({
        header = 'Xác nhận xóa xe',
        content = ('Bạn có chắc muốn xóa xe %s (%s)?'):format(model, plate),
        centered = true,
        cancel = true
    })

    if yes == 'confirm' then
        ESX.TriggerServerCallback('FactionVehicle:server:DeleteVehicle', function(result)
            if result.success then
                lib.notify({type = 'success', description = 'Xe đã bị xoá.'})
                TriggerEvent("FactionVehicle:client:OpenLSPDMenu")
            elseif result.reason == 'vehicle_in_use' then
                lib.notify({type = 'error', description = 'Không thể xoá xe khi đang có người lái!'})
            else
                lib.notify({type = 'error', description = 'Xảy ra lỗi khi xoá xe.'})
            end
        end, plate)
    end
end


-- Lệnh mở menu quản lý xe
RegisterCommand("lspdvehicles", function()
    local v = exports.core_function
    if v:GetPlayerAdmin() < 5 then
        return v:noAccess(5)
    end

    TriggerEvent("FactionVehicle:client:OpenLSPDMenu")
end)
