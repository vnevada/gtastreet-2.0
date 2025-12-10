-- Help Note: if you want call your core object its string [Core] / Example from QBCore: [Core.Functions.GetPlayerData()] / Example from ESX: [Core.GetPlayerData()]

local clothingSetting = Config.Setting.Clothing

-- // Functions \\ --

-- to create eye box target zones
---@param id string | target id
---@param coords table | vec3
---@param length number | length box
---@param width number | width box
---@param heading number | heading coords
---@param minz number | min z coords
---@param maxz number | max z coords
---@param options table | target options
---@param dist number | distance can interact target
---@param optionIsTable boolean | true: mean multiple options in one target | false: only one option
function loadingBoxTargetEye(id, coords, length, width, heading, minz, maxz, options, dist, optionIsTable)
    local opts = {}
    if Config.Setting.TargetEye == 'qb-target' then        
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label, 
                    icon = v.icon,                          
                    action = v.action,
                    canInteract = v.canInteract
                }
            end
        else
            opts[#opts +1] = {
                label = options.label, 
                icon = options.icon,                          
                action = options.action,
                canInteract = options.canInteract
            }
        end

        exports[Config.NameResource.qb_target]:AddBoxZone(id, coords, length, width, { 
            name = id, 
            heading = heading, 
            debugPoly = Config.Debug, 
            minZ = minz,
            maxZ = maxz,
        }, {
            options = opts,
            distance = dist, 
        })
        targets[#targets +1] = id
    elseif Config.Setting.TargetEye == 'ox_target' then
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label,
                    icon = v.icon,
                    onSelect = v.action,
                    canInteract = v.canInteract,
                    distance = dist,
                }
            end
        else
            opts[#opts +1] = {
                label = options.label,
                icon = options.icon,
                onSelect = options.action,
                canInteract = options.canInteract,
                distance = dist,
            }
        end

        local zCoords = maxz - ((maxz-minz)/2)
        targets[#targets +1] = exports[Config.NameResource.ox_target]:addBoxZone({
            name = id,
            coords = vec3(coords.x, coords.y, zCoords),
            rotation = heading,
            debug = Config.Debug,
            size = vec3(width, length, maxz-minz),
            options = opts,
        })
    end

    Wait(20)
end

-- to create eye circle target zones
---@param id string | target id
---@param coords table | vec3
---@param radius number | radius size circle
---@param options table | target options
---@param dist number | distance can interact target
---@param optionIsTable boolean | true: mean multiple options in one target | false: only one option
function loadingCircleTargetEye(id, coords, radius, options, dist, optionIsTable)
    local opts = {}
    if Config.Setting.TargetEye == 'qb-target' then
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label,
                    icon = v.icon,
                    action = v.action,
                    canInteract = v.canInteract,
                }
            end
        else
            opts[#opts +1] = {
                label = options.label,
                icon = options.icon,
                action = options.action,
                canInteract = options.canInteract,
            }
        end

        exports[Config.NameResource.qb_target]:AddCircleZone(id, coords, radius, {
            name = id, 
            debugPoly = Config.Debug,
            useZ = true,
        }, {
            options = opts,
            distance = dist, 
        })
        targets[#targets +1] = id               
    elseif Config.Setting.TargetEye == 'ox_target' then
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label,
                    icon = v.icon,
                    onSelect = v.action,
                    canInteract = v.canInteract,
                    distance = dist,
                }
            end
        else
            opts[#opts +1] = {
                label = options.label,
                icon = options.icon,
                onSelect = options.action,
                canInteract = options.canInteract,
                distance = dist,
            }
        end

        targets[#targets +1] = exports[Config.NameResource.ox_target]:addSphereZone({
            name = id,
            coords = coords,
            radius = radius,
            debug = Config.Debug,
            options = opts,
        })            
    end

    Wait(20)
end

-- to create eye entity target zones
---@param entity number | entity id
---@param options table | target options
---@param dist number | distance can interact target
---@param optionIsTable boolean | true: mean multiple options in one target | false: only one option
function loadingEntityTargetEye(entity, options, dist, optionIsTable)
    local opts = {}
    if Config.Setting.TargetEye == 'qb-target' then 
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label,
                    icon = v.icon,
                    action = v.action,
                    canInteract = v.canInteract,
                }
            end
        else
            opts[#opts +1] = {
                label = options.label,
                icon = options.icon,
                action = options.action,
                canInteract = options.canInteract,
            }
        end

        exports[Config.NameResource.qb_target]:AddTargetEntity(entity, {options = opts, distance = dist})
    elseif Config.Setting.TargetEye == 'ox_target' then 
        if optionIsTable then
            for k,v in pairs(options) do
                opts[#opts +1] = {
                    label = v.label,
                    icon = v.icon,
                    onSelect = v.action,
                    canInteract = v.canInteract,
                    distance = dist,
                }
            end
        else
            opts[#opts +1] = {
                label = options.label,
                icon = options.icon,
                onSelect = options.action,
                canInteract = options.canInteract,
                distance = dist,
            }
        end

        exports[Config.NameResource.ox_target]:addLocalEntity(entity, opts)
    end

    Wait(20)
end

-- notification for alerts, warning, info...
---@param msg string | notification message
---@param stat string | error . success . primary
---@param timer number | timer notification
function notify(msg, stat, timer) 
    timer = timer or 3500

    if Config.Setting.Notification == 'lib' then
        lib.notify({
            title = msg,
            type = stat,
            duration = timer
        })
    elseif Config.Setting.Notification == 'qb' then
        TriggerEvent('QBCore:Notify', msg, stat, timer)
    elseif Config.Setting.Notification == 'esx' then
        --TriggerEvent('esx:showNotification', msg, stat, timer)
        Core.ShowNotification(msg, stat, timer)
    elseif Config.Setting.Notification == 'custom' then
        -- add your custom code here
        lib.print.error('Setup your custom [notification] in [sf_pearls/client/cl_utils]')

    end
end

-- progressbar for timer calcule / make sure if you add your custom progressbar, player cant cancel progressbar
---@param id string | progress bar id
---@param text string | progress bar text
---@param timer number | progress bar timer
function progressbar(id, text, timer)
    if Config.Setting.ProgressBar == 'lib' then
        lib.progressBar({duration = timer, label = text, useWhileDead = false, canCancel = false})
    elseif Config.Setting.ProgressBar == 'qb' then
        Core.Functions.Progressbar(id, text, timer, false, false, {
        disableMovement = false, disableCarMovement = false, disableMouse = false, disableCombat = true})
    elseif Config.Setting.ProgressBar == 'esx' then
        Core.Progressbar(text, timer,{
            FreezePlayer = false, animation = {}, onFinish = function() end
        })
    elseif Config.Setting.ProgressBar == 'custom' then
        -- add your custom code here
        lib.print.error('Setup your custom [progressbar] in [sf_pearls/client/cl_utils]')

    end
end

-- give keys to spawner vehicle from garage
---@param veh number | vehicle entity
---@param plate string | vehicle plate
function giveVehicleKey(veh, plate)
    if not DoesEntityExist(veh) then return end

    if Config.Setting.VehicleKey == 'qb-vehiclekeys' then
        TriggerEvent('vehiclekeys:client:SetOwner', plate)
    elseif Config.Setting.VehicleKey == 'jaksam-vehicles-keys' then
        TriggerServerEvent("vehicles_keys:selfGiveVehicleKeys", plate)
    elseif Config.Setting.VehicleKey == 'mk_vehiclekeys' then
        exports[Config.NameResource.mk_vehiclekeys]:AddKey(veh)
    elseif Config.Setting.VehicleKey == 'qs-vehiclekeys' then
        local vehModel = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
        exports[Config.NameResource.qs_vehiclekeys]:GiveKeys(plate, vehModel)
    elseif Config.Setting.VehicleKey == 'wasabi_carlock' then
        exports[Config.NameResource.wasabi_carlock]:GiveKey(plate)
    elseif Config.Setting.VehicleKey == 'cd_garage' then
        TriggerEvent("cd_garage:AddKeys", plate)
    elseif Config.Setting.VehicleKey == 'okokGarage' then
        TriggerServerEvent("okokGarage:GiveKeys", plate)
    elseif Config.Setting.VehicleKey == 't1ger_keys' then
        local vehName = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
        exports[Config.NameResource.t1ger_keys]:GiveJobKeys(plate, vehName, true)

        TriggerServerEvent("t1ger_keys:updateOwnedKeys", plate, true)
    elseif Config.Setting.VehicleKey == 'MrNewbVehicleKeys' then
        exports[Config.NameResource.MrNewbVehicleKeys]:GiveKeys(veh)
    elseif Config.Setting.VehicleKey == 'Renewed-Vehiclekeys' then
        exports[Config.NameResource.Renewed_Vehiclekeys]:addKey(plate)
    elseif Config.Setting.VehicleKey == 'tgiann-hotwire' then
        exports[Config.NameResource.tgiann_hotwire]:CheckKeyInIgnitionWhenSpawn(vehicleEntity, plate)
    else
        -- add your custom code here
        TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), plate)
        -- lib.print.error('Setup your custom [give vehicle key] in [sf_pearls/client/cl_utils]')
    end  
end

-- remove key when player return vehicle to garage
---@param veh number | vehicle entity
---@param plate string | vehicle plate
function removeVehicleKey(plate)
    if Config.Setting.VehicleKey == 'qb-vehiclekeys' then
        TriggerEvent('qb-vehiclekeys:client:RemoveKeys', plate)
    elseif Config.Setting.VehicleKey == 'jaksam-vehicles-keys' then
        TriggerServerEvent("vehicles_keys:selfRemoveKeys", plate)
    elseif Config.Setting.VehicleKey == 'wasabi_carlock' then
        exports[Config.NameResource.wasabi_carlock]:RemoveKey(plate)
    elseif Config.Setting.VehicleKey == 'okokGarage' then
        TriggerServerEvent("okokGarage:RemoveKeys", plate, cache.playerId)
    elseif Config.Setting.VehicleKey == 't1ger_keys' then
        TriggerServerEvent('t1ger_keys:updateOwnedKeys', plate, false)
    elseif Config.Setting.VehicleKey == 'Renewed-Vehiclekeys' then
        exports[Config.NameResource.Renewed_Vehiclekeys]:removeKey(plate)
    else
        -- add your custom code here
        -- lib.print.error('Setup your custom [remove vehicle key] in [sf_pearls/client/cl_utils]')
        TriggerServerEvent('VehicleControl:server:RemoveKeyByPlate', plate)

    end 
end
RegisterNetEvent('sf_pearls:client:removeKey', removeVehicleKey)

-- to set fuel in vehicle garage
---@param veh number | entity vehicle
---@param fuel number | fuel you want set in this vehicle
function setFuel(veh, fuel)
    if Config.Setting.Fuel == 'LegacyFuel' then
        exports[Config.NameResource.LegacyFuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'cdn-fuel' then
        exports[Config.NameResource.cdn_fuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'ps-fuel' then
        exports[Config.NameResource.ps_fuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'lj-fuel' then
        exports[Config.NameResource.lj_fuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'hyon_gas_station' then
        exports[Config.NameResource.hyon_gas_station]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'okokGasStation' then
        exports[Config.NameResource.okokGasStation]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'nd_fuel' then
        exports[Config.NameResource.nd_fuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'myFuel' then
        exports[Config.NameResource.myFuel]:SetFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'rcore_fuel' then
        exports[Config.NameResource.rcore_fuel]:SetVehicleFuel(veh, fuel)
    elseif Config.Setting.Fuel == 'ox_fuel' then
        Entity(veh).state.fuel = fuel
    else
        -- add your custom code here
        lib.print.error('Setup your custom [set fuel] in [sf_pearls/client/cl_utils]')

    end
end

-- for reload skin
function reloadSkin()
    if clothingSetting.EnableCommand then 
        ExecuteCommand(clothingSetting.Command)
    else
        if clothingSetting.Script == 'qb-clothing' then
            TriggerServerEvent('qb-clothes:loadPlayerSkin')
        elseif clothingSetting.Script == 'fivem-appearance' then
            TriggerEvent("fivem-appearance:client:reloadSkin")
            TriggerEvent("fivem-appearance:ReloadSkin")
        elseif clothingSetting.Script == 'illenium-appearance' then
            TriggerEvent("illenium-appearance:client:reloadSkin")
            TriggerEvent("illenium-appearance:ReloadSkin")
        elseif clothingSetting.Script == 'esx_skin' then
            Core.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                TriggerEvent('skinchanger:loadSkin', skin)
            end)
        else
            -- add your custom code here
            lib.print.error('Setup your custom [reload skin] in [sf_pearls/client/cl_utils]')
    
        end
    end
end

-- for open outfit menu 
function openOutfitMenu()
    if clothingSetting.Script == 'qb-clothing' then
        TriggerEvent('qb-clothing:client:openOutfitMenu')
    elseif clothingSetting.Script == 'fivem-appearance' then
        TriggerEvent('fivem-appearance:client:OutfitManagementMenu')
    elseif clothingSetting.Script == 'illenium-appearance' then
        TriggerEvent('illenium-appearance:client:openOutfitMenu')
    elseif clothingSetting.Script == 'esx_skin' then
        TriggerEvent('esx_skin:openSaveableMenu')
    else
        -- add your custom code here
        lib.print.error('Setup your custom [open outfit menu] in [sf_pearls/client/cl_utils]')

    end
end

-- to send alert to police
---@param coords table | vector3
function emergencyCall(coords)
    if Config.Setting.Dispatch == "ps-dispatch" then
        exports['ps-dispatch']:SuspiciousActivity()
    elseif Config.Setting.Dispatch == 'pearls-alert' then
        TriggerServerEvent('sf_pearls:server:alertCops', coords)
    elseif Config.Setting.Dispatch == "custom" then
        -- add your custom code here
        lib.print.error('Setup your custom [police alert] in [sf_pearls/client/cl_utils]')
        
    end
end

-- minigame (you can modify this function to your own minigame)
---@param dificulty number
function startMinigame(dificulty)
    if dificulty == 1 then      -- easy
        -- return lib.skillCheck({'easy', 'easy', 'easy', 'easy'}, {'e'})
        return exports.peuren_minigames:StartPressureBar(40, 20)
    elseif dificulty == 2 then  -- medium
        -- return lib.skillCheck({'medium', 'medium', 'medium', 'medium'}, {'e'})
        return exports.peuren_minigames:StartPressureBar(30, 20)
    elseif dificulty == 3 then  -- hard
        -- return lib.skillCheck({'medium', 'medium', 'medium', 'hard'}, {'e'})
        return exports.peuren_minigames:StartPressureBar(10, 20)
    end
end


-- only for codem inventory
RegisterNetEvent('sf_pearls:client:openStashByClient', function(stashId, slot, weight, stashlabel)
    -- cannot call directly from server because this event required to get source player, so need to call from client player side
    TriggerServerEvent('codem-inventory:server:openstash', stashId, slot, weight, stashlabel)
end)

-- only for old qb-inventory
RegisterNetEvent('sf_pearls:client:openStash-qb-inventory', function(stashId, slot, weight, stashlabel)
    -- stashlabel >> not support in this old version
    TriggerServerEvent('inventory:server:OpenInventory', 'stash', stashId, {maxweight = weight, slots = slot})
    TriggerEvent('inventory:client:SetCurrentStash', stashId)
end)