RegisterNetEvent("Weed:Spawn_Packages", function(name, result)
    for i, v in ipairs(result) do
        local package = "package"..i
        interiorObj[package] = Create_Object(v.hash, ObjectAdjustment[package].offset.x, ObjectAdjustment[package].offset.y, ObjectAdjustment[package].offset.z, ObjectAdjustment[package].rotation, false)

        if i == #result then
            targets[name][package] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[package], {
                distance = 3.0,
                checkVisibility = false,
                offset = {
                    label = {x = 0.0, y = 0.0, z = 0.2},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
                {
                    name = name.." "..package,
                    icon = "fa-solid fa-box",
                    label = translate("client", "target_package_pickup"),
                    key = "E",
                    duration = 1000,
                    action = function()
                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end

                        TriggerServerEvent("Weed:Open_Package", name)
                    end
                },
            })
        end
    end
end)

RegisterNetEvent("Weed:Open_Package", function(name, CID, packageID, hash, item)
    local ped = PlayerPedId()
    local package = "package"..packageID
    local heading = Face_To_Face(ped, interiorObj[package])

    exports["inside-interaction"]:RemoveInteraction(targets[name][package])
    DeleteEntity(interiorObj[package])
    targets[name][package] = nil
    interiorObj[package] = nil

    if packageID > 1 then
        local newPackage = "package"..packageID - 1
        targets[name][newPackage] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[newPackage], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.2},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            {
                name = name.." "..newPackage,
                icon = "fa-solid fa-box",
                label = translate("client", "target_package_pickup"),
                key = "E",
                duration = 1000,
                action = function()
                    if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end

                    TriggerServerEvent("Weed:Open_Package", name)
                end
            },
        })
    end

    if PlayerData.identifier == CID then
        local ped_coords = GetEntityCoords(ped)

        SetEntityHeading(ped, heading)
        local dict, anim = "anim@heists@load_box", "lift_box"
        loadAnimDict(dict) 
        playAnim(ped, dict, anim, 50)

        packageEntity = Create_Object(hash, ped_coords.x, ped_coords.y, ped_coords.z, nil, true)
        AttachEntityToEntity(packageEntity, ped, GetPedBoneIndex(ped, 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
    
        local dict, anim = "anim@heists@box_carry@", "idle"
    
        loadAnimDict(dict) 
        playAnim(ped, dict, anim, 50)

        clientNotify(translate("client", "notify_package_1"), 2500, "success")

        while true do
            Wait(5)
            if IsControlJustReleased(0, 18) or IsDisabledControlJustReleased(0, 18) then
                TaskStartScenarioInPlace(ped, "CODE_HUMAN_MEDIC_TEND_TO_DEAD", 0, true)

                progressBar({title = translate("client", "progress_package_1"), duration = 1000, icon = "fa-solid fa-box", cannotMove = true, cancelable = false})

                local offset = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.5, 0.0)
                DetachEntity(packageEntity, true, true)
                SetEntityCoords(packageEntity, offset.x, offset.y, offset.z)
                SetEntityHeading(packageEntity, Face_To_Face(packageEntity, ped))
                PlaceObjectOnGroundProperly(packageEntity)

                progressBar({title = translate("client", "progress_package_2"), duration = 1000, icon = "fa-solid fa-box-open", cannotMove = true, cancelable = false})

                progressBar({title = translate("client", "progress_package_2"), duration = 1000, icon = "fa-solid fa-box-open", cannotMove = true, cancelable = false})

                clientNotify(translate("client", "notify_package_bin"), 3000, "info")
                clientNotify(translate("client", "notify_package_info", item.amount, item.name), 2000, "success")
                ClearPedTasks(ped)
                DeleteEntity(packageEntity)
                packageEntity = Create_Object("prop_paper_box_01", offset.x, offset.y, offset.z, nil, true)
                SetEntityHeading(packageEntity, Face_To_Face(packageEntity, ped) - 90.0)
                PlaceObjectOnGroundProperly(packageEntity)

                progressBar({title = translate("client", "progress_package_3"), duration = 1000, icon = "fa-solid fa-box-open", cannotMove = true, cancelable = false})

                AttachEntityToEntity(packageEntity, ped, GetPedBoneIndex(ped, 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
                local dict, anim = "anim@heists@box_carry@", "idle"
                loadAnimDict(dict) 
                playAnim(ped, dict, anim, 50)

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
                            Wait(1000)
                            DeleteEntity(packageEntity)
                            packageEntity = nil
                            ClearPedTasks(ped)
                        end
                    },
                })
                break
            end
        end
    end
end)