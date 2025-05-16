RegisterNetEvent("Weed:Create_Door", function(name)
    targets[name]["world_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Enter[name].x, Laboratories.Enter[name].y, Laboratories.Enter[name].z), {
        distance = 10.0,
        checkVisibility = true,
        offset = {label = 0.4, target = 0.0},
        {
            name = name.." enter",
            icon = "fa-solid fa-door-open",
            label = translate("client", "target_enter_lab"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerServerEvent("Weed:Enter_Interior", name)
            end
        }
    })
end)

RegisterNetEvent("Weed:Remove_Door", function(name)
    exports["inside-interaction"]:RemoveInteraction(targets[name]["world_door"], name.." enter")
end)

RegisterNetEvent("Weed:Create_Key", function(name, inInterior)
    targets[name]["world_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Enter[name].x, Laboratories.Enter[name].y, Laboratories.Enter[name].z), {
        distance = 10.0,
        checkVisibility = true,
        offset = {label = 0.4, target = 0.0},
        {
            name = name.." toggle-door",
            icon = "fa-solid fa-key",
            label = translate("client", "target_use_key"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerServerEvent("Weed:Toggle_Door", name)
            end
        }
    })

    targets[name]["interior_door"] = exports["inside-interaction"]:AddInteractionCoords(vector3(Laboratories.Exit[name].x, Laboratories.Exit[name].y, Laboratories.Exit[name].z), {
        distance = 3.0,
        checkVisibility = false,
        offset = {label = 0.4, target = 0.0},
        {
            name = name.." toggle-door",
            icon = "fa-solid fa-key",
            label = translate("client", "target_use_key"),
            key = "E",
            duration = 1000,
            action = function()
                TriggerServerEvent("Weed:Toggle_Door", name)
            end
        }
    })

    if inInterior then
        targets[name]["laptop"] = exports["inside-interaction"]:AddInteractionEntity(interiorObj["laptop"], {
            distance = 3.0,
            checkVisibility = false,
            offset = {
                label = {x = 0.0, y = 0.0, z = 0.2},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            {
                name = name.." laptop",
                icon = "fa-solid fa-laptop",
                label = translate("client", "target_laptop_open"),
                key = "E",
                duration = 1000,
                action = function()
                    toggleLaptop(true, name)
                end
            },
        })
    end
end)

RegisterNetEvent("Weed:Remove_Key", function(name)
    if interiorObj then
        exports["inside-interaction"]:RemoveInteraction(targets[name]["laptop"])
        targets[name]["laptop"] = nil
    end

    if usingLaptop then
        toggleLaptop(false)
    end

    exports["inside-interaction"]:RemoveInteraction(targets[name]["world_door"], name.." toggle-door")
    exports["inside-interaction"]:RemoveInteraction(targets[name]["interior_door"], name.." toggle-door")
end)