RegisterNetEvent("Weed:Bought_Laboratory", function(name, CID)
    if DoesEntityExist(Laboratories.Sale[name]) then
        exports["inside-interaction"]:RemoveInteraction(targets[name]["buy_lab"])
        targets[name]["buy_lab"] = nil
        DeleteEntity(Laboratories.Sale[name])
    end
    Laboratories.Sale[name] = nil

    if CID == PlayerData.identifier then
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

        local ped = PlayerPedId()
        local entity = Create_Ped(cfg.sale_ped_model, Laboratories.Enter[name], true)

        SetEntityHeading(ped, Face_To_Face(ped, entity))
        SetEntityHeading(entity, Face_To_Face(entity, ped))

        local dict, anim = "mp_common", "givetake1_a"

        loadAnimDict(dict)
        playAnim(ped, dict, anim, 0)
        playAnim(entity, dict, anim, 0)
        local CashObj = CreateObject(GetHashKey('prop_anim_cash_pile_01'), 0.0, 0.0, 0.0, true, true, false)
        AttachEntityToEntity(CashObj, ped, GetPedBoneIndex(ped,  57005), 0.1, 0.01, -0.02, 0.0, 0.0, -90.0, false, true, false, false, 0, true)

        progressBar({title = translate("client", "progress_buy_lab"), duration = 1000, icon = "fa-solid fa-comments-dollar", cannotMove = true, cancelable = false})

        DetachEntity(CashObj, true, true)
        AttachEntityToEntity(CashObj, entity, GetPedBoneIndex(entity,  57005), 0.1, 0.01, -0.02, 0.0, 0.0, -90.0, false, true, false, false, 0, true)
        Wait(1500)
        TriggerServerEvent("Weed:Chat_Message", translate("client", "chat_business_man"), translate("client", "chat_buy_lab_success_1"), GetEntityCoords(entity))
        DeleteObject(CashObj)
        SetBlockingOfNonTemporaryEvents(entity, false)
        FreezeEntityPosition(entity, false)
        SetEntityInvincible(entity, false)
        SetPedDiesWhenInjured(entity, true)
        SetPedAsNoLongerNeeded(entity)
        Wait(1000)
        TriggerServerEvent("Weed:Chat_Message", translate("client", "chat_business_man"), translate("client", "chat_buy_lab_success_2"), GetEntityCoords(entity))
        Wait(5000)
        DeleteEntity(entity)
    end
end)