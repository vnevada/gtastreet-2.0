RegisterNetEvent("Weed:Fill_Water_Tank", function(name, item)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)

    local distance = #(coords - GetEntityCoords(interiorObj["water-tank"]))

    if distance < 2.0 then
        TriggerServerEvent("Weed:Disable_Fill_Water_Tank", name)
        TriggerServerEvent("Weed:Fill_Water_Tank", name, item)
        bottle = Create_Object(ObjectAdjustment["water_bottle_big"].hash, ObjectAdjustment["water_bottle_big"].offset.x, ObjectAdjustment["water_bottle_big"].offset.y, ObjectAdjustment["water_bottle_big"].offset.z, ObjectAdjustment["water_bottle_big"].rotation, true)
        progressBar({title = translate("client", "progress_water_tank_fill"), duration = 5000, icon = "fa-solid fa-glass-water-droplet", cannotMove = true, cancelable = false})
        
        DeleteEntity(bottle)
        bottle = nil
        TriggerServerEvent("Weed:Enable_Fill_Water_Tank", name)

        if usingPart == "water_tank" then
            TriggerServerCallback("Weed:Get_Water_Tank", function(capacity)
                togglePartUI("water_tank", capacity)
            end, name)
        end
    else
        clientNotify(translate("client", "notify_water_tank_1"), 3500, "error")
    end
end)

RegisterNetEvent("Weed:Take_Watering_Can", function(name, capacity, pots, CID)
    DeleteEntity(interiorObj["watering_can"])
    interiorObj["watering_can"] = nil

    if PlayerData.identifier == CID then
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        watering_can = Create_Object(ObjectAdjustment["watering_can"].hash, ObjectAdjustment["watering_can"].offset.x, ObjectAdjustment["watering_can"].offset.y, ObjectAdjustment["watering_can"].offset.z, nil, true)
        local dict, anim = "missfbi4prepp1", "_idle_garbage_man"
        loadAnimDict(dict)
        playAnim(ped, dict, anim, 51)

        AttachEntityToEntity(watering_can, ped, GetPedBoneIndex(ped, 6286), 0.15, -0.3, -0.1, -32.0, 73.0, 93.6, 1, 1, 0, 0, 2, 1)

        togglePartUI("watering_can", capacity)

        targets[name]["watering_can"] = exports["inside-interaction"]:AddInteractionCoords(vector3(ObjectAdjustment["watering_can"].offset.x, ObjectAdjustment["watering_can"].offset.y, ObjectAdjustment["watering_can"].offset.z), {
            distance = 3.0,
            checkVisibility = false,
            offset = {label = 0.2, target = 0.0},
            {
                name = name.." watering_can",
                icon = "fa-solid fa-oil-can",
                label = translate("client", "target_watering_can_putdown"),
                key = "E",
                duration = 1000,
                action = function()
                    exports["inside-interaction"]:RemoveInteraction(targets[name]["fill_watering_can"])
                    targets[name]["fill_watering_can"] = nil
                    exports["inside-interaction"]:RemoveInteraction(targets[name]["watering_can"])
                    targets[name]["watering_can"] = nil
                    for k, prop in pairs(pots) do
                        exports["inside-interaction"]:RemoveInteraction(targets[name][k])

                        exports["inside-interaction"]:AddInteractionEntity(interiorObj[k], {
                            distance = 3.0,
                            checkVisibility = false,
                            offset = {
                                label = {x = 0.0, y = 0.0, z = 0.2},
                                target = {x = 0.0, y = 0.0, z = 0.0}
                            },
                            {
                                name = name.." "..k,
                                icon = "fa-solid fa-cannabis",
                                label = translate("client", "target_plant_check"),
                                key = "E",
                                duration = 1000,
                                action = function()
                                    if usingWeed and usingWeed ~= k then return end
        
                                    local weed_coords = GetEntityCoords(interiorObj[k])
                    
                                    TriggerServerCallback("Weed:Get_Weed", function(data)
                                        toggleWeedUI(k, data)
                                    end, name, k)
                    
                                    while true do
                                        local ped_coords = GetEntityCoords(ped)
                                        local distance = #(ped_coords - weed_coords)
                    
                                        if distance > 1.5 then
                                            toggleWeedUI()
                                            break
                                        end
                                        Wait(5)
                                    end
                                end
                            },
                        })

                        if prop ~= 1 then
                            exports["inside-interaction"]:AddInteractionEntity(interiorObj[k], {
                                distance = 3.0,
                                checkVisibility = false,
                                offset = {
                                    label = {x = 0.0, y = 0.0, z = 0.2},
                                    target = {x = 0.0, y = 0.0, z = 0.0}
                                },
                                {
                                    name = name.." "..k,
                                    icon = "fa-solid fa-cannabis",
                                    label = translate("client", "target_plant_cut"),
                                    key = "E",
                                    duration = 1000,
                                    action = function()
                                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end
        
                                        TriggerEvent("Weed:Cut_Weed", name, k)
                                    end
                                },
                            })
                        else
                            exports["inside-interaction"]:AddInteractionEntity(interiorObj[k], {
                                distance = 3.0,
                                checkVisibility = false,
                                offset = {
                                    label = {x = 0.0, y = 0.0, z = 0.2},
                                    target = {x = 0.0, y = 0.0, z = 0.0}
                                },
                                {
                                    name = name.." "..k,
                                    icon = "fa-solid fa-seedling",
                                    label = translate("client", "target_plant_destroy"),
                                    key = "E",
                                    duration = 1000,
                                    action = function()
                                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end
        
                                        TriggerEvent("Weed:Pot_Delete_Seed", name, k)
                                    end
                                },
                            })
                        end
                    end
    
                    togglePartUI()

                    TriggerServerEvent("Weed:Put_Watering_Can", name)
                    DeleteEntity(watering_can)
                    watering_can = nil
                    ClearPedTasks(ped)
                end
            }
        })

        targets[name]["fill_watering_can"] = exports["inside-interaction"]:AddInteractionCoords(vector3(ObjectAdjustment["fill_watering_can"].offset.x, ObjectAdjustment["fill_watering_can"].offset.y, ObjectAdjustment["fill_watering_can"].offset.z), {
            distance = 3.0,
            checkVisibility = false,
            offset = {label = 0.2, target = 0.0},
            {
                name = name.." watering_can",
                icon = "fa-solid fa-oil-can",
                label = translate("client", "target_watering_can_fill"),
                key = "E",
                duration = 1000,
                action = function()
                    TriggerServerEvent("Weed:Fill_Watering_Can", name)
                end
            }
        })

        for k, _ in pairs(pots) do
            if interiorObj[k] then
                targets[name][k] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[k], {
                    distance = 3.0,
                    checkVisibility = false,
                    offset = {
                        label = {x = 0.0, y = 0.0, z = 0.2},
                        target = {x = 0.0, y = 0.0, z = 0.0}
                    },
                    {
                        name = name.." hydration "..k,
                        icon = "fa-solid fa-cannabis",
                        label = translate("client", "target_plant_water"),
                        key = "E",
                        duration = 1000,
                        action = function()
                            TriggerServerEvent("Weed:Water_Seed", name, k)
                        end
                    },
                })
            end
        end
    end
end)

RegisterNetEvent("Weed:Fill_Watering_Can", function(name, capacity)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)

    exports["inside-interaction"]:RemoveInteraction(targets[name]["fill_watering_can"])
    targets[name]["fill_watering_can"] = nil
    DetachEntity(watering_can, true, true)
    SetEntityCoords(watering_can, ObjectAdjustment["fill_watering_can"].offset.x, ObjectAdjustment["fill_watering_can"].offset.y, ObjectAdjustment["fill_watering_can"].offset.z)
    SetEntityHeading(watering_can, ObjectAdjustment["fill_watering_can"].rotation.y)
    FreezeEntityPosition(watering_can, true)
    ClearPedTasks(ped)
    TaskStartScenarioInPlace(ped, "CODE_HUMAN_MEDIC_TEND_TO_DEAD", 0, true)
    progressBar({title = translate("client", "progress_watering_can_fill"), duration = 3000, icon = "fa-solid fa-oil-can", cannotMove = true, cancelable = false})
    ClearPedTasks(ped)

    togglePartUI("watering_can", capacity)

    local dict, anim = "missfbi4prepp1", "_idle_garbage_man"
    loadAnimDict(dict)
    playAnim(ped, dict, anim, 51)

    AttachEntityToEntity(watering_can, ped, GetPedBoneIndex(ped, 6286), 0.15, -0.3, -0.1, -32.0, 73.0, 93.6, 1, 1, 0, 0, 2, 1)

    targets[name]["fill_watering_can"] = exports["inside-interaction"]:AddInteractionCoords(vector3(ObjectAdjustment["fill_watering_can"].offset.x, ObjectAdjustment["fill_watering_can"].offset.y, ObjectAdjustment["fill_watering_can"].offset.z), {
        distance = 3.0,
        checkVisibility = false,
        offset = {label = 0.2, target = 0.0},
        {
            name = name.." watering_can",
            icon = "fa-solid fa-oil-can",
            label = translate("client", "target_watering_can_fill"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerServerEvent("Weed:Fill_Watering_Can", name)
            end
        }
    })
end)

RegisterNetEvent("Weed:Water_Seed", function(name, pot, capacity)
    if usingPart == "watering_can" then
        togglePartUI("watering_can", capacity)
    end
    if usingWeed == pot then
        TriggerServerCallback("Weed:Get_Weed", function(data)
            toggleWeedUI(pot, data)
        end, name, pot)
    end

    local ped = PlayerPedId()

    ClearPedTasks(ped)
    local dict, anim = "missfam4", "base"
    loadAnimDict(dict)
    playAnim(ped, dict, anim, 1)

    AttachEntityToEntity(watering_can, ped, GetPedBoneIndex(ped, 36029), 0.10, -0.22, 0.02, -90.0, 0.0, -40.0, true, true, false, true, 1, true)

    progressBar({title = translate("client", "progress_plant_water"), duration = 3000, icon = "fa-solid fa-oil-can", cannotMove = true, cancelable = false})
    
    ClearPedTasks(ped)
    local dict, anim = "missfbi4prepp1", "_idle_garbage_man"
    loadAnimDict(dict)
    playAnim(ped, dict, anim, 51)

    AttachEntityToEntity(watering_can, ped, GetPedBoneIndex(ped, 6286), 0.15, -0.3, -0.1, -32.0, 73.0, 93.6, 1, 1, 0, 0, 2, 1)
end)