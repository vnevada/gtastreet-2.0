Config = {}
Config.Framework = {
    ["Framework"] = "esx", -- esx or qbcore
    ["ResourceName"] = "es_extended", -- es_extended or qb-core or your resource name
    ["NewCore"] = true, -- If you use the new core, set this to true ( esx or qb ). If you are using the old one, make it false and edit the event below according to yourself.
    ["SharedEvent"] = "esx:getSharedObject" -- Event name for old cores.
}

Config.Notification = GetResourceState("es_extended") == "started" and "esx" or GetResourceState("qb-core") == "started" and "qbcore" or GetResourceState("okokNotify") == "started" and "okokNotify" or false
Config.Qs_inventory = GetResourceState("qs-inventory") == "started" and true or false -- If you use qs-inventory, set this to true. If you are not using qs-inventory, make it false.
Config.Ox_inventory = GetResourceState("ox_inventory") == "started" and true or false -- If you use ox-inventory, set this to true. If you are not using ox-inventory, make it false.
Config.Qb_inventory = GetResourceState("qb-inventory") == "started" and true or false -- If you use ox-inventory, set this to true. If you are not using ox-inventory, make it false.
Config.AnalyseProccessingTime = 30 * 1000 -- You can determine how long it takes to analyse a bag of evidence here.
Config.PeopleTakeBulletCase = true -- Make true if you want normal people to be able to collect their own gun bullet cases
Config.TakeBulletCaseDistance = 3.0 -- The distance at which normal people can collect their own gun bullet cases
Config.CaseItemName = "bullet_case" -- The name of the item that will come on it if normal people collect the bullet casing on the ground.
Config.ShowSuspectName = true -- You can set whether the name of the person who fired the weapon appears on the shell casings - [True => The name of the shooter will appear in the analysis result. False => The name of the shooter will appear as "ANONYMOUS" in the analysis result.]
Config.CaseModels = { -- Probe of the shell / bullet case sample to be formed on the ground when fired with a gun
    [`GROUP_MG`] = "w_pi_singleshot_shell",
    [`GROUP_HEAVY`] = "w_pi_singleshot_shell",
    [`GROUP_SNIPER`] = "w_pi_singleshot_shell",
    [`GROUP_RIFLE`] = "w_pi_singleshot_shell",

    [`GROUP_SHOTGUN`] = "w_pi_flaregun_shell",
    [`GROUP_PISTOL`] = "w_pi_singleshoth4_shell",
} 

Config.Jobs = {
    ["police"] = {
        ["menu"] = vector3(440.75, -975.90, 30.65),
        ["target"] = false, -- If you set this option to true, the coords, text and distance variables will be valid for target -- Access and interact with evidence on the ground with target. 
        ["menu_distance"] = 3.0, -- Distance required for menu access
        ["evidence_distance"] = 2.5, -- Distance at which evidence can be seen or interacted with
        ["items"] = {
            ["bag"] = "evidence_bag",
            ["need_bag"] = false,
            ["empty_bag"] = "empty_evidence_bag",
        }
    },
}

Config.Language = {
    ["collectBlood"] = "[E] Collect blood",
    ["clearBlood"] = "[H] Clear blood",

    ["collectBlood_target"] = "Collect Blood",
    ["clearBlood_target"] = "Clear Blood",

    ["collectShell"] = "[E] Collect shell",
    ["clearShell"] = "[H] Clear shell",

    ["unknown"] = "Không xác định",
    ["no_note"] = "Chưa có ghi chú...",
    ["menu_access"] = "[E] Truy cap trang xu ly",
}

Config.Notifications = {
    ["something_wrong"] = {
        ["text"] = "Có gì đó không đúng: %s",
        ["type"] = "error"
    },
    ["need_item"] = {
        ["text"] = "Bạn cần một túi chứng cứ cho việc đó!",
        ["type"] = "error"
    },

    ["id_changed"] = {
        ["text"] = "ID của túi chứng cứ đã được thay đổi thành công.",
        ["type"] = "success"
    },
    ["analyzing_started"] = {
        ["text"] = "Quá trình phân tích đang được xử lý.",
        ["type"] = "success"
    },
    ["analyzing_finished"] = {
        ["text"] = "Phân tích %s với ID đã hoàn thành và được gửi vào lưu trữ.",
        ["type"] = "success"
    },

    ["collect_blood"] = {
        ["text"] = "Mẫu máu đã được thu thập",
        ["type"] = "success"
    },
    ["blood_cleared"] = {
        ["text"] = "Máu đã được dọn dẹp khỏi mặt đất.",
        ["type"] = "success"
    },
    ["collect_case"] = {
        ["text"] = "Vỏ đã được thu thập thành công.",
        ["type"] = "success"
    },
    ["case_cleared"] = {
        ["text"] = "Vỏ đã được dọn dẹp thành công.",
        ["type"] = "success"
    },

    ["archive_added"] = {
        ["text"] = "Chứng cứ đã được lưu trữ thành công",
        ["type"] = "success"
    },
    ["archive_updated"] = {
        ["text"] = "Chứng cứ đã được cập nhật thành công trong lưu trữ.",
        ["type"] = "success"
    },
    ["archive_deleted"] = {
        ["text"] = "Chứng cứ đã được xóa thành công khỏi lưu trữ.",
        ["type"] = "success"
    },
    ["evidence_id_exist"] = {
        ["text"] = "ID chứng cứ đã tồn tại trong lưu trữ.",
        ["type"] = "error"
    },

    ["item_none"] = {
        ["text"] = "Bạn không có đủ vật phẩm cho việc đó %s",
        ["type"] = "error"
    },
    ["wrong_meta"] = {
        ["text"] = "Túi chứng cứ không thuộc về hệ thống này. Đó là lý do nó không hiển thị.",
        ["type"] = "error"
    }
}

Config.SendNotifications = function(title, formatVal)
    local n = formatVal ~= nil and {
        text = Config.Notifications[title].text:format(formatVal),
        type = Config.Notifications[title].type
    } or Config.Notifications[title]

    if Config.Notification == "qbcore" then
        TriggerEvent('QBCore:Notify', n.text, n.type, 2500)
    elseif Config.Notification == "esx" then
        -- TriggerEvent('esx:showNotification', n.text)
        print(n.type, n.text)
        exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, n.type, n.text)
    elseif Config.Notification == "okokNotify" then
        exports['okokNotify']:Alert('Evidence System', n.text, 2500, n.type, true)
    end
end

Config.OpenUIs = function()
    -- You can reopen closed UIs from here with export or trigger again
end

Config.CloseUIs = function()
    -- You can close UIs that you do not want to appear on the screen with export or trigger here
end

Config.ItemAction = function(src, name, amount, slot, meta, add)
    local Player = Config.Framework.Framework == "esx" and wFramework.GetPlayerFromId(src) or Config.Framework.Framework == "qbcore" and wFramework.Functions.GetPlayer(src)

    if add then
        if Config.Framework.Framework == "qbcore" then
            return Player.Functions.AddItem(name, amount, slot, meta)
        else
            if Config.Qs_inventory then
                return exports['qs-inventory']:AddItem(src, name, amount, slot, (meta ~= nil and meta or {}))
            elseif Config.Ox_inventory then
                return exports['ox_inventory']:AddItem(src, name, amount, (meta ~= nil and meta or {}), slot)
            else
                Player.addInventoryItem(name, amount)
            end

            return true
        end
    else
        if Config.Framework.Framework == "qbcore" then
            return Player.Functions.RemoveItem(name, amount, slot, info)
        else
            if Config.Qs_inventory then
                return exports['qs-inventory']:RemoveItem(src, name, amount, slot)
            elseif Config.Ox_inventory then
                return exports['ox_inventory']:RemoveItem(src, name, amount, nil, slot)
            else
                if xPlayer.getInventoryItem(name).count >= amount then
                    Player.removeInventoryItem(name, amount)
                    return true
                else
                    return false
                end
            end
            
            return true
        end
    end
end

Config.BlackListedWeapons = {
    ["weapons"] = {
        [`weapon_fireextinguisher`] = true,
    },
    ["group"] = {
        [`GROUP_MELEE`] = true,
        [`GROUP_THROWN`] = true,
        [`GROUP_STUNGUN`] = true,
        [`GROUP_PETROLCAN`] = true,
        [`GROUP_PARACHUTE`] = true,
    }
}

Config.Weapons = {
    -- Melee
    [`weapon_unarmed`]               = { label = 'Fists', weapontype = 'Melee' },
    [`weapon_dagger`]                = { label = 'Dagger', weapontype = 'Melee' },
    [`weapon_bat`]                   = { label = 'Bat', weapontype = 'Melee' },
    [`weapon_bottle`]                = { label = 'Broken Bottle', weapontype = 'Melee' },
    [`weapon_crowbar`]               = { label = 'Crowbar', weapontype = 'Melee' },
    [`weapon_flashlight`]            = { label = 'Flashlight', weapontype = 'Melee' },
    [`weapon_golfclub`]              = { label = 'Golfclub', weapontype = 'Melee' },
    [`weapon_hammer`]                = { label = 'Hammer', weapontype = 'Melee' },
    [`weapon_hatchet`]               = { label = 'Hatchet', weapontype = 'Melee' },
    [`weapon_knuckle`]               = { label = 'Knuckle', weapontype = 'Melee' },
    [`weapon_knife`]                 = { label = 'Knife', weapontype = 'Melee' },
    [`weapon_machete`]               = { label = 'Machete', weapontype = 'Melee' },
    [`weapon_switchblade`]           = { label = 'Switchblade', weapontype = 'Melee' },
    [`weapon_nightstick`]            = { label = 'Nightstick', weapontype = 'Melee' },
    [`weapon_wrench`]                = { label = 'Wrench', weapontype = 'Melee' },
    [`weapon_battleaxe`]             = { label = 'Battle Axe', weapontype = 'Melee' },
    [`weapon_poolcue`]               = { label = 'Poolcue', weapontype = 'Melee' },
    [`weapon_briefcase`]             = { label = 'Briefcase', weapontype = 'Melee' },
    [`weapon_briefcase_02`]          = { label = 'Briefcase', weapontype = 'Melee' },
    [`weapon_garbagebag`]            = { label = 'Garbage Bag', weapontype = 'Melee' },
    [`weapon_handcuffs`]             = { label = 'Handcuffs', weapontype = 'Melee' },
    [`weapon_bread`]                 = { label = 'Baquette', weapontype = 'Melee' },
    [`weapon_stone_hatchet`]         = { label = 'Stone Hatchet', weapontype = 'Melee' },
    [`weapon_candycane`]             = { label = 'Candy Cane', weapontype = 'Melee' },

    -- Handguns
    [`weapon_pistol`]                = { label = 'Pistol', weapontype = 'Pistol' },
    [`weapon_pistol_mk2`]            = { label = 'Pistol Mk2', weapontype = 'Pistol' },
    [`weapon_combatpistol`]          = { label = 'Combat Pistol', weapontype = 'Pistol' },
    [`weapon_appistol`]              = { label = 'AP Pistol', weapontype = 'Pistol' },
    [`weapon_stungun`]               = { label = 'Taser', weapontype = 'Pistol' },
    [`weapon_pistol50`]              = { label = 'Pistol .50 Cal', weapontype = 'Pistol' },
    [`weapon_snspistol`]             = { label = 'SNS Pistol', weapontype = 'Pistol' },
    [`weapon_snspistol_mk2`]         = { label = 'SNS Pistol MK2', weapontype = 'Pistol' },
    [`weapon_heavypistol`]           = { label = 'Heavy Pistol', weapontype = 'Pistol' },
    [`weapon_vintagepistol`]         = { label = 'Vintage Pistol', weapontype = 'Pistol' },
    [`weapon_flaregun`]              = { label = 'Flare Gun', weapontype = 'Pistol' },
    [`weapon_marksmanpistol`]        = { label = 'Marksman Pistol', weapontype = 'Pistol' },
    [`weapon_revolver`]              = { label = 'Revolver', weapontype = 'Pistol' },
    [`weapon_revolver_mk2`]          = { label = 'Revolver MK2', weapontype = 'Pistol' },
    [`weapon_doubleaction`]          = { label = 'Double Action Revolver', weapontype = 'Pistol' },
    [`weapon_raypistol`]             = { label = 'Ray Pistol', weapontype = 'Pistol' },
    [`weapon_ceramicpistol`]         = { label = 'Ceramic Pistol', weapontype = 'Pistol' },
    [`weapon_navyrevolver`]          = { label = 'Navy Revolver', weapontype = 'Pistol' },
    [`weapon_gadgetpistol`]          = { label = 'Gadget Pistol', weapontype = 'Pistol' },
    [`weapon_stungun_mp`]            = { label = 'Taser', weapontype = 'Pistol' },
    [`weapon_pistolxm3`]             = { label = 'Pistol XM3', weapontype = 'Pistol' },

    -- Submachine Guns
    [`weapon_microsmg`]              = { label = 'Micro SMG', weapontype = 'Submachine Gun' },
    [`weapon_smg`]                   = { label = 'SMG', weapontype = 'Submachine Gun' },
    [`weapon_smg_mk2`]               = { label = 'SMG MK2', weapontype = 'Submachine Gun' },
    [`weapon_assaultsmg`]            = { label = 'Assault SMG', weapontype = 'Submachine Gun' },
    [`weapon_combatpdw`]             = { label = 'Combat PDW', weapontype = 'Submachine Gun' },
    [`weapon_machinepistol`]         = { label = 'Tec-9', weapontype = 'Submachine Gun' },
    [`weapon_minismg`]               = { label = 'Mini SMG', weapontype = 'Submachine Gun' },
    [`weapon_raycarbine`]            = { label = 'Raycarbine', weapontype = 'Submachine Gun' },

    -- Shotguns
    [`weapon_pumpshotgun`]           = { label = 'Pump Shotgun', weapontype = 'Shotgun' },
    [`weapon_pumpshotgun_mk2`]       = { label = 'Pump Shotgun MK2', weapontype = 'Shotgun' },
    [`weapon_sawnoffshotgun`]        = { label = 'Sawn-off Shotgun', weapontype = 'Shotgun' },
    [`weapon_assaultshotgun`]        = { label = 'Assault Shotgun', weapontype = 'Shotgun' },
    [`weapon_bullpupshotgun`]        = { label = 'Bullpup Shotgun', weapontype = 'Shotgun' },
    [`weapon_musket`]                = { label = 'Musket', weapontype = 'Shotgun' },
    [`weapon_heavyshotgun`]          = { label = 'Heavy Shotgun', weapontype = 'Shotgun' },
    [`weapon_dbshotgun`]             = { label = 'Double-barrel Shotgun', weapontype = 'Shotgun' },
    [`weapon_autoshotgun`]           = { label = 'Auto Shotgun', weapontype = 'Shotgun' },
    [`weapon_combatshotgun`]         = { label = 'Combat Shotgun', weapontype = 'Shotgun' },

    -- Assault Rifles
    [`weapon_assaultrifle`]          = { label = 'Assault Rifle', weapontype = 'Assault Rifle' },
    [`weapon_assaultrifle_mk2`]      = { label = 'Assault Rifle MK2', weapontype = 'Assault Rifle' },
    [`weapon_carbinerifle`]          = { label = 'Carbine Rifle', weapontype = 'Assault Rifle' },
    [`weapon_carbinerifle_mk2`]      = { label = 'Carbine Rifle MK2', weapontype = 'Assault Rifle' },
    [`weapon_advancedrifle`]         = { label = 'Advanced Rifle', weapontype = 'Assault Rifle' },
    [`weapon_specialcarbine`]        = { label = 'Special Carbine', weapontype = 'Assault Rifle' },
    [`weapon_specialcarbine_mk2`]    = { label = 'Specialcarbine MK2', weapontype = 'Assault Rifle' },
    [`weapon_bullpuprifle`]          = { label = 'Bullpup Rifle', weapontype = 'Assault Rifle' },
    [`weapon_bullpuprifle_mk2`]      = { label = 'Bull Puprifle MK2', weapontype = 'Assault Rifle' },
    [`weapon_compactrifle`]          = { label = 'Compact Rifle', weapontype = 'Assault Rifle' },
    [`weapon_militaryrifle`]         = { label = 'Military Rifle', weapontype = 'Assault Rifle' },
    [`weapon_heavyrifle`]            = { label = 'Heavy Rifle', weapontype = 'Assault Rifle' },

    -- Light Machine Guns
    [`weapon_mg`]                    = { label = 'Machinegun', weapontype = 'Light Machine Gun' },
    [`weapon_combatmg`]              = { label = 'Combat MG', weapontype = 'Light Machine Gun' },
    [`weapon_combatmg_mk2`]          = { label = 'Combat MG MK2', weapontype = 'Light Machine Gun' },
    [`weapon_gusenberg`]             = { label = 'Thompson SMG', weapontype = 'Light Machine Gun' },

    -- Sniper Rifles
    [`weapon_sniperrifle`]           = { label = 'Sniper Rifle', weapontype = 'Sniper Rifle' },
    [`weapon_heavysniper`]           = { label = 'Heavy Sniper', weapontype = 'Sniper Rifle' },
    [`weapon_heavysniper_mk2`]       = { label = 'Heavysniper MK2', weapontype = 'Sniper Rifle' },
    [`weapon_marksmanrifle`]         = { label = 'Marksman Rifle', weapontype = 'Sniper Rifle' },
    [`weapon_marksmanrifle_mk2`]     = { label = 'Marksman Rifle MK2', weapontype = 'Sniper Rifle' },
    [`weapon_remotesniper`]          = { label = 'Remote Sniper', weapontype = 'Sniper Rifle' },

    -- Heavy Weapons
    [`weapon_rpg`]                   = { label = 'RPG', weapontype = 'Heavy Weapons' },
    [`weapon_grenadelauncher`]       = { label = 'Grenade Launcher', weapontype = 'Heavy Weapons' },
    [`weapon_grenadelauncher_smoke`] = { label = 'Smoke Grenade Launcher', weapontype = 'Heavy Weapons' },
    [`weapon_minigun`]               = { label = 'Minigun', weapontype = 'Heavy Weapons' },
    [`weapon_firework`]              = { label = 'Firework Launcher', weapontype = 'Heavy Weapons' },
    [`weapon_railgun`]               = { label = 'Railgun', weapontype = 'Heavy Weapons' },
    [`weapon_railgunxm3`]            = { label = 'Railgun XM3', weapontype = 'Heavy Weapons' },
    [`weapon_hominglauncher`]        = { label = 'Homing Launcher', weapontype = 'Heavy Weapons' },
    [`weapon_compactlauncher`]       = { label = 'Compact Launcher', weapontype = 'Heavy Weapons' },
    [`weapon_rayminigun`]            = { label = 'Ray Minigun', weapontype = 'Heavy Weapons' },
    [`weapon_emplauncher`]           = { label = 'EMP Launcher', weapontype = 'Heavy Weapons' },

    -- Throwables
    [`weapon_grenade`]               = { label = 'Grenade', weapontype = 'Throwable' },
    [`weapon_bzgas`]                 = { label = 'BZ Gas', weapontype = 'Throwable' },
    [`weapon_molotov`]               = { label = 'Molotov', weapontype = 'Throwable' },
    [`weapon_stickybomb`]            = { label = 'C4', weapontype = 'Throwable' },
    [`weapon_proxmine`]              = { label = 'Proxmine Grenade', weapontype = 'Throwable' },
    [`weapon_snowball`]              = { label = 'Snowball', weapontype = 'Throwable' },
    [`weapon_pipebomb`]              = { label = 'Pipe Bomb', weapontype = 'Throwable' },
    [`weapon_ball`]                  = { label = 'Ball', weapontype = 'Throwable' },
    [`weapon_smokegrenade`]          = { label = 'Smoke Grenade', weapontype = 'Throwable' },
    [`weapon_flare`]                 = { label = 'Flare pistol', weapontype = 'Throwable' },

    -- Miscellaneous
    [`weapon_petrolcan`]             = { label = 'Petrol Can', weapontype = 'Miscellaneous' },
    [`gadget_parachute`]             = { label = 'Parachute', weapontype = 'Miscellaneous' },
    [`weapon_fireextinguisher`]      = { label = 'Fire Extinguisher', weapontype = 'Miscellaneous' },
    [`weapon_hazardcan`]             = { label = 'Hazardcan', weapontype = 'Miscellaneous' },
    [`weapon_fertilizercan`]         = { label = 'Fertilizer Can', weapontype = 'Miscellaneous' },
    [`weapon_barbed_wire`]           = { label = 'Barbed Wire', weapontype = 'Miscellaneous' },
    [`weapon_drowning`]              = { label = 'Drowning', weapontype = 'Miscellaneous' },
    [`weapon_drowning_in_vehicle`]   = { label = 'Drowning in a Vehicle', weapontype = 'Miscellaneous' },
    [`weapon_bleeding`]              = { label = 'Bleeding', weapontype = 'Miscellaneous' },
    [`weapon_electric_fence`]        = { label = 'Electric Fence', weapontype = 'Miscellaneous' },
    [`weapon_explosion`]             = { label = 'Explosion', weapontype = 'Miscellaneous' },
    [`weapon_fall`]                  = { label = 'Fall', weapontype = 'Miscellaneous' },
    [`weapon_exhaustion`]            = { label = 'Exhaustion', weapontype = 'Miscellaneous' },
    [`weapon_hit_by_water_cannon`]   = { label = 'Water Cannon', weapontype = 'Miscellaneous' },
    [`weapon_rammed_by_car`]         = { label = 'Rammed - Vehicle', weapontype = 'Miscellaneous' },
    [`weapon_run_over_by_car`]       = { label = 'Run Over - Vehicle', weapontype = 'Miscellaneous' },
    [`weapon_heli_crash`]            = { label = 'Heli Crash', weapontype = 'Miscellaneous' },
    [`weapon_fire`]                  = { label = 'Fire', weapontype = 'Miscellaneous' },

    -- Animals
    [`weapon_animal`]                = { label = 'Animal', weapontype = 'Animals' },
    [`weapon_cougar`]                = { label = 'Cougar', weapontype = 'Animals' },
}

Config.Bones = {
    [0] = "skeleton root",
    [1356] = "right eyebrow outer",
    [2108] = "left toe",
    [2992] = "right elbow",
    [4089] = "left finger 1",
    [4090] = "left finger 2",
    [4137] = "left finger 31",
    [4138] = "left finger 32",
    [4153] = "left finger 41",
    [4154] = "left finger 42",
    [4169] = "left finger 11",
    [4170] = "left finger 12",
    [4185] = "left finger 21",
    [4186] = "left finger 22",
    [5232] = "left arm roll",
    [6286] = "right hand IK",
    [6442] = "right thigh roll",
    [10706] = "right clavicle",
    [11174] = "right lip corner",
    [11816] = "pelvis",
    [12844] = "head IK",
    [14201] = "left foot",
    [16335] = "right knee",
    [17188] = "lower lip root",
    [17719] = "right upper lip",
    [18905] = "left hand",
    [19336] = "right cheekbone",
    [20178] = "upper lip root",
    [20279] = "left upper lip",
    [20623] = "lower lip",
    [20781] = "right toe",
    [21550] = "left cheekbone",
    [22711] = "left elbow",
    [23553] = "spine 0",
    [23639] = "left thigh roll",
    [24806] = "right foot IK",
    [24816] = "spine 1",
    [24817] = "spine 2",
    [24818] = "spine 3",
    [25260] = "left eye",
    [26610] = "left finger 0",
    [26611] = "left finger 10",
    [26612] = "left finger 20",
    [26613] = "left finger 30",
    [26614] = "left finger 40",
    [27474] = "right eye",
    [28252] = "right forearm",
    [28422] = "right hand IK",
    [29868] = "left lip corner",
    [31086] = "head",
    [35502] = "right foot IK",
    [35731] = "neck 1",
    [36029] = "left hand IK",
    [36864] = "right calf",
    [37119] = "right arm roll",
    [37193] = "brow center",
    [39317] = "neck 1",
    [40269] = "right upper arm",
    [43536] = "right upper eyelid",
    [43810] = "right forearm roll",
    [45509] = "left upper arm",
    [45750] = "left upper eyelid",
    [46078] = "left knee",
    [46240] = "jaw",
    [47419] = "left lower lip",
    [47495] = "tongue",
    [49979] = "right lower lip",
    [51826] = "right thigh",
    [52301] = "right foot",
    [56604] = "skeleton root IK",
    [57005] = "right hand",
    [57597] = "spine root",
    [57717] = "left foot IK",
    [58271] = "left thigh",
    [58331] = "left eyebrow outer",
    [58866] = "right finger 0",
    [58867] = "right finger 10",
    [58868] = "right finger 20",
    [58869] = "right finger 30",
    [58870] = "right finger 40",
    [60309] = "left hand IK",
    [61007] = "left forearm roll",
    [61163] = "left forearm",
    [61839] = "upper lip",
    [63931] = "left calf",
    [64016] = "right finger 1",
    [64017] = "right finger 2",
    [64064] = "right finger 31",
    [64065] = "right finger 32",
    [64080] = "right finger 41",
    [64081] = "right finger 42",
    [64096] = "right finger 11",
    [64097] = "right finger 12",
    [64112] = "right finger 21",
    [64113] = "right finger 22",
    [64729] = "left clavicle",
    [65068] = "facial root",
    [65245] = "left foot IK",
}