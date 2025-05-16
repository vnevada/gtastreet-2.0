RegisterNetEvent("Weed:Cleaning_Took_Trash", function(name, obj, CID)
    exports["inside-interaction"]:RemoveInteraction(targets[name][obj])
    targets[name][obj] = nil
    DeleteEntity(interiorObj[obj])
    interiorObj[obj] = nil

    if PlayerData.identifier == CID then
        local ped = PlayerPedId()
        local type = ObjectAdjustment[obj].type

        if type == "pickUp" then
            trash = Create_Object(ObjectAdjustment[obj].hash, ObjectAdjustment[obj].offset.x, ObjectAdjustment[obj].offset.y, ObjectAdjustment[obj].offset.z, ObjectAdjustment[obj].rotation, true)

            SetEntityHeading(ped, Face_To_Face(ped, trash))
            local dict, anim = "anim@heists@load_box", "lift_box"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 50)

            progressBar({title = translate("client", "progress_cleaning_pickup"), duration = 3000, icon = "fa-solid fa-hand-sparkles", cannotMove = true, cancelable = false})

            local dict, anim = "anim@heists@box_carry@", "idle"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 50)
            AttachEntityToEntity(trash, ped, GetPedBoneIndex(ped, 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
        elseif type == "pack" then
            trash = Create_Object("hei_prop_heist_binbag", ObjectAdjustment[obj].offset.x, ObjectAdjustment[obj].offset.y, ObjectAdjustment[obj].offset.z, ObjectAdjustment[obj].rotation, true)

            SetEntityHeading(ped, Face_To_Face(ped, trash))
            local dict, anim = "amb@medic@standing@tendtodead@enter", "enter"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 1)

            Wait(GetAnimDuration(dict, anim) * 1000)

            local dict, anim = "amb@medic@standing@tendtodead@idle_a", "idle_a"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 1)

            progressBar({title = translate("client", "progress_cleaning_pack"), duration = 3000, icon = "fa-solid fa-hand-sparkles", cannotMove = true, cancelable = false})

            local dict, anim = "amb@medic@standing@tendtodead@exit", "exit"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 1)
            Wait(GetAnimDuration(dict, anim) * 1000)
            ClearPedTasks(ped)

            local dict, anim = "anim@move_m@trash", "pickup"
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 1)
            Wait(GetAnimDuration(dict, anim) * 1000)
            ClearPedTasks(ped)

            AttachEntityToEntity(trash, ped, GetPedBoneIndex(ped, 57005), 0.12, 0.0, 0.00, 25.0, 270.0, 180.0, true, true, false, true, 1, true)
            local dict, anim = 'anim@heists@narcotics@trash', 'walk'
            loadAnimDict(dict) 
            playAnim(ped, dict, anim, 49)
        end

        clientNotify(translate("client", "notify_cleaning_1"), 2500, "info")

        targets[name]["bin"] = exports["inside-interaction"]:AddInteractionEntity(interiorObj["bin"], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.9},
                target = {x = 0.0, y = 0.0, z = 0.7}
            },
            {
                name = name.." bin",
                icon = "fa-solid fa-dumpster",
                label = translate("client", "target_cleaning_bin"),
                key = "E",
                duration = 2000,
                action = function()
                    exports["inside-interaction"]:RemoveInteraction(targets[name]["bin"])
                    targets[name]["bin"] = nil

                    local dict, anim = "anim@heists@narcotics@trash", "throw_b"
                    loadAnimDict(dict) 
                    playAnim(ped, dict, anim, 50)
                    TriggerServerEvent("Weed:Cleaning_Delete_Trash", name)
                    Wait(1000)
                    DeleteEntity(trash)
                    trash = nil
                    ClearPedTasks(ped)
                end
            },
        })
    end
end)