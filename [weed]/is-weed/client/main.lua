cfg.Prefix = exports[cfg.ExportPrefix]:getSharedObject()

targets = {}
Laboratories = {Enter = {}, Exit = {}, Sale = {}, Ventilation = {}}

RegisterNetEvent(cfg.TriggerPrefix..':Client:OnPlayerLoaded', function()
    PlayerData = cfg.Prefix.Functions.GetPlayerData()
end)

RegisterNetEvent(cfg.TriggerPrefix..':playerLoaded')
AddEventHandler(cfg.TriggerPrefix..':playerLoaded',function()
    PlayerData = cfg.Prefix.GetPlayerData()
end)

CreateThread(function()
    PlayerData = cfg.Prefix.GetPlayerData()

    while not PlayerData.identifier do
        PlayerData = cfg.Prefix.GetPlayerData()
        Wait(5)
    end

    TriggerServerCallback("Weed:Player_Joined", function(result)
        for k, v in pairs(result.Main) do
            targets[k] = {}
            Laboratories.Enter[k] = v.coords.Main
            Laboratories.Exit[k] = {x = v.coords.Main.x - 2.102, y = v.coords.Main.y + 4.266, z = v.coords.Main.z - 26.0}
            Laboratories.Ventilation[k] = {x = v.coords.Ventilation.coords.x, y = v.coords.Ventilation.coords.y, z = v.coords.Ventilation.coords.z, rot = {p = tonumber(v.coords.Ventilation.rotation.p), r = tonumber(v.coords.Ventilation.rotation.r), y = tonumber(v.coords.Ventilation.rotation.y)}, rpm = v.rpm}

            local isWeedPlanted = false

            for pot, value in pairs(v.data.pots) do
                if value.seed then
                    isWeedPlanted = true
                    break
                end
            end

            Laboratories.Ventilation[k].planted = isWeedPlanted

            if not v.player then
                Laboratories.Sale[k] = false                
            end

            if v.door then
                targets[k]["world_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Enter[k].x, Laboratories.Enter[k].y, Laboratories.Enter[k].z), {
                    distance = 10.0,
                    checkVisibility = true,
                    offset = {label = 0.4, target = 0.0},
                    {
                        name = k.." enter",
                        icon = "fa-solid fa-door-open",
                        label = translate("client", "target_enter_lab"),
                        key = "E",
                        duration = 1000,
                        action = function()
                            TriggerServerEvent("Weed:Enter_Interior", k)
                        end
                    }
                })
            end

            targets[k]["interior_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Exit[k].x, Laboratories.Exit[k].y, Laboratories.Exit[k].z), {
                distance = 3.0,
                checkVisibility = false,
                offset = {label = 0.4, target = 0.0},
                {
                    name = k.." exit",
                    icon = "fa-solid fa-door-open",
                    label = translate("client", "target_exit_lab"),
                    key = "E",
                    duration = 1000,
                    action = function()
                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end
                        TriggerServerEvent("Weed:Leave_Interior", k)
                    end
                }
            })
        end

        -- print("Laboratories loaded")

        for _, v in ipairs(result.Keys) do
            targets[v]["world_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Enter[v].x, Laboratories.Enter[v].y, Laboratories.Enter[v].z), {
                distance = 10.0,
                checkVisibility = true,
                offset = {label = 0.4, target = 0.0},
                {
                    name = v.." toggle-door",
                    icon = "fa-solid fa-key",
                    label = translate("client", "target_use_key"),
                    key = "E",
                    duration = 1000,
                    action = function()
                        TriggerServerEvent("Weed:Toggle_Door", v)
                    end
                }
            })

            targets[v]["interior_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Exit[v].x, Laboratories.Exit[v].y, Laboratories.Exit[v].z), {
                distance = 3.0,
                checkVisibility = false,
                offset = {label = 0.4, target = 0.0},
                {
                    name = v.." toggle-door",
                    icon = "fa-solid fa-key",
                    label = translate("client", "target_use_key"),
                    key = "E",
                    duration = 1000,
                    action = function()
                        TriggerServerEvent("Weed:Toggle_Door", v)
                    end
                }
            })
        end

        -- print("Keys loaded")
    end)
end)

CreateThread(function()
    while true do
        local coords = GetEntityCoords(PlayerPedId())
        
        for k, v in pairs(Laboratories.Ventilation) do
            local distance = #(coords - vector3(v.x, v.y, v.z))

            if distance < 100.0 and not v.obj then
                v.obj = Create_Object(cfg.Air_Conditioning, v.x, v.y, v.z, v.rot, false)
            elseif distance > 100.0 and v.obj then
                DeleteEntity(v.obj)
                v.obj = nil
                Ventilation_Inform = false
            elseif distance < rpm_to_distance(v.rpm) and not Ventilation_Inform and not interiorObj then
                -- clientNotify(translate("client", "notify_weed_odor_area"), 3000, "info")
                exports.core_function:Notify(GetPlayerServerId(PlayerId()), 4000, 'hint', translate("client", "notify_weed_odor_area"))
                print('Debug - Hãy báo lại cho Nevada: ', v.z+27)
                if LocalPlayer.state.AdminRank > 0 then
                    print('Admin Debug: Hãy báo lại cho Nevada: ', v.x, v.y, v.z)
                end
                Ventilation_Inform = true
            end
        end

        for k, v in pairs(Laboratories.Sale) do
            local distance = #(coords - vector3(Laboratories.Enter[k].x, Laboratories.Enter[k].y, Laboratories.Enter[k].z))

            if distance < 100.0 and Laboratories.Sale[k] == false then
                Laboratories.Sale[k] = Create_Ped(cfg.sale_ped_model, Laboratories.Enter[k], false)

                SetBlockingOfNonTemporaryEvents(Laboratories.Sale[k], true)
                FreezeEntityPosition(Laboratories.Sale[k], true)
                SetEntityInvincible(Laboratories.Sale[k], true)
                SetPedDiesWhenInjured(Laboratories.Sale[k], false)

                targets[k]["buy_lab"] = exports["inside-interaction"]:AddInteractionEntity(Laboratories.Sale[k], {
                    distance = 10.0,
                    checkVisibility = true,
                    offset = {
                        label = {x = 0.0, y = 0.0, z = 0.75},
                        target = {x = 0.0, y = 0.0, z = 0.0}
                    },
                    {
                        name = k.." buy",
                        icon = "fa-solid fa-comments-dollar",
                        label = translate("client", "target_buy_lab"),
                        key = "E",
                        duration = 1000,
                        action = function()
                            TriggerServerEvent("Weed:Buy_Interaction", k)
                        end
                    }
                })
            elseif distance > 100.0 and Laboratories.Sale[k] then
                DeleteEntity(Laboratories.Sale[k])
                exports["inside-interaction"]:RemoveInteraction(targets[k]["buy_lab"])
                targets[k]["buy_lab"] = nil
                Laboratories.Sale[k] = false
                Ped_Inform = false
            elseif distance < 3.0 and not Ped_Inform then
                Ped_Inform = true
                TriggerServerEvent("Weed:Buy_Offer", k)
            end
        end
        Wait(250)
    end
end)

RegisterNetEvent("Weed:Update_RPM", function(name, currentRPM)
    Laboratories.Ventilation[name].rpm = currentRPM
end)

RegisterNetEvent("Weed:Update_Planted_Weed", function(name, status)
    Laboratories.Ventilation[name].planted = status
end)

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then
        for k, v in pairs(targets) do
            for _, value in pairs(v) do
                exports["inside-interaction"]:RemoveInteraction(value)
            end
        end

        if trash then
            DeleteEntity(trash)
        end

        if pot then
            DeleteEntity(pot)
        end

        if bottle then
            DeleteEntity(bottle)
        end

        if watering_can then
            DeleteEntity(watering_can)
        end

        if packageEntity then
            DeleteEntity(packageEntity)
        end

        if previewVentilation then
            exports["inside-interaction"]:RemoveInteraction(previewVentilation)
            DeleteEntity(previewVentilation)
        end

        if previewHeater1 then
            exports["inside-interaction"]:RemoveInteraction(previewHeater1)
            DeleteEntity(previewHeater1)
            exports["inside-interaction"]:RemoveInteraction(previewHeater2)
            DeleteEntity(previewHeater2)
        end

        if previewWateringCan then
            exports["inside-interaction"]:RemoveInteraction(previewWateringCan)
            DeleteEntity(previewWateringCan)
        end

        if buildPots then
            for k, _ in pairs(buildPots) do
                exports["inside-interaction"]:RemoveInteraction(buildPots[k])
                DeleteEntity(buildPots[k])
            end
        end

        for k, v in pairs(Laboratories.Ventilation) do
            if v.obj then
                DeleteEntity(v.obj)
            end
        end

        if interiorObj then
            TriggerEvent("cd_easytime:PauseSync", false)
            FreezeEntityPosition(PlayerPedId(), false)
            SetEntityCoords(PlayerPedId(), enter.x, enter.y, enter.z)
            for _, v in pairs(interiorObj) do
                DeleteEntity(v)
            end
        end
    end
end)
