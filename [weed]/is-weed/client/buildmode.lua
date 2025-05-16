RegisterNetEvent("Weed:Montage_Ventilation", function(name)
    local ped = PlayerPedId()

    previewVentilation = Create_Object(ObjectAdjustment["ventilation"].hash, ObjectAdjustment["ventilation"].offset.x, ObjectAdjustment["ventilation"].offset.y, ObjectAdjustment["ventilation"].offset.z, ObjectAdjustment["ventilation"].rotation, false)
    SetEntityAlpha(previewVentilation, 102)

    exports["inside-interaction"]:AddInteractionEntity(previewVentilation, {
        distance = 5.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 0.2},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        {
            name = "preview_ventilation",
            icon = "fa-solid fa-wind",
            label = translate("client", "target_montage_ventilation"),
            key = "E",
            duration = 2000,
            action = function()
                SetEntityHeading(ped, Face_To_Face(ped, previewVentilation))
                exports["inside-interaction"]:RemoveInteraction(previewVentilation)
                DeleteEntity(previewVentilation)
                previewVentilation = nil
                if interiorObj["ventilation"] then return end

                local dict, anim = "amb@prop_human_movie_bulb@base", "base"
                loadAnimDict(dict) 
                playAnim(ped, dict, anim, 2)
                TriggerServerEvent("Weed:Place_Ventilation", name)

                progressBar({title = translate("client", "progress_montage_ventilation"), duration = 3000, icon = "fa-solid fa-wind", cannotMove = true, cancelable = false})

                local dict, anim = "amb@prop_human_movie_bulb@exit", "exit"
                loadAnimDict(dict) 
                playAnim(ped, dict, anim, 0)
                Wait(GetAnimDuration(dict, anim) * 1000)
                ClearPedTasks(ped)
            end
        },
    })

    while not interiorObj["ventilation"] do
        if IsControlJustReleased(2, 202) or IsDisabledControlJustReleased(2, 202) then
            break
        end
        Wait(5)
    end

    if previewVentilation then
        exports["inside-interaction"]:RemoveInteraction(previewVentilation)
        DeleteEntity(previewVentilation)
        previewVentilation = nil
        TriggerServerEvent("Weed:Cancel_Building")
    end
end)

RegisterNetEvent("Weed:Place_Ventilation", function()
    interiorObj["ventilation"] = Create_Object(ObjectAdjustment["ventilation"].hash, ObjectAdjustment["ventilation"].offset.x, ObjectAdjustment["ventilation"].offset.y, ObjectAdjustment["ventilation"].offset.z, ObjectAdjustment["ventilation"].rotation, false)
end)

RegisterNetEvent("Weed:Remove_Ventilation", function()
    DeleteEntity(interiorObj["ventilation"])
    interiorObj["ventilation"] = nil
end)

RegisterNetEvent("Weed:Montage_Heater", function(name)
    local ped = PlayerPedId()

    previewHeater1 = Create_Object(ObjectAdjustment["heater1"].hash, ObjectAdjustment["heater1"].offset.x, ObjectAdjustment["heater1"].offset.y, ObjectAdjustment["heater1"].offset.z, ObjectAdjustment["heater1"].rotation, false)
    SetEntityAlpha(previewHeater1, 102)
    previewHeater2 = Create_Object(ObjectAdjustment["heater2"].hash, ObjectAdjustment["heater2"].offset.x, ObjectAdjustment["heater2"].offset.y, ObjectAdjustment["heater2"].offset.z, ObjectAdjustment["heater2"].rotation, false)
    SetEntityAlpha(previewHeater2, 102)

    exports["inside-interaction"]:AddInteractionEntity(previewHeater1, {
        distance = 5.0,
        checkVisibility = false,
        offset = {
            label = {x = -0.452, y = 0.0, z = 0.6},
            target = {x = -0.452, y = 0.0, z = 0.4}
        },
        {
            name = "preview_heater",
            icon = "fa-solid fa-temperature-high",
            label = translate("client", "target_montage_heater"),
            key = "E",
            duration = 2000,
            action = function()
                SetEntityHeading(ped, Face_To_Coords(ped, {x = ObjectAdjustment["heater1"].offset.x, y = ObjectAdjustment["heater1"].offset.y - 0.452, z = ObjectAdjustment["heater1"].offset.z}))
                exports["inside-interaction"]:RemoveInteraction(previewHeater1)
                DeleteEntity(previewHeater1)
                previewHeater1 = nil
                exports["inside-interaction"]:RemoveInteraction(previewHeater2)
                DeleteEntity(previewHeater2)
                previewHeater2 = nil
                if interiorObj["heater1"] or interiorObj["heater2"] then return end

                local dict, anim = "missheist_agency3aig_23", "urinal_sink_loop"
                loadAnimDict(dict) 
                playAnim(ped, dict, anim, 1)
                TriggerServerEvent("Weed:Place_Heater", name)
                progressBar({title = translate("client", "progress_montage_heater"), duration = 3000, icon = "fa-solid fa-temperature-high", cannotMove = true, cancelable = false})
                ClearPedTasks(ped)
            end
        },
    })

    while not interiorObj["heater1"] do
        if IsControlJustReleased(2, 202) or IsDisabledControlJustReleased(2, 202) then
            break
        end
        Wait(5)
    end

    if previewHeater1 and previewHeater2 then
        exports["inside-interaction"]:RemoveInteraction(previewHeater1)
        DeleteEntity(previewHeater1)
        previewHeater1 = nil
        exports["inside-interaction"]:RemoveInteraction(previewHeater2)
        DeleteEntity(previewHeater2)
        previewHeater2 = nil
        TriggerServerEvent("Weed:Cancel_Building")
    end
end)

RegisterNetEvent("Weed:Place_Heater", function()
    interiorObj["heater1"] = Create_Object(ObjectAdjustment["heater1"].hash, ObjectAdjustment["heater1"].offset.x, ObjectAdjustment["heater1"].offset.y, ObjectAdjustment["heater1"].offset.z, ObjectAdjustment["heater1"].rotation, false)
    interiorObj["heater2"] = Create_Object(ObjectAdjustment["heater2"].hash, ObjectAdjustment["heater2"].offset.x, ObjectAdjustment["heater2"].offset.y, ObjectAdjustment["heater2"].offset.z, ObjectAdjustment["heater2"].rotation, false)
end)

RegisterNetEvent("Weed:Remove_Heater", function()
    DeleteEntity(interiorObj["heater1"])
    DeleteEntity(interiorObj["heater2"])
    interiorObj["heater1"] = nil
    interiorObj["heater2"] = nil
end)

RegisterNetEvent("Weed:Montage_Pot", function(name)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)

    pot = Create_Object("weed_pot_empty", coords.x, coords.y, coords.z, nil, true)
    local dict, anim = "anim@heists@box_carry@", "idle"
    loadAnimDict(dict) 
    playAnim(ped, dict, anim, 50)
    AttachEntityToEntity(pot, ped, GetPedBoneIndex(ped, 57005), 0.2, -0.05, -0.2, 308.95, 237.0, -94.0, 1, 1, 0, 0, 2, 1)

    buildPots = {}

    for k, v in pairs(ObjectAdjustment) do
        local isPot = string.sub(k, 1, 3) == "pot"

        if isPot and not interiorObj[k] then
            local PotID = string.sub(k, 4, #k)

            buildPots["pot"..PotID] = Create_Object("weed_pot_empty", ObjectAdjustment["pot"..PotID].offset.x, ObjectAdjustment["pot"..PotID].offset.y, ObjectAdjustment["pot"..PotID].offset.z, ObjectAdjustment["pot"..PotID].rotation, false)
            SetEntityAlpha(buildPots["pot"..PotID], 102)

            exports["inside-interaction"]:AddInteractionEntity(buildPots["pot"..PotID], {
                distance = 3.0,
                checkVisibility = false,
                offset = {
                    label = {x = 0.0, y = 0.0, z = 0.2},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
                {
                    name = name.." pot"..PotID,
                    icon = "fa-solid fa-cannabis",
                    label = translate("client", "target_montage_pot"),
                    key = "E",
                    duration = 2000,
                    action = function()
                        SetEntityHeading(ped, Face_To_Face(ped, buildPots["pot"..PotID]))
                        for key, _ in pairs(buildPots) do
                            exports["inside-interaction"]:RemoveInteraction(buildPots[key])
                            DeleteEntity(buildPots[key])
                            buildPots[key] = nil
                        end
                        DeleteEntity(pot)
                        pot = nil
                        if interiorObj["pot"..PotID] then return end

                        local dict, anim = "anim@mp_fireworks", "place_firework_2_cylinder"
                        loadAnimDict(dict) 
                        playAnim(ped, dict, anim, 0)
                        TriggerServerEvent("Weed:Place_Pot", name, "pot"..PotID)
                        progressBar({title = translate("client", "progress_montage_pot"), duration = math.floor(GetAnimDuration(dict, anim)) * 1000, icon = "fa-solid fa-cannabis", cannotMove = true, cancelable = false})
                        ClearPedTasks(ped)
                    end
                },
            })            
        end
    end

    while true do
        if IsControlJustReleased(2, 202) or IsDisabledControlJustReleased(2, 202) then
            ClearPedTasks(ped)
            DeleteEntity(pot)
            pot = nil
            for key, _ in pairs(buildPots) do
                exports["inside-interaction"]:RemoveInteraction(buildPots[key])
                DeleteEntity(buildPots[key])
                buildPots[key] = nil
            end
            TriggerServerEvent("Weed:Cancel_Building")
            break
        end
        Wait(5)
    end
end)

RegisterNetEvent("Weed:Place_Pot", function(pot)
    interiorObj[pot] = Create_Object("weed_pot_empty", ObjectAdjustment[pot].offset.x, ObjectAdjustment[pot].offset.y, ObjectAdjustment[pot].offset.z, ObjectAdjustment[pot].rotation, false)
end)

RegisterNetEvent("Weed:Montage_Watering_Can", function(name)
    local ped = PlayerPedId()

    watering_can = Create_Object(ObjectAdjustment["watering_can"].hash, ObjectAdjustment["watering_can"].offset.x, ObjectAdjustment["watering_can"].offset.y, ObjectAdjustment["watering_can"].offset.z, nil, true)
    local dict, anim = "missfbi4prepp1", "_idle_garbage_man"
    loadAnimDict(dict)
    playAnim(ped, dict, anim, 51)

    AttachEntityToEntity(watering_can, ped, GetPedBoneIndex(ped, 6286), 0.15, -0.3, -0.1, -32.0, 73.0, 93.6, 1, 1, 0, 0, 2, 1)

    previewWateringCan = Create_Object(ObjectAdjustment["watering_can"].hash, ObjectAdjustment["watering_can"].offset.x, ObjectAdjustment["watering_can"].offset.y, ObjectAdjustment["watering_can"].offset.z, ObjectAdjustment["watering_can"].rotation, false)
    SetEntityAlpha(previewWateringCan, 102)

    exports["inside-interaction"]:AddInteractionEntity(previewWateringCan, {
        distance = 5.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 0.2},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        {
            name = "preview_watering_can",
            icon = "fa-solid fa-oil-can",
            label = translate("client", "target_montage_watering_can"),
            key = "E",
            duration = 2000,
            action = function()
                SetEntityHeading(ped, Face_To_Face(ped, previewWateringCan))
                exports["inside-interaction"]:RemoveInteraction(previewWateringCan)
                DeleteEntity(previewWateringCan)
                previewWateringCan = nil
                DeleteEntity(watering_can)
                watering_can = nil
                ClearPedTasks(ped)
                if interiorObj["watering_can"] then return end

                local dict, anim = "missheist_agency3aig_23", "urinal_sink_loop"
                loadAnimDict(dict)
                playAnim(ped, dict, anim, 1)
                TriggerServerEvent("Weed:Place_Watering_Can", name)
                progressBar({title = translate("client", "progress_montage_watering_can"), duration = 2000, icon = "fa-solid fa-oil-can", cannotMove = true, cancelable = false})
                ClearPedTasks(ped)
            end
        },
    })

    while not interiorObj["watering_can"] do
        if IsControlJustReleased(2, 202) or IsDisabledControlJustReleased(2, 202) then
            break
        end
        Wait(5)
    end

    if previewWateringCan then
        ClearPedTasks(ped)
        DeleteEntity(watering_can)
        watering_can = nil
        exports["inside-interaction"]:RemoveInteraction(previewWateringCan)
        DeleteEntity(previewWateringCan)
        previewWateringCan = nil
        TriggerServerEvent("Weed:Cancel_Building")
    end
end)

RegisterNetEvent("Weed:Place_Watering_Can", function(name)
    interiorObj["watering_can"] = Create_Object(ObjectAdjustment["watering_can"].hash, ObjectAdjustment["watering_can"].offset.x, ObjectAdjustment["watering_can"].offset.y, ObjectAdjustment["watering_can"].offset.z, ObjectAdjustment["watering_can"].rotation, false)

    targets[name]["watering_can"] = exports["inside-interaction"]:AddInteractionEntity(interiorObj["watering_can"], {
        distance = 3.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 0.2},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        {
            name = name.." watering_can",
            icon = "fa-solid fa-oil-can",
            label = translate("client", "target_take_watering_can"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerServerEvent("Weed:Take_Watering_Can", name)
            end
        },
    })
end)