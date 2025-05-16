RegisterNetEvent("Weed:Enter_Interior", function(name, data, coords, gotKeys, tookWateringCan)
    LoadingScreen(true)
    Wait(100)
    enter = Laboratories.Enter[name]
    coords.z = coords.z - 25.0
    local ped = PlayerPedId()
    interiorObj = {}

    TriggerEvent("cd_easytime:PauseSync", true, 22)
    FreezeEntityPosition(ped, true)
    SetEntityCoords(ped, Laboratories.Exit[name].x, Laboratories.Exit[name].y, Laboratories.Exit[name].z)

    interiorObj["interior"] = Create_Object("interior", coords.x, coords.y, coords.z, nil, false)
    SetEntityCoords(interiorObj["interior"], coords.x, coords.y, coords.z)

    ObjectAdjustment = {
        ["bin"] = {offset = {x = coords.x - 3.565, y = coords.y + 4.388, z = coords.z - 2.112}, rotation = nil},
        ["desk"] = {offset = {x = coords.x - 4.337, y = coords.y + 1.863, z = coords.z - 2.112}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["chair1"] = {offset = {x = coords.x - 3.352, y = coords.y + 1.047, z = coords.z - 2.112}, rotation = {p = 0.0, r = 0.0, y = -103.0}},
        ["chair2"] = {offset = {x = coords.x - 3.304, y = coords.y + 2.582, z = coords.z - 2.112}, rotation = {p = 0.0, r = 0.0, y = -81.0}},
        ["laptop"] = {offset = {x = coords.x - 4.155, y = coords.y + 1.145, z = coords.z - 1.21}, rotation = {p = 0.0, r = 0.0, y = 92.0}},
        ["sofa"] = {offset = {x = coords.x - 2.940, y = coords.y - 5.039, z = coords.z - 2.130}, rotation = {p = 0.0, r = 0.0, y = 180.0}},
        ["weed_desk"] = {offset = {x = coords.x - 2.951, y = coords.y - 3.897, z = coords.z - 2.130}, rotation = nil},
        ["weed_bag_desk1"] = {offset = {x = coords.x - 2.418, y = coords.y - 4.060, z = coords.z - 1.291}, rotation = {p = 0.0, r = 0.0, y = -35.0}},
        ["weed_bag_desk2"] = {offset = {x = coords.x - 2.470, y = coords.y - 3.723, z = coords.z - 1.291}, rotation = nil},
        ["scale"] = {offset = {x = coords.x - 3.475, y = coords.y - 4.036, z = coords.z - 1.294}, rotation = nil},
        ["water-tank-pallet"] = {offset = {x = coords.x - 4.191, y = coords.y - 0.617, z = coords.z - 2.1}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["water-tank"] = {offset = {x = coords.x - 4.046, y = coords.y - 0.448, z = coords.z - 1.85}, rotation = {p = 0.0, r = 0.0, y = 80.0}},
        ["water_bottle_big"] = {hash = "watercooler_bottle001", offset = {x = coords.x - 4.046, y = coords.y - 0.448, z = coords.z - 0.75}, rotation = nil},
        ["buckets"] = {type = "pickUp", hash = "prop_buckets_02", offset = {x = coords.x - 4.650, y = coords.y - 2.024, z = coords.z - 2.112}, rotation = nil},
        ["carton1"] = {type = "pickUp", hash = "prop_rub_cardpile_07", offset = {x = coords.x - 4.530, y = coords.y + 4.200, z = coords.z - 2.112}, rotation = {p = 0.0, r = 0.0, y = -16.0}},
        ["carton2"] = {type = "pickUp", hash = "prop_rub_boxpile_08", offset = {x = coords.x - 4.601, y = coords.y - 5.026, z = coords.z - 2.112}, rotation = {p = 0.0, r = 0.0, y = 160.0}},
        ["carton3"] = {type = "pickUp", hash = "xm3_prop_xm3_ind_cs_box_01a", offset = {x = coords.x + 6.080, y = coords.y - 4.722, z = coords.z - 2.072}, rotation = {p = 0.0, r = 0.0, y = 91.0}},
        ["broken-bottles"] = {type = "pack", hash = "ng_proc_brkbottle_02d", offset = {x = coords.x + 3.083, y = coords.y - 0.439, z = coords.z - 2.082}, rotation = nil},
        ["chips"] = {type = "pack", hash = "ng_proc_food_chips01b", offset = {x = coords.x + 2.418, y = coords.y - 3.964, z = coords.z - 2.062}, rotation = nil},
        ["ventilation"] = {hash = "prop_wall_vent_02", offset = {x = coords.x + 6.888, y = coords.y - 2.559, z = coords.z - 0.2}, rotation = {p = 0.0, r = 0.0, y = -90.0}},
        ["heater1"] = {hash = "v_ret_fh_radiator", offset = {x = coords.x + 6.744, y = coords.y - 2.107, z = coords.z - 2.07}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["heater2"] = {hash = "v_ret_fh_radiator", offset = {x = coords.x + 6.744, y = coords.y - 3.107, z = coords.z - 2.07}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["weed_bucket"] = {hash = "bkr_prop_weed_bucket_open_01a", offset = {x = coords.x - 2.955, y = coords.y - 3.818, z = coords.z - 1.329}, rotation = nil},
        ["watering_can"] = {hash = "prop_wateringcan", offset = {x = coords.x - 4.539, y = coords.y + 2.936, z = coords.z - 1.21}, rotation = {p = 0.0, r = 0.0, y = -38.0}},
        ["fill_watering_can"] = {hash = "prop_wateringcan", offset = {x = coords.x - 3.308, y = coords.y - 0.624, z = coords.z - 2.03}, rotation = {p = 0.0, r = 0.0, y = -90.0}},
        ["pot1"] = {offset = {x = coords.x + 0.042, y = coords.y - 0.464, z = coords.z - 2.07}, rotation = nil},
        ["pot2"] = {offset = {x = coords.x + 2.221, y = coords.y - 0.464, z = coords.z - 2.07}, rotation = nil},
        ["pot3"] = {offset = {x = coords.x + 3.827, y = coords.y - 0.464, z = coords.z - 2.07}, rotation = nil},
        ["pot4"] = {offset = {x = coords.x + 5.796, y = coords.y - 0.464, z = coords.z - 2.07}, rotation = nil},
        ["pot5"] = {offset = {x = coords.x + 0.042, y = coords.y - 2.583, z = coords.z - 2.07}, rotation = nil},
        ["pot6"] = {offset = {x = coords.x + 2.221, y = coords.y - 2.583, z = coords.z - 2.07}, rotation = nil},
        ["pot7"] = {offset = {x = coords.x + 3.827, y = coords.y - 2.583, z = coords.z - 2.07}, rotation = nil},
        ["pot8"] = {offset = {x = coords.x + 0.042, y = coords.y - 4.604, z = coords.z - 2.07}, rotation = nil},
        ["pot9"] = {offset = {x = coords.x + 2.221, y = coords.y - 4.604, z = coords.z - 2.07}, rotation = nil},
        ["pot10"] = {offset = {x = coords.x + 3.827, y = coords.y - 4.604, z = coords.z - 2.07}, rotation = nil},
        ["pot11"] = {offset = {x = coords.x + 5.796, y = coords.y - 4.604, z = coords.z - 2.07}, rotation = nil},
        ["package1"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.983, z = coords.z - 2.122}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package2"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.435, z = coords.z - 2.122}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package3"] = {offset = {x = coords.x - 4.750, y = coords.y - 1.887, z = coords.z - 2.122}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package4"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.983, z = coords.z - 1.842}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package5"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.435, z = coords.z - 1.842}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package6"] = {offset = {x = coords.x - 4.750, y = coords.y - 1.887, z = coords.z - 1.842}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package7"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.983, z = coords.z - 1.562}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package8"] = {offset = {x = coords.x - 4.750, y = coords.y - 2.435, z = coords.z - 1.562}, rotation = {p = 0.0, r = 0.0, y = 90.0}},
        ["package9"] = {offset = {x = coords.x - 4.750, y = coords.y - 1.887, z = coords.z - 1.562}, rotation = {p = 0.0, r = 0.0, y = 90.0}}               
    }

    interiorObj["bin"] = Create_Object("prop_bin_03a", ObjectAdjustment["bin"].offset.x, ObjectAdjustment["bin"].offset.y, ObjectAdjustment["bin"].offset.z, ObjectAdjustment["bin"].rotation, false)
    interiorObj["desk"] = Create_Object("tr_prop_tr_desk_main_01a", ObjectAdjustment["desk"].offset.x, ObjectAdjustment["desk"].offset.y, ObjectAdjustment["desk"].offset.z, ObjectAdjustment["desk"].rotation, false)
    interiorObj["chair1"] = Create_Object("xm3_prop_xm3_folding_chair_01a", ObjectAdjustment["chair1"].offset.x, ObjectAdjustment["chair1"].offset.y, ObjectAdjustment["chair1"].offset.z, ObjectAdjustment["chair1"].rotation, false)
    interiorObj["chair2"] = Create_Object("xm3_prop_xm3_folding_chair_01a", ObjectAdjustment["chair2"].offset.x, ObjectAdjustment["chair2"].offset.y, ObjectAdjustment["chair2"].offset.z, ObjectAdjustment["chair2"].rotation, false)
    interiorObj["laptop"] = Create_Object("xm_prop_x17_laptop_avon", ObjectAdjustment["laptop"].offset.x, ObjectAdjustment["laptop"].offset.y, ObjectAdjustment["laptop"].offset.z, ObjectAdjustment["laptop"].rotation, false)
    interiorObj["sofa"] = Create_Object("p_v_med_p_sofa_s", ObjectAdjustment["sofa"].offset.x, ObjectAdjustment["sofa"].offset.y, ObjectAdjustment["sofa"].offset.z, ObjectAdjustment["sofa"].rotation, false)
    interiorObj["weed_bag_desk1"] = Create_Object("bkr_prop_weed_bag_pile_01a", ObjectAdjustment["weed_bag_desk1"].offset.x, ObjectAdjustment["weed_bag_desk1"].offset.y, ObjectAdjustment["weed_bag_desk1"].offset.z, ObjectAdjustment["weed_bag_desk1"].rotation, false)
    interiorObj["weed_bag_desk2"] = Create_Object("bkr_prop_weed_bag_pile_01a", ObjectAdjustment["weed_bag_desk2"].offset.x, ObjectAdjustment["weed_bag_desk2"].offset.y, ObjectAdjustment["weed_bag_desk2"].offset.z, ObjectAdjustment["weed_bag_desk2"].rotation, false)
    interiorObj["scale"] = Create_Object("bkr_prop_coke_scale_01", ObjectAdjustment["scale"].offset.x, ObjectAdjustment["scale"].offset.y, ObjectAdjustment["scale"].offset.z, ObjectAdjustment["scale"].rotation, false)
    interiorObj["weed_bucket"] = Create_Object("bkr_prop_weed_bucket_open_01a", ObjectAdjustment["weed_bucket"].offset.x, ObjectAdjustment["weed_bucket"].offset.y, ObjectAdjustment["weed_bucket"].offset.z, ObjectAdjustment["weed_bucket"].rotation, false)
    interiorObj["weed_desk"] = Create_Object("prop_ven_market_table1", ObjectAdjustment["weed_desk"].offset.x, ObjectAdjustment["weed_desk"].offset.y, ObjectAdjustment["weed_desk"].offset.z, ObjectAdjustment["weed_desk"].rotation, false)
    interiorObj["water-tank-pallet"] = Create_Object("prop_pallet_01a", ObjectAdjustment["water-tank-pallet"].offset.x, ObjectAdjustment["water-tank-pallet"].offset.y, ObjectAdjustment["water-tank-pallet"].offset.z, ObjectAdjustment["water-tank-pallet"].rotation, false)
    interiorObj["water-tank"] = Create_Object("prop_watercrate_01", ObjectAdjustment["water-tank"].offset.x, ObjectAdjustment["water-tank"].offset.y, ObjectAdjustment["water-tank"].offset.z, ObjectAdjustment["water-tank"].rotation, false)

    while not data do
        Wait(5)
    end

    if data.cleaning then
        for _, v in pairs(data.cleaning) do
            interiorObj[v] = Create_Object(ObjectAdjustment[v].hash, ObjectAdjustment[v].offset.x, ObjectAdjustment[v].offset.y, ObjectAdjustment[v].offset.z, ObjectAdjustment[v].rotation, false)

            targets[name][v] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[v], {
                distance = 3.0,
                checkVisibility = false,
                offset = {
                    label = {x = 0.0, y = 0.0, z = 0.2},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
                {
                    name = name.." "..v,
                    icon = "fa-solid fa-hand-sparkles",
                    label = translate("client", "target_cleaning_trash"),
                    key = "E",
                    duration = 1000,
                    action = function()
                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end
                        TriggerServerEvent("Weed:Cleaning_Took_Trash", name, v)
                    end
                },
            })
        end
    else
        if data.ventilation.item then
            interiorObj["ventilation"] = Create_Object(ObjectAdjustment["ventilation"].hash, ObjectAdjustment["ventilation"].offset.x, ObjectAdjustment["ventilation"].offset.y, ObjectAdjustment["ventilation"].offset.z, ObjectAdjustment["ventilation"].rotation, false)
        end

        if data.heater.item then
            interiorObj["heater1"] = Create_Object(ObjectAdjustment["heater1"].hash, ObjectAdjustment["heater1"].offset.x, ObjectAdjustment["heater1"].offset.y, ObjectAdjustment["heater1"].offset.z, ObjectAdjustment["heater1"].rotation, false)
            interiorObj["heater2"] = Create_Object(ObjectAdjustment["heater2"].hash, ObjectAdjustment["heater2"].offset.x, ObjectAdjustment["heater2"].offset.y, ObjectAdjustment["heater2"].offset.z, ObjectAdjustment["heater2"].rotation, false)
        end
        
        if data.watering_can.capacity and not tookWateringCan then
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
                        if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end

                        TriggerServerEvent("Weed:Take_Watering_Can", name)
                    end
                },
            })
        end

        for k, v in pairs(data.pots) do
            if v.item and not v.seed then
                interiorObj[k] = Create_Object(tostring(cfg.Pot[1]), ObjectAdjustment[k].offset.x, ObjectAdjustment[k].offset.y, ObjectAdjustment[k].offset.z, ObjectAdjustment[k].rotation, false)
            elseif v.item and v.seed then                
                interiorObj[k] = Create_Object(cfg.Pot[v.prop], ObjectAdjustment[k].offset.x, ObjectAdjustment[k].offset.y, ObjectAdjustment[k].offset.z, ObjectAdjustment[k].rotation, false)

                targets[name][k] = exports["inside-interaction"]:AddInteractionEntity(interiorObj[k], {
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

                if v.prop ~= 1 then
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
        end

        if data.order and not data.order.cooldown and not data.order.current_cooldown then
            for i, v in ipairs(data.order.packages) do
                local package = "package"..i
                interiorObj[package] = Create_Object(v.hash, ObjectAdjustment[package].offset.x, ObjectAdjustment[package].offset.y, ObjectAdjustment[package].offset.z, ObjectAdjustment[package].rotation, false)
        
                if i == #data.order.packages then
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
        end
    end

    if gotKeys then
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
                    if trash or pot or watering_can or packageEntity then clientNotify(translate("client", "notify_error_1"), 2500, "error") return end

                    toggleLaptop(true, name)
                end
            },
        })
    end

    targets[name]["water-tank"] = exports["inside-interaction"]:AddInteractionEntity(interiorObj["water-tank"], {
        distance = 3.0,
        checkVisibility = false,
        offset = {
            label = {x = 0.0, y = 0.0, z = 1.3},
            target = {x = 0.0, y = 0.0, z = 1.1}
        },
        {
            name = name.." water-tank",
            icon = "fa-solid fa-glass-water-droplet",
            label = translate("client", "target_water_tank_check"),
            key = "E",
            duration = 1000,
            action = function()
                if usingPart and usingPart ~= "water_tank" then return end

                local tank_coords = GetEntityCoords(interiorObj["water-tank"])

                TriggerServerCallback("Weed:Get_Water_Tank", function(capacity)
                    togglePartUI("water_tank", capacity)
                end, name)

                while true do
                    local ped_coords = GetEntityCoords(ped)
                    local distance = #(ped_coords - tank_coords)

                    if distance > 2.0 then
                        togglePartUI()
                        break
                    end
                    Wait(5)
                end
            end
        },
    })

    FreezeEntityPosition(ped, false)

    Wait(2000)
    LoadingScreen(false)
end)

RegisterNetEvent("Weed:Leave_Interior", function(name)
    LoadingScreen(true)
    Wait(100)

    local ped = PlayerPedId()

    TriggerEvent("cd_easytime:PauseSync", false)

    for k, v in pairs(targets[name]) do
        if k ~= "world_door" and k ~= "interior_door" then
            exports["inside-interaction"]:RemoveInteraction(v)
            targets[name][k] = nil
        end
    end

    for _, v in pairs(interiorObj) do
        DeleteObject(v)
    end

    FreezeEntityPosition(ped, true)
    SetEntityCoords(ped, enter.x, enter.y, enter.z)
    FreezeEntityPosition(ped, false)
    interiorObj = nil
    enter = nil

    Wait(2000)
    LoadingScreen(false)
end)

function LoadingScreen(showUI)
    SetNuiFocus(showUI)
    SendNUIMessage({
        action = "showLoadingScreen",
        showUI = showUI
    })
end