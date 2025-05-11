Config = {}

Config.Lib = 'ox_lib' -- [[ Available: ox_lib, esx ]]

Config.Permission = false
Config.Disband = false

Config.Inventory   = 'ox_inventory'   -- [[ Available: ox_inventory ]] *(Current only ox_inventory)
Config.Interaction = 'is_interaction' -- [[ Available: is_interaction, 3dText (if u dont have is_interaction) ]]
Config.Minigame    = 'rm_minigames'   -- [[ Available: rm_minigames ]] *(Current only rm_minigames)
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.Factory = {
    Limit = false,
    Include = {
        ['Frame']   = { Stock = 5 },
        ['Weapons'] = { Stock = 10 },
    }
}

Config.Logs = {
    Enable = true,
    Name  = 'GTA:S @ Weapon Manufacturing',
    Hooks = {
        ['crafts']  = 'https://discord.com/api/webhooks/1261313091472330824/ExzQwKlOBgR1_w-JJ0J2Ou_tlCBP6fCQzTrDmxukqvuhmiHgHVWlyjICG_KFFvVWaX_-',
        ['count']   = 'https://discord.com/api/webhooks/1261312891995557928/_XdRpdMRXjohMFHLqi6rxtNSz8FfB7kd9EDvJMhulpnn07Q4mwcatNaJzqoTtQEx0-tp',
    }
}

Config.Option = {
    ['CraftFrame'] = {
        {
            name = "CraftFrame",
            label = "Tiến hành chế tạo khung",
            icon = 'fa-solid fa-object-group',
            key = "E",
            duration = 1000,
            onSelect = function()
                if Config.Disband then
                    return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'hint', 'Xưởng đang bị phong tỏa bởi LSPD.')
                end
                if Config.Permission then
                    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
                end
                SelectMenu('CraftFrame')
            end
        },
    },
    ['CraftWeapons'] = {
        {
            name = "CraftWeapons",
            label = "Tiến hành chế tạo vũ khí",
            icon = 'fa-solid fa-hammer',
            key = "E",
            duration = 1000,
            onSelect = function()
                if Config.Disband then
                    return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'hint', 'Xưởng đang bị phong tỏa bởi LSPD.')
                end
                if Config.Permission then
                    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
                end
                SelectMenu('CraftWeapons')
            end
        },
    },
    ['CraftAmmo'] = {
        {
            name = "CraftAmmo",
            label = "Tiến hành chế tạo đạn",
            icon = 'fa-solid fa-hammer',
            key = "E",
            duration = 1000,
            onSelect = function()
                if Config.Disband then
                    return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'hint', 'Xưởng đang bị phong tỏa bởi LSPD.')
                end
                if Config.Permission then
                    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
                end
                SelectMenu('CraftAmmo')
            end
        },
    }
}

Config.Label = {
    ['CraftFrame'] = {
        ['is_interaction'] = "Tiến hành chế tạo khung",
        ['3dText']         = "Tien hanh che tao khung"
    },
    ['CraftWeapons'] = {
        ['is_interaction'] = "Tiến hành chế tạo vũ khí",
        ['3dText']         = "Tien hanh che tao vu khi"
    },
    ['CraftAmmo'] = {
        ['is_interaction'] = "Tiến hành chế tạo đạn",
        ['3dText']         = "Tien hanh che tao dan"
    },
}

Config.Manufacturing = {
    ['Paleto Bay'] = {
        Status      = false,
        ActiveHours = { 2, 10, 24 }, -- [[ 0 - 24 hours ]]
        LimitCraft  = 5,             -- [[ Only 5 / 1 Active Hour ]]
        Position    = {
            ['CraftFrame']      = {
                Label = Config.Label['CraftFrame'],
                Coords = {
                    vec4(0.0, 0.0, 0.0, 0.0)
                },
                Option = Config.Option['CraftFrame']
            },
            ['CraftWeapons']    = {
                Label = Config.Label['CraftWeapons'],
                Coords = {
                    vec4(0.0, 0.0, 0.0, 0.0)
                },
                Option = Config.Option['CraftWeapons']
            },
            ['CraftAmmo']      = {
                Label = Config.Label['CraftAmmo'],
                Coords = {
                    vec4(0.0, 0.0, 0.0, 0.0)
                },
                Option = Config.Option['CraftAmmo']
            },
        }
    },
    ['Cypress Flats'] = {
        Status      = false,
        ActiveHours = { 2, 10, 24 }, -- [[ 0 - 24 hours ]]
        LimitCraft  = 5,             -- [[ Only 5 / 1 Active Hour ]]
        Position    = {
            ['CraftFrame']      = {
                Label = Config.Label["CraftFrame"],
                Coords = {
                    vec4(852.942, -2370.446, 30.147, 305.74),
                    vec4(854.753, -2378.887, 30.172, 161.485)
                },
                Option = Config.Option['CraftFrame'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
            ['CraftWeapons']    = {
                Label = Config.Label['CraftWeapons'],
                Coords = {
                    vec4(852.310, -2374.831, 30.214, 176.115),
                },
                Option = Config.Option['CraftWeapons'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
            ['CraftAmmo']      = {
                Label = Config.Label['CraftAmmo'],
                Coords = {
                    vec4(854.636, -2367.567, 30.211, 14.837)
                },
                Option = Config.Option['CraftAmmo'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
        }
    },
    ['Strawberry'] = {
        Status      = true,
        ActiveHours = { 2, 10, 24 }, -- [[ 0 - 24 hours ]]
        LimitCraft  = 5,             -- [[ Only 5 / 1 Active Hour ]]
        Position    = {
            ['CraftFrame']      = {
                Label = Config.Label["CraftFrame"],
                Coords = {
                    vec4(-311.009, -1354.631, 31.134, 304.241),
                    vec4(-319.576, -1357.235, 31.134, 177.432)
                },
                Option = Config.Option['CraftFrame'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
            ['CraftWeapons']    = {
                Label = Config.Label['CraftWeapons'],
                Coords = {
                    vec4(-315.197, -1357.507, 31.173, 113.233),
                },
                Option = Config.Option['CraftWeapons'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
            ['CraftAmmo']      = {
                Label = Config.Label['CraftAmmo'],
                Coords = {
                    vec4(-322.625, -1355.947, 31.150, 279.764)
                },
                Option = Config.Option['CraftAmmo'],
                Offset = {
                    text = {x = 0.0, y = 0.0, z = 0.3},
                    target = {x = 0.0, y = 0.0, z = 0.0}
                },
            },
        }
    },
}

Config.CraftItem = {
    ['Frame'] = {
        ['glock19_frame'] = {
            Enable    = true,
            Label     = 'Khung Glock-19',
            Price     = 1000,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_glock19'] = { Label = 'Bản vẽ Glock-19', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 15 },
                ['steel'] = { Label = 'Thép', Count = 20 },
                ['aluminum'] = { Label = 'Nhôm', Count = 5 },
            },
        },
        ['glock19g1_frame'] = {
            Enable    = true,
            Label     = 'Khung Glock-19 G1',
            Price     = 1000,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_glock19g1'] = { Label = 'Bản vẽ Glock-19 G1', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 40 },
                ['steel'] = { Label = 'Thép', Count = 30 },
                ['aluminum'] = { Label = 'Nhôm', Count = 20 },
            },
        },
        ['glock17g4t_frame'] = {
            Enable    = true,
            Label     = 'Khung Glock-17 G4T',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_g17g4t'] = { Label = 'Bản vẽ Glock-17 G4T', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 25 },
                ['steel'] = { Label = 'Thép', Count = 30 },
                ['aluminum'] = { Label = 'Nhôm', Count = 20 },
            },
        },
        ['b1911_frame'] = {
            Enable    = true,
            Label     = 'Khung Beretta 1911',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_b1911'] = { Label = 'Bản vẽ Beretta 1911', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 20 },
                ['steel'] = { Label = 'Thép', Count = 15 },
                ['aluminum'] = { Label = 'Nhôm', Count = 10 },
            },
        },
        ['glocksemi_frame'] = {
            Enable    = true,
            Label     = 'Khung Glock-Semi',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_glocksemi'] = { Label = 'Bản vẽ Glock-Semi', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 40 },
                ['steel'] = { Label = 'Thép', Count = 30 },
                ['aluminum'] = { Label = 'Nhôm', Count = 20 },
            },
        },
        ['hkc45_frame'] = {
            Enable    = true,
            Label     = 'Khung HKC-45',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_hkc45'] = { Label = 'Bản vẽ HKC-45', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 50 },
                ['steel'] = { Label = 'Thép', Count = 20 },
                ['aluminum'] = { Label = 'Nhôm', Count = 20 },
            },
        },
        ['j941psl_frame'] = {
            Enable    = true,
            Label     = 'Khung J941PSL',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_j941psl'] = { Label = 'Bản vẽ J941PSL', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 22 },
                ['steel'] = { Label = 'Thép', Count = 20 },
                ['aluminum'] = { Label = 'Nhôm', Count = 15 },
            },
        },
        ['renetti_frame'] = {
            Enable    = true,
            Label     = 'Khung Renetti',
            Price     = 1999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_renetti'] = { Label = 'Bản vẽ Renetti', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 40 },
                ['steel'] = { Label = 'Thép', Count = 30 },
                ['aluminum'] = { Label = 'Nhôm', Count = 20 },
            },
        },
        ['mb500_frame'] = {
            Enable    = true,
            Label     = 'Khung Mossberg 500',
            Price     = 6999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_mb500'] = { Label = 'Bản vẽ Mossberg 500', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 80 },
                ['steel'] = { Label = 'Thép', Count = 50 },
                ['aluminum'] = { Label = 'Nhôm', Count = 30 },
            },
        },
        ['kscmp9t_frame'] = {
            Enable    = true,
            Label     = 'Khung KSC MP9 TAN',
            Price     = 5999,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_kscmp9t'] = { Label = 'Bản vẽ KSC MP9 TAN', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 100 },
                ['steel'] = { Label = 'Thép', Count = 200 },
                ['aluminum'] = { Label = 'Nhôm', Count = 80 },
            },
        },
        ['tec9_frame'] = {
            Enable    = true,
            Label     = 'Khung TEC-9',
            Price     = 5000,
            Duration  = 60000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_tec9'] = { Label = 'Bản vẽ TEC-9', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 100 },
                ['steel'] = { Label = 'Thép', Count = 150 },
                ['aluminum'] = { Label = 'Nhôm', Count = 80 },
            },
        },
        ['drako_frame'] = {
            Enable    = true,
            Label     = 'Khung Drako',
            Price     = 10000,
            Duration  = 120000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_kscmp9t'] = { Label = 'Bản vẽ Drako', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 200 },
                ['steel'] = { Label = 'Thép', Count = 200 },
                ['aluminum'] = { Label = 'Nhôm', Count = 100 },
            },
        },
        ['hkmp5k_frame'] = {
            Enable    = true,
            Label     = 'Khung H&K MP5K',
            Price     = 7999,
            Duration  = 120000 * 5,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['blueprint_hkmp5k'] = { Label = 'Bản vẽ H&K MP5K', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 100 },
                ['steel'] = { Label = 'Thép', Count = 200 },
                ['aluminum'] = { Label = 'Nhôm', Count = 80 },
            },
        },
    },
    ['Weapons'] = {
        ['WEAPON_GLOCK19'] = {
            Enable    = true,
            Label     = 'Khẩu súng Glock-19',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 0,
            Materials = {
                ['glock19_frame'] = { Label = 'Khung Glock-19', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 5 },
            },
        },
        ['WEAPON_GLOCK19G1'] = {
            Enable    = true,
            Label     = 'Khẩu súng Glock-19 G1',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 10,
            Materials = {
                ['glock19g1_frame'] = { Label = 'Khung Glock-19 G1', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 6 },
            },
        },
        ['WEAPON_TEC9'] = {
            Enable    = true,
            Label     = 'Khẩu súng TEC-9',
            Price     = 1000,
            Duration  = 60000,
            Count     = 1,
            Skill     = 100,
            Materials = {
                ['tec9_frame'] = { Label = 'Khung TEC-9', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 15 },
            },
        },
        ['WEAPON_GLOCK17G4T'] = {
            Enable    = true,
            Label     = 'Khẩu súng Glock 17 Gen 4 TAN',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 30,
            Materials = {
                ['glock17g4t_frame'] = { Label = 'Khung Glock-17 G4T', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 3 },
                ['steel'] = { Label = 'Thép', Count = 4 },
                ['aluminum'] = { Label = 'Nhôm', Count = 6 },
            },
        },
        ['WEAPON_B1911'] = {
            Enable    = true,
            Label     = 'Khẩu súng B1911',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 15,
            Materials = {
                ['b1911_frame'] = { Label = 'Khung B1911', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 6 },
                ['steel'] = { Label = 'Thép', Count = 4 },
                ['aluminum'] = { Label = 'Nhôm', Count = 2 },
            },
        },
        ['WEAPON_GLOCKSEMI'] = {
            Enable    = true,
            Label     = 'Khẩu súng Glock Semi',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 30,
            Materials = {
                ['glocksemi_frame'] = { Label = 'Khung Glock-Semi', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 5 },
                ['steel'] = { Label = 'Thép', Count = 3 },
                ['aluminum'] = { Label = 'Nhôm', Count = 4 },
            },
        },
        ['WEAPON_HKC45'] = {
            Enable    = true,
            Label     = 'Khẩu súng HK Compact 45',
            Price     = 600,
            Duration  = 60000,
            Count     = 1,
            Skill     = 20,
            Materials = {
                ['hkc45_frame'] = { Label = 'Khung HKC-45', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 5 },
                ['steel'] = { Label = 'Thép', Count = 1 },
                ['aluminum'] = { Label = 'Nhôm', Count = 5 },
            },
        },
        ['WEAPON_HKMP5K'] = {
            Enable    = true,
            Label     = 'Khẩu súng H&K MP5K',
            Price     = 1200,
            Duration  = 60000,
            Count     = 1,
            Skill     = 100,
            Materials = {
                ['hkmp5k_frame'] = { Label = 'Khung H&K MP5K', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 4 },
                ['steel'] = { Label = 'Thép', Count = 20 },
                ['aluminum'] = { Label = 'Nhôm', Count = 3 },
            },
        },
        ['WEAPON_J941PSL'] = {
            Enable    = true,
            Label     = 'Khẩu súng IWI Jericho 941 PSL',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 15,
            Materials = {
                ['j941psl_frame'] = { Label = 'Khung J941PSL', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 5 },
                ['steel'] = { Label = 'Thép', Count = 4 },
                ['aluminum'] = { Label = 'Nhôm', Count = 5 },
            },
        },
        ['WEAPON_RENETTI'] = {
            Enable    = true,
            Label     = 'Khẩu súng Renetti Pistol',
            Price     = 500,
            Duration  = 60000,
            Count     = 1,
            Skill     = 10,
            Materials = {
                ['renetti_frame'] = { Label = 'Khung Renetti', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 2 },
                ['steel'] = { Label = 'Thép', Count = 5 },
                ['aluminum'] = { Label = 'Nhôm', Count = 3 },
            },
        },
        ['WEAPON_MB500'] = {
            Enable    = true,
            Label     = 'Khẩu súng Mossberg 500',
            Price     = 1000,
            Duration  = 60000,
            Count     = 1,
            Skill     = 50,
            Materials = {
                ['mb500_frame'] = { Label = 'Khung Mossberg 500', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 10 },
                ['aluminum'] = { Label = 'Nhôm', Count = 5 },
            },
        },
        ['WEAPON_KSCMP9T'] = {
            Enable    = true,
            Label     = 'Khẩu súng KSC MP9 TAN',
            Price     = 2000,
            Duration  = 60000,
            Count     = 1,
            Skill     = 120,
            Materials = {
                ['kscmp9t_frame'] = { Label = 'Khung KSC MP9 TAN', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 10 },
            },
        },
        ['WEAPON_DRAKO'] = {
            Enable    = true,
            Label     = 'Khẩu súng Drako',
            Price     = 5000,
            Duration  = 60000,
            Count     = 1,
            Skill     = 300,
            Materials = {
                ['drako_frame'] = { Label = 'Khung Drako', Count = 1 },
                ['iron'] = { Label = 'Sắt', Count = 10 },
                ['steel'] = { Label = 'Thép', Count = 5 },
                ['aluminum'] = { Label = 'Nhôm', Count = 13 },
            },
        },

    },
    ['Ammo'] = {
        ['ammo-9'] = {
            Enable      = true,
            Label       = 'Đạn súng lục',
            Price       = 10,
            Skill       = 0,
            Count       = 50,
            Materials   = {
                ['brass'] = { Label = 'Đồng', Count = 20 },
                ['gunpowder'] = { Label = 'Thuốc súng', Count = 10 },
            }
        },
        ['ammo-shotgun'] = {
            Enable      = true,
            Label       = 'Đạn Shotgun',
            Price       = 15,
            Skill       = 0,
            Count       = 30,
            Materials   = {
                ['brass'] = { Label = 'Đồng', Count = 25 },
                ['gunpowder'] = { Label = 'Thuốc súng', Count = 15 },
            }
        }
    }
}