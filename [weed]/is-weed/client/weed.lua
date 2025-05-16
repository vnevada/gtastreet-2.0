RegisterNetEvent("Weed:Get_Nearest_Pot", function(name, item)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local pot_coords = {}

    for k, v in pairs(interiorObj) do
        local isPot = string.sub(k, 1, 3) == "pot"

        if isPot then
            local distance = #(coords - GetEntityCoords(interiorObj[k])) 
            pot_coords[k] = distance
        end
    end

    local nearest = {distance = 1000, pot = nil}

    for k, v in pairs(pot_coords) do
        if nearest.distance > v then
            nearest.distance = v
            nearest.pot = k
        end
    end

    if nearest.distance <= 1.5 then
        TriggerServerEvent("Weed:Pot_Plant_Seed", name, item, nearest.pot) 
    else
        clientNotify(translate("client", "notify_plant_error_1"), 3500, "error")
    end
end)

RegisterNetEvent("Weed:Pot_Plant_Seed", function(name, CID, pot)
    if PlayerData.identifier == CID then
        local ped = PlayerPedId()
        SetEntityHeading(ped, Face_To_Face(ped, interiorObj[pot]))
        TaskStartScenarioInPlace(ped, "WORLD_HUMAN_GARDENER_PLANT", 0, true)
        progressBar({title = translate("client", "progress_plant_seed"), duration = 8000, icon = "fa-solid fa-seedling", cannotMove = true, cancelable = false})
        ClearPedTasks(ped)
    end

    targets[name][pot] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[pot], {
        distance = 3.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 0.2},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        {
            name = name.." "..pot,
            icon = "fa-solid fa-seedling",
            label = translate("client", "target_plant_destroy"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerEvent("Weed:Pot_Delete_Seed", name, pot)
            end
        },
        {
            name = name.." "..pot,
            icon = "fa-solid fa-cannabis",
            label = translate("client", "target_plant_check"),
            key = "E",
            duration = 1000,
            action = function()
                local weed_coords = GetEntityCoords(interiorObj[pot])

                TriggerServerCallback("Weed:Get_Weed", function(data)
                    toggleWeedUI(pot, data)
                end, name, pot)

                while true do
                    local ped_coords = GetEntityCoords(PlayerPedId())
                    local distance = #(ped_coords - weed_coords)

                    if distance > 1.5 then
                        toggleWeedUI()
                        break
                    end
                    Wait(5)
                end
            end
        }
    })
end)

RegisterNetEvent("Weed:Pot_Delete_Seed", function(name, pot)
    if trash or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end

    local ped = PlayerPedId()
    SetEntityHeading(ped, Face_To_Face(ped, interiorObj[pot]))
    TaskStartScenarioInPlace(ped, "WORLD_HUMAN_GARDENER_PLANT", 0, true)
    progressBar({title = translate("client", "progress_plant_destroy"), duration = 8000, icon = "fa-solid fa-seedling", cannotMove = true, cancelable = false})
    ClearPedTasks(ped)
    TriggerServerEvent("Weed:Pot_Delete_Seed", name, pot)
end)

RegisterNetEvent("Weed:Update_Plant", function(name, pot, prop)
    local ped = PlayerPedId()

    DeleteEntity(interiorObj[pot])
    interiorObj[pot] = Create_Object(cfg.Pot[prop], ObjectAdjustment[pot].offset.x, ObjectAdjustment[pot].offset.y, ObjectAdjustment[pot].offset.z, ObjectAdjustment[pot].rotation, false)

    targets[name][pot] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[pot], {
        distance = 3.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 0.2},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        {
            name = name.." "..pot,
            icon = "fa-solid fa-cannabis",
            label = translate("client", "target_plant_check"),
            key = "E",
            duration = 1000,
            action = function()
                local weed_coords = GetEntityCoords(interiorObj[pot])

                TriggerServerCallback("Weed:Get_Weed", function(data)
                    toggleWeedUI(pot, data)
                end, name, pot)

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
        exports["inside-interaction"]:AddInteractionEntity(interiorObj[pot], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.2},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            {
                name = name.." "..pot,
                icon = "fa-solid fa-cannabis",
                label = translate("client", "target_plant_cut"),
                key = "E",
                duration = 1000,
                action = function()
                    TriggerEvent("Weed:Cut_Weed", name, pot)
                end
            },
        })
    else
        exports["inside-interaction"]:AddInteractionEntity(interiorObj[pot], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.2},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            {
                name = name.." "..pot,
                icon = "fa-solid fa-seedling",
                label = translate("client", "target_plant_destroy"),
                key = "E",
                duration = 1000,
                action = function()
                    TriggerEvent("Weed:Pot_Delete_Seed", name, pot)
                end
            },
        })
    end

    if watering_can then
        exports["inside-interaction"]:AddInteractionEntity(interiorObj[pot], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.2},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            {
                name = name.." hydration "..pot,
                icon = "fa-solid fa-cannabis",
                label = translate("client", "target_plant_water"),
                key = "E",
                duration = 1000,
                action = function()
                    TriggerServerEvent("Weed:Water_Seed", name, pot)
                end
            },
        })
    end
end)

RegisterNetEvent("Weed:Remove_Seed", function(pot)
    exports["inside-interaction"]:RemoveInteraction(interiorObj[pot])
    DeleteEntity(interiorObj[pot])
    interiorObj[pot] = Create_Object(cfg.Pot[1], ObjectAdjustment[pot].offset.x, ObjectAdjustment[pot].offset.y, ObjectAdjustment[pot].offset.z, ObjectAdjustment[pot].rotation, false)
end)

RegisterNetEvent("Weed:Remove_Seed_And_Pot", function(pot)
    exports["inside-interaction"]:RemoveInteraction(interiorObj[pot])
    DeleteEntity(interiorObj[pot])
    interiorObj[pot] = nil
end)

RegisterNetEvent("Weed:Cut_Weed", function(name, pot)
    local ped = PlayerPedId()

    local dict, anim = "anim_heist@hs3f@ig11_steal_painting@male@", "ver_02_cutting_bottom_right_to_left"
    loadAnimDict(dict)
    playAnim(ped, dict, anim, 1)

    local x, y, z = table.unpack(GetEntityCoords(ped))
    local object = CreateObject("prop_knife", x, y, z, true)
    AttachEntityToEntity(object, ped, GetPedBoneIndex(ped, 6286), 0.14, 0.14, -0.02, 2.0, 84.0, -14.1, 1, 1, 0, 0, 2, 1)

    local status = progressBar({title = translate("client", "progress_plant_cut"), duration = 1500, icon = "fa-solid fa-scissors", cannotMove = false, cancelable = false})

    DeleteObject(object)
    ClearPedTasks(ped)
    TriggerServerEvent("Weed:Cut_Weed", name, pot)
end)