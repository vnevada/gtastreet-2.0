Config = {}

Config.MenuItems = {
    [1] = {
        id = 'citizen',
        title = 'Người chơi',
        icon = 'user',
        items = {
            {
                id = 'charactersetting',
                title = 'Character Setting',
                icon = 'list',
                type = 'cmd',
                event = 'caidat',
                shouldClose = true
            },
            {
                id = 'stealplayer',
                title = 'Lục soát',
                icon = 'mask',
                type = 'cmd',
                event = 'lucsoat',
                shouldClose = true
            }, {
                id = 'escort',--[[  ]]
                title = 'Drag',
                icon = 'user-friends',
                type = 'cmd',
                event = 'drag',
                shouldClose = true
            }, {
                id = 'escort554',
                title = 'Hostage',
                icon = 'child',
                type = 'cmd',
                event = 'TakeHostage',
                shouldClose = true
            }
        }
    },
    [2] = {
        id = 'clothes',
        title = 'Quần áo',
        icon = 'tshirt',
        items = {
            {
                id = 'shirt',
                title = 'Áo',
                icon = 'tshirt',
                type = 'cmd',
                event = 'clothes shirt',
                shouldClose = true
            },
            {
                id = 'pants',
                title = 'Quần',
                icon = 'socks',
                type = 'cmd',
                event = 'clothes pants',
                shouldClose = true
            },
            {
                id = 'mask',
                title = 'Mặt nạ',
                icon = 'mask',
                type = 'cmd',
                event = 'clothes mask',
                shouldClose = true
            },
            {
                id = 'glasses',
                title = 'Mắt kính',
                icon = 'glasses',
                type = 'cmd',
                event = 'clothes glasses',
                shouldClose = true
            },
            {
                id = 'hat',
                title = 'Mũ',
                icon = 'hat-cowboy',
                type = 'cmd',
                event = 'clothes cap',
                shouldClose = true
            },
            {
                id = 'scarf',
                title = 'Phụ kiện trên cổ',
                icon = 'link',
                type = 'cmd',
                event = 'clothes scarf',
                shouldClose = true
            },
            {
                id = 'bag',
                title = 'Balo',
                icon = 'suitcase',
                type = 'cmd',
                event = 'clothes bag',
                shouldClose = true
            },
        }
    },

    -- [3] = {
    --     id = 'vehicle',
    --     title = 'Phương tiện',
    --     icon = 'car',
    --     items = {
    --         {
    --             id = 'vehicledoors',
    --             title = 'Cửa xe',
    --             icon = 'car-side',
    --             items = {
    --                 {
    --                     id = 'door0',
    --                     title = 'Ghế lái',
    --                     icon = 'car-side',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }, {
    --                     id = 'door4',
    --                     title = 'Mui xe',
    --                     icon = 'car',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }, {
    --                     id = 'door1',
    --                     title = 'Ghế phụ',
    --                     icon = 'car-side',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }, {
    --                     id = 'door3',
    --                     title = 'Ghế phụ 3',
    --                     icon = 'car-side',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }, {
    --                     id = 'door5',
    --                     title = 'Cốp xe',
    --                     icon = 'car',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }, {
    --                     id = 'door2',
    --                     title = 'Ghế phụ 2',
    --                     icon = 'car-side',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:openDoor',
    --                     shouldClose = false
    --                 }
    --             }
    --         },
    --         {
    --             id = 'vehicleseats',
    --             title = 'Vehicle Seats',
    --             icon = 'chair',
    --             items = {
    --                 {
    --                     id = 'door0',
    --                     title = 'Driver',
    --                     icon = 'chair',
    --                     type = 'client',
    --                     event = 'qb-radialmenu:client:ChangeSeat',
    --                     shouldClose = false
    --                 }
    --             }
    --         },
    --         {
    --             id = 'eject',
    --             title = 'Đuổi ra xe',
    --             icon = 'car-burst',
    --             type = 'cmd',
    --             event = 'duoiraxe',
    --             shouldClose = true
    --         },
    --         {
    --             id = 'vehiclewindow',
    --             title = 'Kính xe',
    --             icon = 'car',
    --             items = {
    --                 {
    --                     id = 'window1',
    --                     title = 'Ghế phụ',
    --                     icon = 'chair',
    --                     type = 'cmd',
    --                     event = 'window 1',
    --                     shouldClose = true
    --                 },
    --                 {
    --                     id = 'window3',
    --                     title = 'Ghế phụ 3',
    --                     icon = 'chair',
    --                     type = 'cmd',
    --                     event = 'window 3',
    --                     shouldClose = true
    --                 },
    --                 {
    --                     id = 'window2',
    --                     title = 'Ghế phụ 2',
    --                     icon = 'chair',
    --                     type = 'cmd',
    --                     event = 'window 2',
    --                     shouldClose = true
    --                 },
    --                 {
    --                     id = 'window0',
    --                     title = 'Ghế lái',
    --                     icon = 'chair',
    --                     type = 'cmd',
    --                     event = 'window 0',
    --                     shouldClose = true
    --                 },
    --             }
    --         }
    --     }
    -- },
}

Config.JobInteractions = {
    ["ambulance"] = { -- pb-ambulancejob:EMSbed pb-ambulancejob:EMSrevive
        {
            id = 'statuscheck',
            title = 'Examine Person',
            icon = 'stethoscope',
            type = 'client',
            event = 'pb-ambulancejob:examine',
            shouldClose = true
        },
        {
            id = 'reviveplayer',
            title = 'Revive',
            icon = 'heartbeat',
            type = 'client',
            event = 'pb-ambulancejob:EMSrevive',
            shouldClose = true
        },
        {
            id = 'healwounds',
            title = 'Heal wounds',
            icon = 'band-aid',
            type = 'client',
            event = 'pb-ambulancejob:HealWounds',
            shouldClose = true
        },
        {
            id = 'treatinjuries',
            title = 'Treat Injuries',
            icon = 'suitcase-medical',
            type = 'client',
            event = 'pb-ambulancejob:TreatInjuries',
            shouldClose = true
        },
        {
            id = 'emergencybutton2',
            title = 'Panic Button',
            icon = 'bell',
            type = 'client',
            event = 'pb-police:omgad',
            shouldClose = true
        },
        {
            id = 'brancardoptions',
            title = 'Stretcher',
            icon = 'procedures',
            items = {
                {
                    id = 'spawnbrancard',
                    title = 'Spawn Stretcher',
                    icon = 'plus',
                    type = 'client',
                    event = 'hospital:client:TakeBrancard',
                    shouldClose = false
                }, {
                    id = 'despawnbrancard',
                    title = 'Remove Stretcher',
                    icon = 'minus',
                    type = 'client',
                    event = 'hospital:client:RemoveBrancard',
                    shouldClose = false
                }
            }
        },
        {
            id = 'ambulanceactions',
            title = 'EMS Actions',
            icon = 'tasks',
            items = {
                {
                    id = 'escort',
                    title = 'Escort',
                    icon = 'user-friends',
                    type = 'client',
                    event = 'pb-police:escort',
                    shouldClose = true
                },
                {
                    id = 'putpersoninsidecar',
                    title = 'Put in vehicle',
                    icon = 'door-open',
                    type = 'client',
                    event = 'pb-ambulancejob:CLputInVehicle',
                    shouldClose = true
                },
                {
                    id = 'putpersonoutofcar',
                    title = 'Take out vehicle',
                    icon = 'door-closed',
                    type = 'client',
                    event = 'EMS:takeOutVehicle',
                    shouldClose = true
                },
                {
                    id = 'putpersoninbed',
                    title = 'Put in bed',
                    icon = 'bed',
                    type = 'client',
                    event = 'pb-ambulancejob:EMSbed',
                    shouldClose = true
                },
            }
        }
    },
    ["taxi"] = {
        -- {
        --     id = 'togglemeter',
        --     title = 'Show/Hide Meter',
        --     icon = 'eye-slash',
        --     type = 'client',
        --     event = 'qb-taxi:client:toggleMeter',
        --     shouldClose = false
        -- }, {
        --     id = 'togglemouse',
        --     title = 'Start/Stop Meter',
        --     icon = 'hourglass-start',
        --     type = 'client',
        --     event = 'qb-taxi:client:enableMeter',
        --     shouldClose = true
        -- }, {
        --     id = 'npc_mission',
        --     title = 'NPC Mission',
        --     icon = 'taxi',
        --     type = 'client',
        --     event = 'qb-taxi:client:DoTaxiNpc',
        --     shouldClose = true
        -- }
    },
    ["mechanic"] = {
        -- {
        --     id = 'togglenpc',
        --     title = 'Toggle NPC',
        --     icon = 'toggle-on',
        --     type = 'client',
        --     event = 'jobs:client:ToggleNpc',
        --     shouldClose = true
        -- }, {
        --     id = 'towvehicle',
        --     title = 'Tow vehicle',
        --     icon = 'truck-pickup',
        --     type = 'client',
        --     event = 'qb-tow:client:TowVehicle',
        --     shouldClose = true
        -- }
    },
    ["police"] = {
        {
            id = 'mdt',
            title = 'MDT',
            icon = 'tablet',
            type = 'cmd',
            event = 'mdt',
            shouldClose = true
        },
        {
            id = 'gsrtest',
            title = 'GSR Test',
            icon = 'person-rifle',
            type = 'cmd',
            event = 'gsrtest',
            shouldClose = true
        },
        {
            id = 'emergencybutton',
            title = 'Panic Button',
            icon = 'bell',
            type = 'client',
            event = 'pb-police:omgad',
            shouldClose = true
        },
        {
            id = 'k9menu',
            title = 'K9',
            icon = 'dog',
            items = {
                {
                    id = 'K9spawn',
                    title = 'Take Out',
                    icon = 'house-damage',
                    type = 'client',
                    event = 'pb-k9:k9spawn',
                    shouldClose = true
                },
                -- {
                --     id = 'K9attack',
                --     title = 'Attack',
                --     icon = 'burst',
                --     type = 'client',
                --     event = 'pb-k9:k9attack',
                --     shouldClose = true
                -- },
                {
                    id = 'K9attack',
                    title = 'Stop Attacking',
                    icon = 'shield-alt',
                    type = 'client',
                    event = 'pb-k9:k9stopattack',
                    shouldClose = true
                },
                {
                    id = 'K9drug',
                    title = 'Sniff Person',
                    icon = 'cannabis',
                    type = 'client',
                    event = 'pb-k9:k9searchdrugs',
                    shouldClose = true
                },
                {
                    id = 'K9car',
                    title = 'Get In/Out Car',
                    icon = 'door-open',
                    type = 'client',
                    event = 'pb-k9:getincar',
                    shouldClose = true
                },
                {
                    id = 'K9attack',
                    title = 'Give Orders',
                    icon = 'hand-point-left',
                    items = {
                        {
                            id = 'K9come',
                            title = 'Come here',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:come',
                            shouldClose = false
                        },
                        {
                            id = 'K9stay',
                            title = 'Stay',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:k9idle',
                            shouldClose = false
                        },
                        {
                            id = 'K9stay2',
                            title = 'Stay 2',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:k9idle2',
                            shouldClose = false
                        },
                        {
                            id = 'K9sit',
                            title = 'Sit',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:k9sit',
                            shouldClose = false
                        },
                        {
                            id = 'K9lie',
                            title = 'Lie Down',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:k9liedown',
                            shouldClose = false
                        },
                        {
                            id = 'K9Stand',
                            title = 'Stand',
                            icon = 'paw',
                            type = 'client',
                            event = 'pb-k9:k9stand',
                            shouldClose = false
                        },
                    }
                },
            }
        },
        -- {
        --     id = 'checkvehstatus',
        --     title = 'Check Tune Status',
        --     icon = 'info-circle',
        --     type = 'car',
        --     event = 'qb-tunerchip:server:TuneStatus',
        --     shouldClose = true
        -- }, {
        --     id = 'resethouse',
        --     title = 'Reset house lock',
        --     icon = 'key',
        --     type = 'client',
        --     event = 'qb-houses:client:ResetHouse',
        --     shouldClose = true
        -- }, {
        --     id = 'takedriverlicense',
        --     title = 'Revoke Drivers License',
        --     icon = 'id-card',
        --     type = 'client',
        --     event = 'police:client:SeizeDriverLicense',
        --     shouldClose = true
        -- },
        {
            id = 'policeinteraction',
            title = 'Police Actions',
            icon = 'tasks',
            items = {
                -- {
                --     id = 'statuscheck',
                --     title = 'Check Health Status',
                --     icon = 'heartbeat',
                --     type = 'client',
                --     event = 'hospital:client:CheckStatus',
                --     shouldClose = true
                -- },
                -- {
                --     id = 'checkstatus',
                --     title = 'Check status',
                --     icon = 'question',
                --     type = 'client',
                --     event = 'police:client:CheckStatus',
                --     shouldClose = true
                -- },
                {
                    id = 'LSPDputinvehicle',
                    title = 'Put in/out vehicle',
                    icon = 'door-open',
                    type = 'client',
                    event = 'LSPD:putinvehicle',
                    shouldClose = true
                },
                {
                    id = 'escort',
                    title = 'Escort',
                    icon = 'user-friends',
                    type = 'client',
                    event = 'pb-police:escort',
                    shouldClose = true
                },
                {
                    id = 'searchplayer',
                    title = 'Search',
                    icon = 'search',
                    type = 'cmd',
                    event = 'search',
                    shouldClose = true
                },
                -- {
                --     id = 'jailplayer',
                --     title = 'Jail',
                --     icon = 'user-lock',
                --     type = 'client',
                --     event = 'police:client:JailPlayer',
                --     shouldClose = true
                -- }
            }
        }, {
            id = 'policeobjects',
            title = 'Objects',
            icon = 'road',
            items = {
                {
                    id = 'spawnpion',
                    title = 'Cone',
                    icon = 'exclamation-triangle',
                    type = 'client',
                    event = 'police:client:spawnCone',
                    shouldClose = false
                }, {
                    id = 'spawnhek',
                    title = 'Gate',
                    icon = 'torii-gate',
                    type = 'client',
                    event = 'police:client:spawnBarrier',
                    shouldClose = false
                }, {
                    id = 'spawnschotten',
                    title = 'Speed Limit Sign',
                    icon = 'sign',
                    type = 'client',
                    event = 'police:client:spawnRoadSign',
                    shouldClose = false
                }, {
                    id = 'spawntent',
                    title = 'Tent',
                    icon = 'campground',
                    type = 'client',
                    event = 'police:client:spawnTent',
                    shouldClose = false
                }, {
                    id = 'spawnverlichting',
                    title = 'Lighting',
                    icon = 'lightbulb',
                    type = 'client',
                    event = 'police:client:spawnLight',
                    shouldClose = false
                },
                -- {
                --     id = 'spikestrip',
                --     title = 'Spike Strips',
                --     icon = 'caret-up',
                --     type = 'client',
                --     event = 'police:client:SpawnSpikeStrip',
                --     shouldClose = false
                -- },
                {
                    id = 'spikestrip',
                    title = 'Spike Strips',
                    icon = 'caret-up',
                    type = 'cmd',
                    event = 'spikes',
                    shouldClose = false
                },
                {
                    id = 'deleteobject',
                    title = 'Remove object',
                    icon = 'trash',
                    type = 'client',
                    event = 'police:client:deleteObject',
                    shouldClose = false
                }
            }
        }
    },
    -- ["hotdog"] = {
    --     {
    --         id = 'togglesell',
    --         title = 'Toggle sell',
    --         icon = 'hotdog',
    --         type = 'client',
    --         event = 'qb-hotdogjob:client:ToggleSell',
    --         shouldClose = true
    --     }
    -- }
    -- ["jobname"] = {

    -- },
}

Config.TrunkClasses = {
    [0] = {allowed = true, x = 0.0, y = -1.5, z = 0.0}, -- Coupes  
    [1] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sedans  
    [2] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- SUVs  
    [3] = {allowed = true, x = 0.0, y = -1.5, z = 0.0}, -- Coupes  
    [4] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Muscle  
    [5] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sports Classics  
    [6] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sports  
    [7] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Super  
    [8] = {allowed = false, x = 0.0, y = -1.0, z = 0.25}, -- Motorcycles  
    [9] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Off-road  
    [10] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Industrial  
    [11] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Utility  
    [12] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Vans  
    [13] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Cycles  
    [14] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Boats  
    [15] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Helicopters  
    [16] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Planes  
    [17] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Service  
    [18] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Emergency  
    [19] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Military  
    [20] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Commercial  
    [21] = {allowed = true, x = 0.0, y = -1.0, z = 0.25} -- Trains  
}

Config.ExtrasEnabled = true


local Bags = {[40] = true, [41] = true, [44] = true, [45] = true}

Config.ExtraCommands = {
    ["pants"] = {
        Func = function() ToggleClothing("Pants", true) end,
        Sprite = "pants",
        Desc = "Take your pants off/on",
        Name = "Pants",
        OffsetX = -0.04,
        OffsetY = 0.0
    },
    ["shirt"] = {
        Func = function() ToggleClothing("Shirt", true) end,
        Sprite = "shirt",
        Desc = "Take your shirt off/on",
        Name = "shirt",
        OffsetX = 0.04,
        OffsetY = 0.0
    },
    ["resetclothes"] = {
        Func = function()
            if not ResetClothing(true) then
                Notify('Nothing To Reset', 'error')
            end
        end,
        Sprite = "reset",
        Desc = "Revert everything back to normal",
        Name = "resetclothes",
        OffsetX = 0.12,
        OffsetY = 0.2,
        Rotate = true
    },
    ["bagoff"] = {
        Func = function() ToggleClothing("Bagoff", true) end,
        Sprite = "bagoff",
        SpriteFunc = function()
            local Bag = GetPedDrawableVariation(PlayerPedId(), 5)
            local BagOff = LastEquipped["Bagoff"]
            if LastEquipped["Bagoff"] then
                if Bags[BagOff.Drawable] then
                    return "bagoff"
                else
                    return "paraoff"
                end
            end
            if Bag ~= 0 then
                if Bags[Bag] then
                    return "bagoff"
                else
                    return "paraoff"
                end
            else
                return false
            end
        end,
        Desc = "Take your bag off/on",
        Name = "bagoff",
        OffsetX = -0.12,
        OffsetY = 0.2
    }
}