Config = {}

Config.framework = GetResourceState("es_extended") == "started" and "ESX" or "QBCORE"  ---- 'ESX OR QBCORE'

Config.TargetSystem = GetResourceState("ox_target") == "started" and "ox" or "qb" --- ox , qb or custom

Config.SQLPlugin = 'oxmysql' -- or 'ghmattisql' or 'mysql-async'

Config.DataType = GetResourceState("es_extended") == "started" and "vehicle_core"  -- or 'owned_vehicles', 'player_vehicles'

Config.DebugMode = true

Config.DrawUi = 'ox' ---- ox , qb or custom

Config.saveDataBase = true ---- save mods in database

Config.Logs = {
    Enable = true,
    Name   = 'Tunershop',
    Hooks  = 'https://discord.com/api/webhooks/1305407677609938964/b-3DmMtjCVXVEUvI0hoSm0HqCTJAShhRwKD4jSqaOvpMYwr2dJnUypujE-gDKyVc03Xf'
}

Config.Columns = { ---- !! Database settings !!
    identifier = GetResourceState("es_extended") == "started" and "owner" or 'citizenid', -- for esx 'owner', 'citizenid' or custom
    plate = 'plate',
    vehicle = GetResourceState("es_extended") == "started" and 'mods' -- for esx 'vehicle', 'mods' or custom
}

Config.notifytype = GetResourceState("es_extended") == "started" and "oxnotify" or "qbnotify"  --- "oxnotify" , "esxnotify", "qbnotify"

Config.Settings = {
    repair = {label = 'Repair', price = 1000},
    clean = {label = 'Clean', price = 200},
    color1 = {label = 'Color 1', price = 50},
    color2 = {label = 'Color 2', price = 50},
    neonColor = {label = 'Neon Color', price = 50},
    smokeColor = {label = 'Smoke Color', price = 50},
    pearlescent = {label = 'Pearlescent', price = 50},
    wheelColor = {label = 'wheelColor', price = 50},
    extra = {label = 'Extra', price = 100}

}

Config.JobBillPercent = 100  --- %100 If you do 100%, all the money received from the customer goes into the till.


Config.Mechanics = {
    ['1'] = {
        label = 'Tuner Auto Shop', -- Garage / Mechanic name
        opentype = 'target', -- 'drawtext' or 'target'
        opensettings = {
            targetsize = 2.0,
            drawtextsize = 2.0,
            targettext = 'Open Mechanic', -- Text for qb-target
            drawtext = 'Mechanic', -- Text for drawtext
            settingsdrawtext = 'Mechanic Settings',
            key = 'E' -- Key for drawtext
        },
        blips = {
            sprite = 488, -- Blip icon
            color = 2,   -- Blip color
            scale = 0.8, -- Blip size
            label = "Tuner Auto Shop",-- Blip label
            coord = vector3(828.68, -2010.84, 29.34)
        },
        coords = {
            vector4(818.50, -1993.51, 29.49, 86.43),
            vector4(819.40, -1984.92, 29.49, 83.44),
            vector4(843.83, -2018.93, 24.96, 351.93), -- Mechanic interaction point
            -- Add more vector4 if needed for multiple mechanic points
        },
        settingscoord = vector4(814.68, -2036.04, 35.24, 239.06), -- Mechanic settings point
        job_access = {
            ['tuner'] = 0, -- Access grade for normal mechanic menu
            -- ['police'] = 3, -- Example: police grade 3 can access mechanic menu
            -- -- Leave empty for everyone to access
        },
        settings_access = {
            ['tuner'] = 2, -- Access grade for mechanic settings menu
            -- Leave empty or omit to restrict settings menu
        },
        mechanicvault = true,
        mechanicmaxvault = 10000000,
        vehiclevaluepercent = 0.1,
        vehiclevalue = false,
        enablediscount = false,
        handlingsettings = false,
        freeupgradeclass = {
            [18] = true, -- emergency class , ex. police, ambulance vehicle.
	        [19] = true, -- military class
        }
    },


    -- ['2'] = {
    --     label = 'Los Santos Mechanic Premium', -- Garage / Mechanic name
    --     opentype = 'target', -- 'drawtext' or 'target'
    --     opensettings = {
    --         targetsize = 2.0,
    --         drawtextsize = 2.0,
    --         targettext = 'Open Mechanic', -- Text for qb-target
    --         drawtext = 'Mechanic', -- Text for drawtext
    --         settingsdrawtext = 'Mechanic Settings',
    --         key = 'E' -- Key for drawtext
    --     },
    --     blips = {
    --         sprite = 446, -- Blip icon
    --         color = 4,   -- Blip color
    --         scale = 0.6, -- Blip size
    --         label = "Los Santos Mechanic Premium",-- Blip label
    --         coord = vector3(-338.676910, -138.421982, 38.580933)
    --     },
    --     coords = {
    --         vector4(-338.676910, -138.421982, 38.580933, 0.0), -- Mechanic interaction point
    --         -- Add more vector4 if needed for multiple mechanic points
    --     },
    --     settingscoord = vector4(-345.494507, -131.182419, 39.002197, 85.03), -- Mechanic settings point
    --     job_access = {
    --         ['mechanic'] = 0, -- Access grade for normal mechanic menu
    --         ['police'] = 3, -- Example: police grade 3 can access mechanic menu
    --         -- Leave empty for everyone to access
    --     },
    --     settings_access = {
    --         ['mechanic'] = 1, -- Access grade for mechanic settings menu
    --         -- Leave empty or omit to restrict settings menu
    --     },
    --     mechanicvault = true,
    --     mechanicmaxvault = 100000,
    --     vehiclevaluepercent = 0.1,
    --     vehiclevalue = false,
    --     enablediscount = false,
    --     handlingsettings = true,
    --     freeupgradeclass = {
    --         [18] = true, -- emergency class , ex. police, ambulance vehicle.
	--         [19] = true, -- military class
    --     }
    -- }
}



Config.VehicleValueList = { 
	[1] = {model = 'zentorno', value = 100000},
}



function SetupTarget(k, mechanic)
  
    for i, coords in ipairs(mechanic.coords) do
        if Config.TargetSystem == "ox" then
            local zone = exports.ox_target:addSphereZone({
                coords = vec3(coords.x, coords.y, coords.z),
                radius = mechanic.opensettings.targetsize or 2.0,
                debug = false,
                drawSprite = true,
                options = {
                    {
                        name = "mechanic_menu_"..k.."_"..i,
                        icon = 'fa-solid fa-tools',
                        label = mechanic.opensettings.targettext,
                        onSelect = function()
                            TriggerEvent("bp_mechanic:openMenu", k)
                        end
                    }
                }
            })
            table.insert(MechanicZones, zone)

        elseif Config.TargetSystem == "qb" then
            local zoneId = "mechanic_"..k.."_"..i
            exports['qb-target']:AddBoxZone(zoneId, vector3(coords.x, coords.y, coords.z), 2.0, 2.0, {
                name = zoneId,
                heading = coords.w,
                debugPoly = false,
                minZ = coords.z - 1.0,
                maxZ = coords.z + 1.0
            }, {
                options = {
                    {
                        icon = 'fa-solid fa-tools',
                        label = mechanic.opensettings.targettext,
                        action = function()
                            TriggerEvent("bp_mechanic:openMenu", k)
                        end
                    }
                },
                distance = mechanic.opensettings.targetsize or 2.0
            })
            table.insert(MechanicZones, zoneId)
        end
    end

    
    if mechanic.settingscoord then
        local s = mechanic.settingscoord
        if Config.TargetSystem == "ox" then
            local zone = exports.ox_target:addSphereZone({
                coords = vec3(s.x, s.y, s.z),
                radius = 2.0,
                debug = false,
                drawSprite = true,
                options = {
                    {
                        name = "mechanic_settings_"..k,
                        icon = 'fa-solid fa-gear',
                        label = "Mechanic Settings",
                        onSelect = function()
                            TriggerEvent("bp_mechanic:openSettings", k)
                        end
                    }
                }
            })
            table.insert(MechanicZones, zone)
        elseif Config.TargetSystem == "qb" then
            local zoneId = "mechanic_settings_"..k
            exports['qb-target']:AddBoxZone(zoneId, vector3(s.x, s.y, s.z), 2.0, 2.0, {
                name = zoneId,
                heading = s.w,
                debugPoly = false,
                minZ = s.z - 1.0,
                maxZ = s.z + 1.0
            }, {
                options = {
                    {
                        icon = 'fa-solid fa-gear',
                        label = "Mechanic Settings",
                        action = function()
                            TriggerEvent("bp_mechanic:openSettings", k)
                        end
                    }
                },
                distance = 2.0
            })
            table.insert(MechanicZones, zoneId)
        end
    end
end


Config.Notifys = {
    ["joberror"] = "Bạn không có công việc hợp lệ.",
    ["noinvehicle"] = "Bạn phải ở trong xe để sử dụng chức năng này.",
    ["freecamon"] = "Chế độ Freecam đã bật. Bạn có thể thấy các nút ở góc dưới bên phải.",
    ["nomoney"] = "Bạn không có đủ tiền.",
    ["noconfirmbill"] = "Người kia đã từ chối hóa đơn.",
    ["confirmbill"] = "Thanh toán hóa đơn thành công.",
    ["safemaxprice"] = "Đã vượt quá giới hạn an toàn!",
    ["successdeposit"] = "Nạp tiền thành công!",
    ["successwithdraw"] = "Rút tiền thành công!",
    ["restarting"] = "Cài đặt và danh sách đã được đặt lại.",
    ["partbuy"] = "Mua phụ tùng",
    ["partbuycustomer"] = "Mua phụ tùng (Khách hàng)",
    ["deposit"] = "Nạp tiền",
    ["withdraw"] = "Rút tiền",
    ["driver"] = "Bạn phải ngồi ghế lái!",
    ["tyresmokeon"] = "Khói bánh xe ĐÃ BẬT!",
    ["tyresmokeoff"] = "Khói bánh xe ĐÃ TẮT!",
    ["bulletprofon"] = "Lốp chống đạn ĐÃ LẮP",
    ["bulletprofoff"] = "Lốp chống đạn ĐÃ GỠ",
    ["driftwheelon"] = "Lốp drift ĐÃ BẬT",
    ["driftwheeloff"] = "Lốp drift ĐÃ GỠ",
}

Config.ModsName = {
    ['color1'] = 'Màu chính',
    ['color2'] = 'Màu phụ',
    ['pearlescentColor'] = 'Màu ngọc trai',
    ['wheelColor'] = 'Màu mâm',
    ['interiorColor'] = 'Màu nội thất',
    ['dashboardColor'] = 'Màu táp lô',

    ['modSpoilers'] = 'Cánh gió',
    ['modFrontBumper'] = 'Cản trước',
    ['modRearBumper'] = 'Cản sau',
    ['modSideSkirt'] = 'Sườn xe',
    ['modExhaust'] = 'Ống xả',
    ['modFrame'] = 'Khung',
    ['modGrille'] = 'Lưới tản nhiệt',
    ['modHood'] = 'Nắp capo',
    ['modFender'] = 'Máng chắn bùn',
    ['modRightFender'] = 'Máng chắn bùn phải',
    ['modRoof'] = 'Mui xe',

    ['modEngine'] = 'Động cơ',
    ['modBrakes'] = 'Phanh',
    ['modTransmission'] = 'Hộp số',
    ['modHorns'] = 'Còi',
    ['modSuspension'] = 'Hệ thống treo',
    ['modArmor'] = 'Giáp',
    ['modTurbo'] = 'Turbo',

    ['modAPlate'] = 'Biển số A',
    ['modPlateHolder'] = 'Khung biển số',
    ['modVanityPlate'] = 'Biển số trang trí',
    ['plate'] = 'Biển số xe',
    ['plateIndex'] = 'Loại biển số',

    ['modTrimA'] = 'Nội thất Trim A',
    ['modTrimB'] = 'Nội thất Trim B',
    ['modOrnaments'] = 'Đồ trang trí',
    ['modDashboard'] = 'Táp lô',
    ['modDial'] = 'Đồng hồ',
    ['modDoorSpeaker'] = 'Loa cửa',
    ['modSeats'] = 'Ghế ngồi',
    ['modSteeringWheel'] = 'Vô lăng',
    ['modShifterLeavers'] = 'Cần số',
    ['modAerials'] = 'Ăng ten',
    ['modArchCover'] = 'Ốp vòm bánh',
    ['modStruts'] = 'Giằng mui',
    ['modTank'] = 'Bình xăng',
    ['modWindows'] = 'Kính xe',
    ['modLivery'] = 'Tem trang trí',
    ['modRoofLivery'] = 'Tem mui',

    ['modEngineBlock'] = 'Khối động cơ',
    ['modAirFilter'] = 'Lọc gió',
    ['modLightbar'] = 'Đèn cảnh báo',

    ['wheels'] = 'Loại mâm',
    ['modFrontWheels'] = 'Mâm trước',
    ['modBackWheels'] = 'Mâm sau',
    ['modCustomFrontWheels'] = 'Mâm trước tuỳ chỉnh',
    ['modCustomBackWheels'] = 'Mâm sau tuỳ chỉnh',

    ['tyresCanBurst'] = 'Vỏ có thể nổ',
    ['tyreBurst'] = 'Tình trạng vỏ',
    ['tyreSmokeColor'] = 'Màu khói vỏ',

    ['neonEnabled'] = 'Đèn neon bật',
    ['neonColor'] = 'Màu đèn neon',
    ['xenonColor'] = 'Màu đèn xenon',
    ['modXenon'] = 'Đèn xenon',

    ['modSpeakers'] = 'Loa sau',
    ['modTrunk'] = 'Loa cốp sau',

    ['dirtLevel'] = 'Độ bẩn',
    ['bodyHealth'] = 'Tình trạng thân xe',
    ['engineHealth'] = 'Tình trạng động cơ',
    ['tankHealth'] = 'Tình trạng bình xăng',
    ['fuelLevel'] = 'Mức xăng',

    ['displayname'] = 'Tên xe',
    ['model'] = 'Model xe',
    ['type'] = 'Loại phương tiện',
}


function notifycustom(text,time, types)

end