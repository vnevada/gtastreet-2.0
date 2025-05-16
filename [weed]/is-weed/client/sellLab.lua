RegisterNetEvent("Weed:Sell_Laboratory_City", function(name, keys)
    Laboratories.Sale[name] = false

    for _, v in ipairs(keys) do
        if PlayerData.identifier == v.CID then
            exports["inside-interaction"]:RemoveInteraction(targets[name]["world_door"], name.." toggle-door")
            targets[name]["world_door"] = nil
            exports["inside-interaction"]:RemoveInteraction(targets[name]["interior_door"], name.." toggle-door")
        end
    end
end)

RegisterNetEvent("Weed:Sell_Laboratory_Player", function(name, CID, keys)
    for _, v in ipairs(keys) do
        if PlayerData.identifier == v.CID then
            exports["inside-interaction"]:RemoveInteraction(targets[name]["world_door"], name.." toggle-door")
            targets[name]["world_door"] = nil
            exports["inside-interaction"]:RemoveInteraction(targets[name]["interior_door"], name.." toggle-door")
        end
    end

    if PlayerData.identifier == CID then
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
    end
end)