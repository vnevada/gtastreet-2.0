return {

    -- Define job settings
    employers = {
        {
            name = locale("employer_name"),
            coords = vector4(1383.2993, -2080.6704, 51.0, 19.9612),
            pedModel = "s_m_y_construct_01",
            vehicleSpawnPoints = {
                vector4(1361.23, -2098.45, 52.04, 40.0),
                vector4(1354.81, -2095.92, 52.04, 40.0),
                vector4(1359.14, -2091.58, 52.05, 40.0),
                vector4(1353.66, -2074.50, 51.62, 220.0),
                vector4(1356.73, -2071.71, 51.62, 220.0),
                vector4(1359.87, -2069.65, 51.62, 220.0),
                vector4(1363.14, -2067.63, 51.52, 220.0),
                vector4(1365.77, -2065.23, 51.62, 220.0),
                vector4(1368.21, -2062.61, 51.62, 220.0),
            },
        },
    },

    specialSkillbars = {
        active = true, -- Enable or disable special skillbars
        chance = 1.0,  -- Chance to trigger a special skillbar (0.0 to 1.0)
        list = {
            ["broken_bridge_repair"] = true,
            ["building_wall"] = true,
            ["object_placement"] = true,
            ["pipe_valve_opening"] = true,
            ["pour_concrete"] = true,
            ["repair_electric_box"] = true,
            ["repair_hydrants"] = true,
            ["welding"] = true,
        },
    },

    -- Define blip settings
    blips = {
        employer = { name = locale("blips.employer"), color = 59, sprite = 801, scale = 0.7, },
        vehicle = { name = locale("blips.vehicle"), color = 59, sprite = 853, scale = 0.7, },
        point = { name = locale("blips.point"), color = 59, sprite = 270, scale = 0.5, },
    },

    -- Define task scenarios
    scenarios = {
        ["easy"] = {
            {
                disabled = false,

                name = locale("easy_task_name"),

                teamSize = { min = 1, max = 2 },
                cooldown = 120,

                vehicles = { { model = "edwmixer" } },

                rewards = {
                    money = { min = 2500, max = 5000 },
                    experience = { min = 100, max = 200 },
                },

                steps = {
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked on leader's map to get the mixer vehicle.",
                            "Go to the marked work zone to set up safety equipment.",
                            "Get the equipment from the mixer vehicle with target.",
                            "Place the equipment at the marked locations on the map.",
                            "Complete the safety setup before proceeding to concrete work.",
                        },

                        objects = {
                            {
                                model = "prop_mp_cone_02",
                                coords = vector4(-158.5672, -1566.5350, 34.07, 140.0),
                                holding = {
                                    offset = vector3(0.0, 0.0, -0.15),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                            },
                            {
                                model = "xm3_prop_xm3_road_barrier_01a",
                                coords = vector4(-160.22, -1565.24, 34.08, 140.0),
                                holding = {
                                    offset = vector3(0.0, 0.0, 0.0),
                                    rotation = vector3(0.0, 0.0, 0.0),
                                },
                            },
                            {
                                model = "prop_roadcone02a",
                                coords = vector4(-157.5385, -1567.3783, 34.05, 140.0),
                                holding = {
                                    offset = vector3(0.0, 0.0, -0.15),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                            },
                        },
                    },
                    {
                        key = "pour_concrete",

                        infoTexts = {
                            locale("pour_concrete.info_texts.1"),
                            locale("pour_concrete.info_texts.2"),
                            locale("pour_concrete.info_texts.3"),
                            locale("pour_concrete.info_texts.4"),
                        },

                        mixerVehicleModel = "edwmixer",

                        zones = {
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(-162.120, -1571.289, 34.205, 50.990),
                            },
                            {
                                model = "qua_asphalt_1",
                                coords = vector4(-171.103, -1579.233, 34.155, 52.262),
                            },
                            {
                                model = "qua_asphalt_3",
                                coords = vector4(-187.798, -1622.906, 32.564, 180.0),
                            },
                        },
                    },
                    {
                        key = "repair_hydrants",

                        infoTexts = {
                            locale("repair_hydrants.info_texts.1"),
                            locale("repair_hydrants.info_texts.2"),
                            locale("repair_hydrants.info_texts.3"),
                        },

                        waterLeakParticle = {
                            dict = "core",
                            name = "exp_hydrant",
                        },

                        hydrants = {
                            { model = "prop_fire_hydrant_1", coords = vector4(191.9400, -1769.6500, 28.1300, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(174.8200, -1795.8200, 28.0500, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(170.5014, -1749.6389, 28.1432, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(133.7867, -1761.9434, 28.0446, 0.0) },
                        },
                    },
                },
            },
            {
                disabled = false,

                name = locale("easy_task_name"),

                teamSize = { min = 1, max = 2 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 2500, max = 5000 },
                    experience = { min = 100, max = 200 },
                },

                steps = {
                    {
                        key = "broken_bridge_repair",

                        infoTexts = {
                            locale("broken_bridge_repair.info_texts.1"),
                            locale("broken_bridge_repair.info_texts.2"),
                            locale("broken_bridge_repair.info_texts.3"),
                        },

                        finalObject = {
                            model = "qua_bridge_part_full_1",
                            coords = vector4(51.356, -781.889, 43.633, 339.68),
                        },

                        objects = {
                            { model = "qua_bridge_part_1a", coords = vector4(52.091, -779.936, 43.551, 340.20) },
                            { model = "qua_bridge_part_2a", coords = vector4(51.313, -782.034, 43.550, 339.30) },
                            { model = "qua_bridge_part_3a", coords = vector4(50.543, -784.138, 43.546, 340.50) },
                        },
                    },
                    {
                        key = "broken_bridge_repair",

                        infoTexts = {
                            locale("broken_bridge_repair.info_texts.1"),
                            locale("broken_bridge_repair.info_texts.2"),
                            locale("broken_bridge_repair.info_texts.3"),
                        },

                        finalObject = {
                            model = "qua_bridge_part_full_2",
                            coords = vector4(-374.634, -718.248, 36.684, 353.49),
                        },

                        objects = {
                            { model = "qua_bridge_part_1b", coords = vector4(-374.118, -713.805, 36.681, 354.42) },
                            { model = "qua_bridge_part_2b", coords = vector4(-374.419, -716.786, 36.676, 354.17) },
                            { model = "qua_bridge_part_3b", coords = vector4(-374.759, -719.760, 36.673, 352.79) },
                            { model = "qua_bridge_part_4b", coords = vector4(-375.111, -722.665, 36.670, 353.39) },
                        },
                    },
                    {
                        key = "repair_electric_box",

                        infoTexts = {
                            locale("repair_electric_box.info_texts.1"),
                            locale("repair_electric_box.info_texts.2"),
                            locale("repair_electric_box.info_texts.3"),
                        },

                        boxes = {
                            {
                                coords = vector4(691.63, -399.79, 40.69, 150.0),
                                rotation = vector3(0.25, -1.3, 150.0),
                                model = "prop_elecbox_21",
                            },
                            {
                                coords = vector4(810.33, -754.10, 27.5, 90.0),
                                rotation = vector3(0.0, 0.0, 90.0),
                                model = "port_xr_elecbox_3",
                            },
                        },
                    },
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked broken fire hydrants.",
                            "Use Target to pick up the hydrants and place them at the specified points.",
                            "After placing all the hydrants, step will be complete.",
                        },

                        objects = {
                            { model = "prop_fire_hydrant_1", coords = vector4(228.5771, -1738.1125, 28.0460, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(238.3224, -1706.5365, 28.1551, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(137.1878, -1634.0964, 28.2916, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(125.8818, -1612.1572, 28.3525, 0.0) },
                        },
                    },
                },

                object_clearing = {
                    { model = 1848810133,  coords = vector3(52.481, -776.289, 43.155) },
                    { model = -1036807324, coords = vector3(51.950, -776.439, 43.170) },
                    { model = -1036807324, coords = vector3(51.970, -778.388, 43.168) },
                    { model = -1036807324, coords = vector3(50.072, -782.908, 43.166) },
                    { model = -1036807324, coords = vector3(49.846, -784.442, 43.178) },
                    { model = -1036807324, coords = vector3(48.364, -785.386, 43.202) },
                    { model = 1848810133,  coords = vector3(49.086, -786.153, 43.191) },
                    { model = -534360227,  coords = vector3(541.565, -570.883, 54.070) },
                    { model = 1848810133,  coords = vector3(536.904, -573.010, 53.917) },
                    { model = -534360227,  coords = vector3(544.028, -570.002, 54.042) },
                    { model = -534360227,  coords = vector3(545.914, -569.730, 54.069) },
                    { model = 765541575,   coords = vector3(541.421, -572.469, 54.133) },
                    { model = 765541575,   coords = vector3(543.713, -571.765, 54.142) },
                    { model = 765541575,   coords = vector3(546.217, -570.823, 54.059) },
                    { model = 1848810133,  coords = vector3(547.101, -569.985, 53.987) },
                },
            },
            {
                disabled = false,

                name = locale("easy_task_name"),

                teamSize = { min = 1, max = 2 },
                cooldown = 120,

                vehicles = { { model = "burrito" } },

                rewards = {
                    money = { min = 2500, max = 5000 },
                    experience = { min = 100, max = 200 },
                },

                steps = {
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked on leader's map to get the van.",
                            "Go to the marked work zone to get the pipes from the van and place them one by one.",
                            "After placing all the pipes, proceed to the next step.",
                        },

                        objects = {
                            { model = "edw_pipes_l",    coords = vector4(531.116, -1840.500, 27.023, -123.0) },
                            { model = "edw_pipes_10",   coords = vector4(530.447, -1840.182, 27.023, 145.5) },
                            { model = "edw_pipes_10",   coords = vector4(529.642, -1839.619, 27.023, 145.5) },
                            { model = "edw_pipes_10",   coords = vector4(528.833, -1839.053, 27.023, 145.5) },
                            { model = "edw_pipes_l",    coords = vector4(528.315, -1838.705, 27.023, 145.5) },
                            { model = "edw_pipes_05",   coords = vector4(528.505, -1838.247, 27.023, 235.0), rotation = vector3(0.0, 90.0, 235.0) },
                            { model = "edw_pipes_l",    coords = vector4(528.712, -1837.799, 27.023, -35.5) },
                            { model = "edw_pipes_15",   coords = vector4(528.015, -1837.277, 27.023, -35.5) },
                            { model = "edw_pipes_vana", coords = vector4(527.273, -1836.754, 27.023, -35.5) },
                            { model = "edw_pipes_05",   coords = vector4(526.949, -1836.523, 27.023, -35.5), rotation = vector3(0.0, -90.0, -35.5) },
                        },
                    },
                    {
                        key = "pipe_valve_opening",

                        infoTexts = {
                            locale("pipe_valve_opening.info_texts.1"),
                            locale("pipe_valve_opening.info_texts.2"),
                            locale("pipe_valve_opening.info_texts.3"),
                        },

                        valves = {
                            { model = "edw_pipes_vana", coords = vector4(527.273, -1836.754, 27.023, -35.5), spawned = true },
                        },
                    },
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked on leader's map to get the van.",
                            "Go to the marked work zone to get the pipes from the van and place them one by one.",
                            "After placing all the pipes, proceed to the next step.",
                        },

                        objects = {
                            { model = "edw_pipes_l",    coords = vector4(526.144, -1847.718, 27.023, -123.0) },
                            { model = "edw_pipes_10",   coords = vector4(525.475, -1847.400, 27.023, 145.5) },
                            { model = "edw_pipes_10",   coords = vector4(524.670, -1846.837, 27.023, 145.5) },
                            { model = "edw_pipes_10",   coords = vector4(523.861, -1846.271, 27.023, 145.5) },
                            { model = "edw_pipes_l",    coords = vector4(523.343, -1845.923, 27.023, 145.5) },
                            { model = "edw_pipes_05",   coords = vector4(523.533, -1845.465, 27.023, 235.0),  rotation = vector3(0.0, 90.0, 235.0) },
                            { model = "edw_pipes_l",    coords = vector4(523.740, -1845.017, 27.023, -35.5) },
                            { model = "edw_pipes_15",   coords = vector4(523.043, -1844.495, 27.023, -35.5) },
                            { model = "edw_pipes_vana", coords = vector4(522.301, -1843.972, 27.023, -35.5) },
                            { model = "edw_pipes_15",   coords = vector4(521.592, -1843.421, 27.023, -37.373) },
                        },
                    },
                    {
                        key = "pipe_valve_opening",

                        infoTexts = {
                            locale("pipe_valve_opening.info_texts.1"),
                            locale("pipe_valve_opening.info_texts.2"),
                            locale("pipe_valve_opening.info_texts.3"),
                        },

                        valves = {
                            { model = "edw_pipes_vana", coords = vector4(522.301, -1843.972, 27.023, -35.5), spawned = true },
                        },
                    },
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked on leader's map to get the van.",
                            "Go to the marked work zone to get the pipes from the van and place them one by one.",
                            "After placing all the pipes, proceed to the next step.",
                        },

                        objects = {
                            { model = "edw_pipes_15",    coords = vector4(1570.663, -1859.933, 93.045, -85.496) },
                            { model = "edw_pipes_15",    coords = vector4(1570.760, -1861.421, 93.049, 93.754) },
                            { model = "edw_pipes_l",     coords = vector4(1570.816, -1862.295, 93.061, 15.0),   rotation = vector3(-2.5, -2.0, -85.0) },
                            { model = "edw_pipes_15",    coords = vector4(1569.857, -1862.552, 93.066, 55.0),   rotation = vector3(-6.0, 0.0, 10.0) },
                            { model = "edw_pipes_15",    coords = vector4(1568.406, -1862.846, 92.992, 315.0),  rotation = vector3(-2.5, -4.6, 12.7) },
                            { model = "edw_pipes_15",    coords = vector4(1566.940, -1863.146, 92.901, 332.0),  rotation = vector3(-2.2, -2.3, 9.8) },
                            { model = "edw_pipes_15",    coords = vector4(1565.479, -1863.424, 92.842, 102.0),  rotation = vector3(8.1, 1.6, -168.3) },
                            { model = "edw_pipes_l",     coords = vector4(1564.621, -1863.611, 92.823, 0.0),    rotation = vector3(43.857, 11.724, -168.27) },
                            { model = "edw_pipes_vana2", coords = vector4(1564.507, -1863.509, 92.642, 0.0),    rotation = vector3(114.95, 3.0, 175.5) },
                        },
                    },
                    {
                        key = "pipe_valve_opening",

                        infoTexts = {
                            locale("pipe_valve_opening.info_texts.1"),
                            locale("pipe_valve_opening.info_texts.2"),
                            locale("pipe_valve_opening.info_texts.3"),
                        },

                        valves = {
                            { model = "edw_pipes_vana2", coords = vector4(1564.472, -1863.407, 92.790, 31.0), spawned = true },
                        },
                    },
                },
            },
            {
                disabled = false,

                name = locale("easy_task_name"),

                teamSize = { min = 1, max = 2 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 2500, max = 5000 },
                    experience = { min = 100, max = 200 },
                },

                steps = {
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked broken fire hydrants.",
                            "Use Target to pick up the hydrants and place them at the specified points.",
                            "After placing all the hydrants, step will be complete.",
                        },

                        objects = {
                            { model = "prop_fire_hydrant_1", coords = vector4(301.9610, -2024.9266, 19.3656, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(336.2795, -2028.9062, 20.6391, 0.0) },
                            { model = "prop_elecbox_21",     coords = vector4(311.928, -2039.596, 19.906, 141.11) },
                            { model = "prop_elecbox_21",     coords = vector4(330.422, -2016.559, 21.198, 321.24) },
                            { model = "prop_fire_hydrant_1", coords = vector4(351.5698, -2041.3225, 20.9981, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(338.4536, -2058.3516, 19.9100, 0.0) },
                        },
                    },
                    {
                        key = "repair_electric_box",

                        infoTexts = {
                            locale("repair_electric_box.info_texts.1"),
                            locale("repair_electric_box.info_texts.2"),
                            locale("repair_electric_box.info_texts.3"),
                        },

                        boxes = {
                            {
                                model = "prop_elecbox_21",
                                coords = vector4(311.928, -2039.596, 19.906, 141.11),
                            },
                            {
                                model = "prop_elecbox_21",
                                coords = vector4(330.422, -2016.559, 21.198, 321.24),
                            },
                        }
                    },
                    {
                        key = "repair_hydrants",

                        infoTexts = {
                            locale("repair_hydrants.info_texts.1"),
                            locale("repair_hydrants.info_texts.2"),
                            locale("repair_hydrants.info_texts.3"),
                        },

                        waterLeakParticle = {
                            dict = "core",
                            name = "exp_hydrant",
                        },

                        hydrants = {
                            { model = "prop_fire_hydrant_1", coords = vector4(301.9610, -2024.9266, 19.3656, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(336.2795, -2028.9062, 20.6391, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(351.5698, -2041.3225, 20.9981, 0.0) },
                            { model = "prop_fire_hydrant_1", coords = vector4(338.4536, -2058.3516, 19.9100, 0.0) },
                        }
                    },
                },
            }
        },
        ["medium"] = {
            {
                disabled = false,

                name = locale("medium_task_name"),

                teamSize = { min = 2, max = 4 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 4000, max = 7000 },
                    experience = { min = 200, max = 400 },
                },

                steps = {
                    {
                        key = "building_wall",

                        infoTexts = {
                            locale("building_wall.info_texts.1"),
                            locale("building_wall.info_texts.2"),
                            locale("building_wall.info_texts.3"),
                            locale("building_wall.info_texts.4"),
                        },

                        materialStackingPoints = {
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-1107.0018, -1662.4758, 6.9, 110.0),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 110.0,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-1092.1184, -1649.9521, 6.9, 45.0),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 110.0,
                                },
                            },
                        },

                        wallPanels = {
                            { model = "qua_build_wall_1", coords = vector4(-1105.600, -1667.993, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1106.229, -1667.093, 7.612, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1106.858, -1666.193, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1107.487, -1665.293, 7.612, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1108.116, -1664.393, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1108.745, -1663.493, 7.612, -145.0) },

                            { model = "qua_build_wall_1", coords = vector4(-1104.685, -1668.238, 7.612, 125.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1104.240, -1667.927, 7.612, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1103.346, -1667.293, 7.612, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1102.452, -1666.659, 7.612, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1101.558, -1666.025, 7.612, 125.341) },
                            { model = "qua_build_wall_6", coords = vector4(-1100.664, -1665.391, 7.612, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1099.770, -1664.757, 7.612, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1098.876, -1664.123, 7.612, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1097.982, -1663.489, 7.612, 125.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1097.088, -1662.855, 7.612, 125.341) },
                            { model = "qua_build_wall_1", coords = vector4(-1096.194, -1662.221, 7.612, 125.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1095.300, -1661.587, 7.612, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1094.406, -1660.953, 7.612, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1093.512, -1660.319, 7.612, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1092.618, -1659.685, 7.612, 125.341) },
                            { model = "qua_build_wall_6", coords = vector4(-1091.724, -1659.051, 7.612, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1090.830, -1658.417, 7.612, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1089.936, -1657.783, 7.612, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1089.042, -1657.149, 7.612, 125.341) },

                            { model = "qua_build_wall_1", coords = vector4(-1092.067, -1651.814, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1091.438, -1652.714, 7.612, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1090.809, -1653.614, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1090.180, -1654.514, 7.612, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1089.551, -1655.414, 7.612, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1088.922, -1656.314, 7.612, -145.0) },
                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(-1106.0364, -1661.2002, 7.3521, 35.1460) },
                            { coords = vector4(-1094.9969, -1660.7898, 7.3659, 214.2983) },
                            { coords = vector4(-1097.9159, -1662.9370, 7.3658, 216.9238) },
                            { coords = vector4(-1101.4131, -1665.3676, 7.3658, 210.7658) },
                            { coords = vector4(-1097.2506, -1657.4299, 7.3660, 37.7469) },
                            { coords = vector4(-1092.1932, -1651.7130, 7.3659, 37.3310) },
                            { coords = vector4(-1088.8662, -1656.4910, 7.3659, 221.5645) },
                            { coords = vector4(-1094.9187, -1653.5425, 10.2719, 37.1545) },
                            { coords = vector4(-1092.3108, -1651.6733, 10.2692, 17.6175) },
                            { coords = vector4(-1097.3066, -1657.5115, 10.2697, 47.1217) },
                            { coords = vector4(-1101.2225, -1658.0370, 10.2716, 41.0876) },
                            { coords = vector4(-1095.1913, -1660.9912, 10.1782, 262.6790) },
                            { coords = vector4(-1097.5781, -1662.7025, 10.1782, 178.4667) },

                        }
                    },
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked electric box with your vehicle.",
                            "Use target to pick up the electric box from the marked stacked area.",
                            "Place the electric box at the marked location.",
                            "After placing the box, proceed to the next step.",
                        },

                        objects = {
                            {
                                model = "m23_1_prop_m31_electricbox_02a",
                                coords = vector4(-1099.01, -1656.02, 7.81, 35.92),
                                holding = {
                                    offset = vector3(0.0, 0.0, -0.5),
                                },
                            },
                        },
                    },
                    {
                        key = "repair_electric_box",

                        infoTexts = {
                            locale("repair_electric_box.info_texts.1"),
                            locale("repair_electric_box.info_texts.2"),
                            locale("repair_electric_box.info_texts.3"),
                        },

                        boxes = {
                            {
                                model = "prop_elecbox_21",
                                coords = vector4(-1099.16, -1659.90, 3.73, 34.52),
                            },
                        },
                    },
                },

                object_clearing = {
                    { model = 904554844,  coords = vector3(-1103.163, -1665.843, 6.255) },
                    { model = 732255442,  coords = vector3(-1107.421, -1662.979, 6.311) },
                    { model = 732255442,  coords = vector3(-1096.291, -1661.301, 6.188) },
                    { model = -756713902, coords = vector3(-1091.272, -1657.003, 6.342) },
                }
            },
            {
                disabled = false,

                name = locale("medium_task_name"),

                teamSize = { min = 2, max = 4 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 4000, max = 7000 },
                    experience = { min = 200, max = 400 },
                },

                steps = {
                    {
                        key = "building_wall",

                        infoTexts = {
                            locale("building_wall.info_texts.1"),
                            locale("building_wall.info_texts.2"),
                            locale("building_wall.info_texts.3"),
                            locale("building_wall.info_texts.4"),
                        },

                        materialStackingPoints = {
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-949.8755, 384.6132, 73.0, 82.0),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 82.0,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-949.2848, 388.5599, 76.25, 318.8652),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 82.0,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-935.3911, 393.3365, 77.7282, 10.0),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 10.0,
                                },
                            },
                        },

                        wallPanels = {
                            { model = "qua_build_wall_1", coords = vector4(-955.920, 381.949, 73.649, 22.0) },
                            { model = "qua_build_wall_2", coords = vector4(-956.330, 382.960, 73.649, 22.0) },
                            { model = "qua_build_wall_3", coords = vector4(-956.737, 383.973, 73.649, 22.0) },
                            { model = "qua_build_wall_4", coords = vector4(-957.144, 384.987, 73.649, 22.0) },
                            { model = "qua_build_wall_5", coords = vector4(-957.549, 386.000, 73.649, 22.0) },
                            { model = "qua_build_wall_6", coords = vector4(-957.948, 387.022, 73.649, 22.0) },

                            { model = "qua_build_wall_1", coords = vector4(-955.058, 381.530, 73.649, 111.746) },
                            { model = "qua_build_wall_2", coords = vector4(-954.041, 381.937, 73.649, 111.746) },
                            { model = "qua_build_wall_3", coords = vector4(-953.022, 382.336, 73.649, 111.746) },
                            { model = "qua_build_wall_4", coords = vector4(-952.000, 382.744, 73.649, 111.746) },

                            { model = "qua_build_wall_1", coords = vector4(-952.399, 398.932, 76.512, -68.694) },
                            { model = "qua_build_wall_2", coords = vector4(-953.415, 398.536, 76.512, -68.694) },
                            { model = "qua_build_wall_3", coords = vector4(-954.437, 398.141, 76.512, -68.694) },

                            { model = "qua_build_wall_1", coords = vector4(-933.912, 389.969, 78.194, 111.249) },
                            { model = "qua_build_wall_2", coords = vector4(-934.924, 389.568, 78.194, 111.249) },
                            { model = "qua_build_wall_3", coords = vector4(-935.949, 389.176, 78.194, 111.249) },
                            { model = "qua_build_wall_4", coords = vector4(-940.936, 387.202, 78.194, 111.249) },
                            { model = "qua_build_wall_5", coords = vector4(-941.958, 386.805, 78.194, 111.249) },
                            { model = "qua_build_wall_6", coords = vector4(-942.980, 386.415, 78.194, 111.249) },
                            { model = "qua_build_wall_5", coords = vector4(-943.183, 386.355, 78.194, 111.249) },

                            { model = "qua_build_wall_1", coords = vector4(-953.269, 390.846, 76.650, 21.055) },
                            { model = "qua_build_wall_2", coords = vector4(-952.895, 389.823, 76.650, 21.055) },
                            { model = "qua_build_wall_3", coords = vector4(-952.507, 388.820, 76.650, 21.055) },
                            { model = "qua_build_wall_4", coords = vector4(-952.151, 387.790, 76.650, 21.055) },
                            { model = "qua_build_wall_5", coords = vector4(-951.734, 386.777, 76.650, 21.055) },
                            { model = "qua_build_wall_6", coords = vector4(-951.350, 385.776, 76.650, 21.055) },
                            { model = "qua_build_wall_5", coords = vector4(-950.951, 384.761, 76.650, 21.055) },
                            { model = "qua_build_wall_4", coords = vector4(-950.551, 383.759, 76.650, 21.055) },

                            { model = "qua_build_wall_1", coords = vector4(-949.394, 382.707, 76.650, 111.055) },
                            { model = "qua_build_wall_2", coords = vector4(-948.372, 383.099, 76.650, 111.055) },
                            { model = "qua_build_wall_3", coords = vector4(-947.352, 383.494, 76.650, 111.055) },
                            { model = "qua_build_wall_4", coords = vector4(-946.418, 383.878, 76.650, 111.055) },
                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(-939.8865, 397.1401, 77.7735, 191.8831) },
                            { coords = vector4(-943.5002, 395.7277, 77.7282, 197.6680) },
                            { coords = vector4(-941.5059, 401.3287, 77.7812, 10.5418) },
                            { coords = vector4(-932.7358, 390.4416, 79.1407, 114.2575) },
                            { coords = vector4(-928.0201, 392.2134, 79.1407, 290.1321) },
                            { coords = vector4(-932.4883, 393.7117, 79.1955, 27.0614) },
                            { coords = vector4(-929.2566, 395.4334, 79.2266, 297.1457) },
                            { coords = vector4(-931.0695, 400.1649, 79.2285, 287.8472) },
                            { coords = vector4(-937.6310, 403.1856, 79.1416, 109.6105) },
                            { coords = vector4(-933.9263, 398.8377, 79.2225, 98.3814) },
                        }
                    },
                    {
                        key = "repair_electric_box",

                        infoTexts = {
                            locale("repair_electric_box.info_texts.1"),
                            locale("repair_electric_box.info_texts.2"),
                            locale("repair_electric_box.info_texts.3"),
                        },

                        boxes = {
                            {
                                model = "prop_elecbox_21",
                                coords = vector4(-932.11, 399.732, 81.36, 200.19)
                            },
                        },
                    },
                },
            },
            {
                disabled = false,

                name = locale("medium_task_name"),

                teamSize = { min = 2, max = 4 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 4000, max = 7000 },
                    experience = { min = 200, max = 400 },
                },

                steps = {
                    {
                        key = "building_wall",

                        infoTexts = {
                            locale("building_wall.info_texts.1"),
                            locale("building_wall.info_texts.2"),
                            locale("building_wall.info_texts.3"),
                            locale("building_wall.info_texts.4"),
                        },

                        materialStackingPoints = {
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(-1102.1705, -1661.9054, 10.1576, 214.9516),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 214.0,
                                },
                            },
                        },

                        wallPanels = {
                            { model = "qua_build_wall_6", coords = vector4(-1100.664, -1665.391, 10.600, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1099.770, -1664.757, 10.600, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1098.876, -1664.123, 10.600, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1097.982, -1663.489, 10.600, 125.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1097.088, -1662.855, 10.600, 125.341) },
                            { model = "qua_build_wall_1", coords = vector4(-1096.194, -1662.221, 10.600, 125.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1095.300, -1661.587, 10.600, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1094.406, -1660.953, 10.600, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1093.512, -1660.319, 10.600, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1092.618, -1659.685, 10.600, 125.341) },
                            { model = "qua_build_wall_6", coords = vector4(-1091.724, -1659.051, 10.600, 125.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1090.830, -1658.417, 10.600, 125.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1089.936, -1657.783, 10.600, 125.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1089.042, -1657.149, 10.600, 125.341) },

                            { model = "qua_build_wall_1", coords = vector4(-1092.067, -1651.814, 10.600, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1091.438, -1652.714, 10.600, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1090.809, -1653.614, 10.600, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1090.180, -1654.514, 10.600, -145.0) },
                            { model = "qua_build_wall_1", coords = vector4(-1089.551, -1655.414, 10.600, 35.0) },
                            { model = "qua_build_wall_5", coords = vector4(-1088.922, -1656.314, 10.600, -145.0) },

                            { model = "qua_build_wall_1", coords = vector4(-1098.783, -1662.399, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_2", coords = vector4(-1099.690, -1663.023, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_3", coords = vector4(-1100.587, -1663.647, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_4", coords = vector4(-1101.468, -1664.265, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },

                            { model = "qua_build_wall_1", coords = vector4(-1094.363, -1659.311, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_2", coords = vector4(-1093.495, -1658.656, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_3", coords = vector4(-1092.581, -1658.066, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },

                            { model = "qua_build_wall_1", coords = vector4(-1090.769, -1656.755, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_2", coords = vector4(-1089.856, -1656.138, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },
                            { model = "qua_build_wall_3", coords = vector4(-1091.641, -1657.414, 9.130, -55.0),   rotation = vector3(0.0, 90.000, -55.0) },

                            { model = "qua_build_wall_1", coords = vector4(-1104.643, -1659.784, 10.600, 305.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1103.749, -1659.150, 10.600, 305.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1102.855, -1658.516, 10.600, 305.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1101.961, -1657.882, 10.600, 305.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1101.067, -1657.248, 10.600, 305.341) },
                            { model = "qua_build_wall_6", coords = vector4(-1100.173, -1656.614, 10.600, 305.341) },
                            { model = "qua_build_wall_5", coords = vector4(-1099.279, -1655.980, 10.600, 305.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1098.385, -1655.346, 10.600, 305.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1097.491, -1654.712, 10.600, 305.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1096.597, -1654.078, 10.600, 305.341) },
                            { model = "qua_build_wall_1", coords = vector4(-1095.703, -1653.444, 10.600, 305.341) },
                            { model = "qua_build_wall_2", coords = vector4(-1094.809, -1652.810, 10.600, 305.341) },
                            { model = "qua_build_wall_3", coords = vector4(-1093.915, -1652.176, 10.600, 305.341) },
                            { model = "qua_build_wall_4", coords = vector4(-1093.021, -1651.542, 10.600, 305.341) },

                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(-1106.0364, -1661.2002, 7.3521, 35.1460) },
                            { coords = vector4(-1094.9969, -1660.7898, 7.3659, 214.2983) },
                            { coords = vector4(-1097.9159, -1662.9370, 7.3658, 216.9238) },
                            { coords = vector4(-1101.4131, -1665.3676, 7.3658, 210.7658) },
                            { coords = vector4(-1097.2506, -1657.4299, 7.3660, 37.7469) },
                            { coords = vector4(-1092.1932, -1651.7130, 7.3659, 37.3310) },
                            { coords = vector4(-1088.8662, -1656.4910, 7.3659, 221.5645) },
                            { coords = vector4(-1094.9187, -1653.5425, 10.2719, 37.1545) },
                            { coords = vector4(-1092.3108, -1651.6733, 10.2692, 17.6175) },
                            { coords = vector4(-1097.3066, -1657.5115, 10.2697, 47.1217) },
                            { coords = vector4(-1101.2225, -1658.0370, 10.2716, 41.0876) },
                            { coords = vector4(-1095.1913, -1660.9912, 10.1782, 262.6790) },
                            { coords = vector4(-1097.5781, -1662.7025, 10.1782, 178.4667) },

                        }
                    },
                },

                object_clearing = {
                    { model = 904554844,  coords = vector3(-1103.163, -1665.843, 6.255) },
                    { model = 732255442,  coords = vector3(-1107.421, -1662.979, 6.311) },
                    { model = 732255442,  coords = vector3(-1096.291, -1661.301, 6.188) },
                    { model = -756713902, coords = vector3(-1091.272, -1657.003, 6.342) },
                }
            },
            {
                disabled = false,

                name = locale("easy_task_name"),

                teamSize = { min = 1, max = 2 },
                cooldown = 120,

                vehicles = { { model = "edwmixer" } },

                rewards = {
                    money = { min = 2500, max = 5000 },
                    experience = { min = 100, max = 200 },
                },

                steps = {
                    {
                        key = "pour_concrete",

                        infoTexts = {
                            locale("pour_concrete.info_texts.1"),
                            locale("pour_concrete.info_texts.2"),
                            locale("pour_concrete.info_texts.3"),
                            locale("pour_concrete.info_texts.4"),
                        },

                        mixerVehicleModel = "edwmixer",

                        zones = {
                            { model = "qua_asphalt_1", coords = vector4(1137.717, 2118.114, 54.939, 0.0) },
                            { model = "qua_asphalt_1", coords = vector4(1137.707, 2120.998, 54.939, 0.0) },
                            { model = "qua_asphalt_1", coords = vector4(1137.712, 2124.104, 54.929, 0.0) },
                            { model = "qua_asphalt_2", coords = vector4(1138.037, 2128.225, 54.927, 0.0) },
                            { model = "qua_asphalt_2", coords = vector4(1138.065, 2132.438, 54.937, 0.0) },
                            { model = "qua_asphalt_2", coords = vector4(1145.159, 2132.715, 54.936, 0.0) },
                            { model = "qua_asphalt_2", coords = vector4(1144.951, 2126.887, 54.956, 0.0) },
                            { model = "qua_asphalt_2", coords = vector4(1144.897, 2123.285, 54.949, 0.0) },
                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(1134.6658, 2102.1523, 55.7950, 89.4771) },
                            { coords = vector4(1134.6886, 2100.0984, 55.7950, 88.9998) },
                            { coords = vector4(1134.6583, 2098.0000, 55.7950, 86.5523) },
                            { coords = vector4(1134.6211, 2095.7825, 55.7950, 122.0997) },
                            { coords = vector4(1134.6503, 2093.7131, 55.7950, 104.5698) },
                            { coords = vector4(1134.6372, 2091.2405, 55.7950, 109.1053) },
                            { coords = vector4(1134.7898, 2089.1943, 55.7950, 177.4987) },
                            { coords = vector4(1136.8082, 2089.2119, 55.7950, 174.2934) },
                            { coords = vector4(1138.9393, 2089.2017, 55.7950, 180.8009) },
                            { coords = vector4(1141.1904, 2089.1855, 55.7950, 183.6217) },
                            { coords = vector4(1143.2737, 2089.0962, 55.7950, 159.6198) },
                            { coords = vector4(1145.7410, 2089.0793, 55.7950, 230.0838) },
                            { coords = vector4(1148.1277, 2089.1343, 55.7950, 205.0870) },
                        }
                    },
                },
            },
            {
                disabled = false,

                name = locale("medium_task_name"),

                teamSize = { min = 1, max = 4 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 4000, max = 7000 },
                    experience = { min = 200, max = 400 },
                },

                steps = {
                    {
                        key = "building_wall",

                        infoTexts = {
                            locale("building_wall.info_texts.1"),
                            locale("building_wall.info_texts.2"),
                            locale("building_wall.info_texts.3"),
                            locale("building_wall.info_texts.4"),
                        },

                        materialStackingPoints = {
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(988.0853, 2377.2598, 51.8366, 308.3748),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 5,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 308.3748,
                                },
                            },
                        },

                        wallPanels = {
                            { model = "qua_build_wall_1", coords = vector4(995.073, 2381.639, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(993.980, 2381.642, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(992.883, 2381.634, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(991.802, 2381.631, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(990.705, 2381.655, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(989.639, 2381.662, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(988.547, 2381.672, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(987.452, 2381.662, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(986.371, 2381.660, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(985.289, 2381.656, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(984.229, 2381.643, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(983.139, 2381.629, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(982.858, 2381.619, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(994.997, 2367.071, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(993.904, 2367.071, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(992.934, 2367.056, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(991.838, 2367.052, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(990.750, 2367.069, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(989.670, 2367.059, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(988.799, 2367.055, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(987.708, 2367.056, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(986.641, 2367.049, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(985.562, 2367.048, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(984.516, 2367.023, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(983.421, 2367.009, 52.244, 90.0) },
                            { model = "qua_build_wall_1", coords = vector4(982.729, 2367.002, 52.244, 90.0) },
                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(996.7670, 2381.2341, 51.7350, 89.6821) },
                            { coords = vector4(996.3863, 2371.3423, 51.7350, 97.0407) },
                            { coords = vector4(1002.9321, 2360.8154, 51.7350, 264.0331) },
                            { coords = vector4(1002.9286, 2371.1897, 51.7350, 289.1603) },
                            { coords = vector4(1003.5383, 2380.8320, 51.7250, 356.0996) },
                            { coords = vector4(1009.7288, 2381.2620, 51.7250, 261.8151) },
                            { coords = vector4(1009.6203, 2371.2153, 51.7250, 241.1481) },
                            { coords = vector4(1009.6130, 2360.7717, 51.7250, 278.8542) },
                            { coords = vector4(1009.9916, 2350.2566, 51.7250, 192.7959) },
                            { coords = vector4(1003.6548, 2350.1240, 51.7250, 95.7104) },
                        }
                    },
                },
            },
        },
        ["hard"] = {
            {
                disabled = false,

                name = locale("medium_task_name"),

                teamSize = { min = 3, max = 4 },
                cooldown = 120,

                vehicles = { { model = "edwmixer" }, { model = "bison3" } },

                rewards = {
                    money = { min = 4000, max = 7000 },
                    experience = { min = 200, max = 400 },
                },

                steps = {
                    {
                        key = "pour_concrete",

                        infoTexts = {
                            locale("pour_concrete.info_texts.1"),
                            locale("pour_concrete.info_texts.2"),
                            locale("pour_concrete.info_texts.3"),
                            locale("pour_concrete.info_texts.4"),
                        },

                        mixerVehicleModel = "edwmixer",

                        zones = {
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(91.97, -608.90, 30.74, 250.0),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(89.38, -615.44, 30.72, 250.0),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(87.104, -622.380, 30.733, 250.0),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(84.917, -626.929, 30.762, 160.0),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(82.806, -632.752, 30.762, 160.0),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(81.867, -634.019, 30.778, 160.0),
                            },
                            {
                                model = "qua_asphalt_1",
                                coords = vector4(80.991, -636.610, 29.1, 160.0),
                                rotation = vector3(90.0, 0.0, 160.0),
                                completeImmediately = true,
                            },
                        },
                    },
                    {
                        key = "object_placement",
                        infoTexts = {
                            "Go to the marked on leader's map to get the van.",
                            "Go to the marked work zone to get the pipes from the van and place them one by one.",
                            "After placing all the pipes, proceed to the next step.",
                        },

                        objects = {
                            { model = "edw_pipes_15",    coords = vector4(80.647, -637.495, 29.0, 70.0) },                                                 --1:1
                            { model = "edw_pipes_15",    coords = vector4(81.283, -637.715, 29.0, 70.0) },                                                 --1:2
                            { model = "edw_pipes_15",    coords = vector4(81.924, -637.951, 29.0, 70.0) },                                                 --1:3

                            { model = "edw_pipes_15",    coords = vector4(80.143, -638.889, 29.0, 70.0) },                                                 --2:1
                            { model = "edw_pipes_15",    coords = vector4(80.779, -639.109, 29.0, 70.0) },                                                 --2:2
                            { model = "edw_pipes_15",    coords = vector4(81.420, -639.345, 29.0, 70.0) },                                                 --2:3

                            { model = "edw_pipes_15",    coords = vector4(79.639, -640.283, 29.0, 70.0) },                                                 --3:1
                            { model = "edw_pipes_15",    coords = vector4(80.275, -640.503, 29.0, 70.0) },                                                 --3:2
                            { model = "edw_pipes_15",    coords = vector4(80.916, -640.739, 29.0, 70.0) },                                                 --3:3

                            { model = "edw_pipes_15",    coords = vector4(79.135, -641.677, 29.0, 70.0) },                                                 --4:1
                            { model = "edw_pipes_15",    coords = vector4(79.771, -641.897, 29.0, 70.0) },                                                 --4:2
                            { model = "edw_pipes_15",    coords = vector4(80.412, -642.133, 29.0, 70.0) },                                                 --4:3

                            { model = "edw_pipes_15",    coords = vector4(78.631, -643.071, 29.0, 70.0) },                                                 --5:1
                            { model = "edw_pipes_15",    coords = vector4(79.267, -643.291, 29.0, 70.0) },                                                 --5:2
                            { model = "edw_pipes_15",    coords = vector4(79.908, -643.527, 29.0, 70.0) },                                                 --5:3

                            { model = "edw_pipes_15",    coords = vector4(78.127, -644.465, 29.0, 70.0) },                                                 --6:1
                            { model = "edw_pipes_15",    coords = vector4(78.763, -644.685, 29.0, 70.0) },                                                 --6:2
                            { model = "edw_pipes_15",    coords = vector4(79.404, -644.921, 29.0, 70.0) },                                                 --6:2

                            { model = "edw_pipes_15",    coords = vector4(77.623, -645.859, 29.0, 70.0) },                                                 --7:1
                            { model = "edw_pipes_15",    coords = vector4(78.259, -646.079, 29.0, 70.0) },                                                 --7:2
                            { model = "edw_pipes_15",    coords = vector4(78.900, -646.315, 29.0, 70.0) },                                                 --7:3

                            { model = "edw_pipes_15",    coords = vector4(77.119, -647.253, 29.0, 70.0) },                                                 --8:1
                            { model = "edw_pipes_15",    coords = vector4(77.755, -647.473, 29.0, 70.0) },                                                 --8:2
                            { model = "edw_pipes_15",    coords = vector4(78.396, -647.709, 29.0, 70.0) },                                                 --8:3

                            { model = "edw_pipes_15",    coords = vector4(76.615, -648.647, 29.0, 70.0) },                                                 --9:1
                            { model = "edw_pipes_15",    coords = vector4(77.251, -648.867, 29.0, 70.0) },                                                 --9:2
                            { model = "edw_pipes_15",    coords = vector4(77.892, -649.103, 29.0, 70.0) },                                                 --9:3

                            { model = "edw_pipes_15",    coords = vector4(76.111, -650.041, 29.0, 70.0) },                                                 --10:1
                            { model = "edw_pipes_15",    coords = vector4(76.747, -650.261, 29.0, 70.0) },                                                 --10:2
                            { model = "edw_pipes_15",    coords = vector4(77.388, -650.497, 29.0, 70.0) },                                                 --10:3

                            { model = "edw_pipes_15",    coords = vector4(75.607, -651.435, 29.0, 70.0) },                                                 --11:1
                            { model = "edw_pipes_15",    coords = vector4(76.243, -651.655, 29.0, 70.0) },                                                 --11:2
                            { model = "edw_pipes_15",    coords = vector4(76.884, -651.891, 29.0, 70.0) },                                                 --11:3

                            { model = "edw_pipes_15",    coords = vector4(75.103, -652.829, 29.0, 70.0) },                                                 --12:1
                            { model = "edw_pipes_15",    coords = vector4(75.739, -653.049, 29.0, 70.0) },                                                 --12:2
                            { model = "edw_pipes_15",    coords = vector4(76.380, -653.285, 29.0, 70.0) },                                                 --12:3

                            { model = "edw_pipes_15",    coords = vector4(74.599, -654.223, 29.0, 70.0) },                                                 --13:1
                            { model = "edw_pipes_15",    coords = vector4(75.235, -654.443, 29.0, 70.0) },                                                 --13:2
                            { model = "edw_pipes_15",    coords = vector4(75.876, -654.679, 29.0, 70.0) },                                                 --13:3

                            { model = "edw_pipes_15",    coords = vector4(74.095, -655.617, 29.0, 70.0) },                                                 --14:1
                            { model = "edw_pipes_15",    coords = vector4(74.731, -655.837, 29.0, 70.0) },                                                 --14:2
                            { model = "edw_pipes_15",    coords = vector4(75.372, -656.073, 29.0, 70.0) },                                                 --14:3

                            { model = "edw_pipes_15",    coords = vector4(73.591, -657.011, 29.0, 70.0) },                                                 --15:1
                            { model = "edw_pipes_15",    coords = vector4(74.227, -657.231, 29.0, 70.0) },                                                 --15:2
                            { model = "edw_pipes_15",    coords = vector4(74.868, -657.467, 29.0, 70.0) },                                                 --15:3

                            { model = "edw_pipes_15",    coords = vector4(73.087, -658.405, 29.0, 70.0) },                                                 --16:1
                            { model = "edw_pipes_15",    coords = vector4(73.723, -658.625, 29.0, 70.0) },                                                 --16:2
                            { model = "edw_pipes_15",    coords = vector4(74.364, -658.861, 29.0, 70.0) },                                                 --16:3

                            { model = "edw_pipes_15",    coords = vector4(72.583, -659.799, 29.0, 70.0) },                                                 --17:1
                            { model = "edw_pipes_15",    coords = vector4(73.219, -660.019, 29.0, 70.0) },                                                 --17:2
                            { model = "edw_pipes_15",    coords = vector4(73.860, -660.255, 29.0, 70.0) },                                                 --17:3

                            { model = "edw_pipes_15",    coords = vector4(72.079, -661.193, 29.0, 70.0) },                                                 --18:1
                            { model = "edw_pipes_15",    coords = vector4(72.715, -661.413, 29.0, 70.0) },                                                 --18:2
                            { model = "edw_pipes_15",    coords = vector4(73.356, -661.649, 29.0, 70.0) },                                                 --18:3

                            { model = "edw_pipes_15",    coords = vector4(71.575, -662.587, 29.0, 70.0) },                                                 --19:1
                            { model = "edw_pipes_15",    coords = vector4(72.211, -662.807, 29.0, 70.0) },                                                 --19:2
                            { model = "edw_pipes_15",    coords = vector4(72.852, -663.043, 29.0, 70.0) },                                                 --19:3

                            { model = "edw_pipes_15",    coords = vector4(71.071, -663.981, 29.0, 70.0) },                                                 --20:1
                            { model = "edw_pipes_15",    coords = vector4(71.707, -664.201, 29.0, 70.0) },                                                 --20:2
                            { model = "edw_pipes_15",    coords = vector4(72.348, -664.437, 29.0, 70.0) },                                                 --20:3

                            { model = "edw_pipes_l",     coords = vector4(70.767, -664.806, 29.0, 70.0),    rotation = vector3(-90.0, -0.047, -109.922) }, --21:1
                            { model = "edw_pipes_l",     coords = vector4(71.403, -665.026, 29.0, 70.0),    rotation = vector3(-90.0, -0.047, -109.922) }, --21:2
                            { model = "edw_pipes_l",     coords = vector4(72.044, -665.262, 29.0, 70.0),    rotation = vector3(-90.0, -0.047, -109.922) }, --21:3

                            { model = "edw_pipes_vana2", coords = vector4(70.727, -664.917, 29.194, 10.343) },                                             --22:1
                            { model = "edw_pipes_vana2", coords = vector4(71.363, -665.137, 29.194, 10.343) },                                             --22:2
                            { model = "edw_pipes_vana2", coords = vector4(72.004, -665.373, 29.194, 10.343) },                                             --22:3
                        },
                    },
                    {
                        key = "pour_concrete",

                        infoTexts = {
                            locale("pour_concrete.info_texts.1"),
                            locale("pour_concrete.info_texts.2"),
                            locale("pour_concrete.info_texts.3"),
                            locale("pour_concrete.info_texts.4"),
                        },

                        mixerVehicleModel = "edwmixer",

                        zones = {
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(80.205, -639.585, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(78.200, -645.021, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(76.190, -650.461, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(74.180, -655.898, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(72.183, -661.342, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(70.182, -666.784, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(68.166, -672.218, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(66.146, -677.655, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(64.143, -683.091, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(62.179, -688.498, 30.792, 160.000),
                            },
                            {
                                model = "qua_asphalt_2",
                                coords = vector4(60.671, -693.328, 30.368, 157.160),
                                rotation = vector3(-8.406, -0.424, 157.160),
                            },
                        },
                    },
                },

                object_clearing = {
                    { model = 765541575,  coords = vector3(91.290, -604.480, 30.614) },
                    { model = 765541575,  coords = vector3(92.760, -602.694, 30.616) },
                    { model = 765541575,  coords = vector3(94.405, -601.043, 30.624) },
                    { model = -57215983,  coords = vector3(93.988, -605.029, 30.657) },
                    { model = -534360227, coords = vector3(95.768, -600.201, 30.627) },
                    { model = 765541575,  coords = vector3(96.228, -602.005, 30.627) },
                    { model = 765541575,  coords = vector3(96.509, -604.425, 30.590) },
                    { model = 765541575,  coords = vector3(96.173, -606.844, 30.629) },
                    { model = -534360227, coords = vector3(90.595, -605.362, 30.619) },
                    { model = -534360227, coords = vector3(95.580, -608.594, 30.632) },
                }
            },
            {
                disabled = false,

                name = locale("hard_task_name"),

                teamSize = { min = 3, max = 4 },
                cooldown = 120,

                vehicles = { { model = "bison3" } },

                rewards = {
                    money = { min = 6000, max = 10000 },
                    experience = { min = 300, max = 600 },
                },

                steps = {
                    {
                        key = "building_wall",

                        infoTexts = {
                            locale("building_wall.info_texts.1"),
                            locale("building_wall.info_texts.2"),
                            locale("building_wall.info_texts.3"),
                            locale("building_wall.info_texts.4"),
                        },

                        materialStackingPoints = {
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(34.0603, -424.3539, 65.0299, 136.8200),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 3,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 136.8200,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(33.8915, -425.0659, 55.2848, 136.3698),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 3,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 136.8200,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(33.5471, -424.3392, 45.5577, 136.0343),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 3,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 136.8200,
                                },
                            },
                            {
                                model = "qua_build_wall_1",
                                coords = vector4(76.1593, -400.9990, 37.5522, 228.9198),
                                gap = { x = -0.08, y = 0.0, z = 0.0 },
                                count = 6,
                                holding = {
                                    offset = vector3(0.0, -0.12, 0.25),
                                    rotation = vector3(0.0, 0.0, 90.0),
                                },
                                zone = {
                                    size = vector3(1.0, 1.5, 2.5),
                                    rotation = 228.8200,
                                },
                            },
                        },

                        wallPanels = {
                            { model = "qua_build_wall_1", coords = vector4(33.702, -428.268, 46.126, -20.0) },
                            { model = "qua_build_wall_2", coords = vector4(33.333, -429.300, 46.126, -20.0) },
                            { model = "qua_build_wall_3", coords = vector4(32.960, -430.335, 46.126, -20.0) },
                            { model = "qua_build_wall_1", coords = vector4(33.702, -428.268, 55.884, -20.0) },
                            { model = "qua_build_wall_2", coords = vector4(33.333, -429.300, 55.884, -20.0) },
                            { model = "qua_build_wall_3", coords = vector4(32.960, -430.335, 55.884, -20.0) },
                            { model = "qua_build_wall_1", coords = vector4(33.702, -428.268, 65.5, -20.0) },
                            { model = "qua_build_wall_2", coords = vector4(33.333, -429.300, 65.5, -20.0) },
                            { model = "qua_build_wall_3", coords = vector4(32.960, -430.335, 65.5, -20.0) },

                            { model = "qua_build_wall_1", coords = vector4(80.033, -402.436, 38.062, -19.096) },
                            { model = "qua_build_wall_2", coords = vector4(80.391, -401.401, 38.062, -19.096) },
                            { model = "qua_build_wall_3", coords = vector4(80.746, -400.374, 38.062, -19.096) },

                            { model = "qua_build_wall_1", coords = vector4(80.074, -403.255, 38.073, 250.000) },
                            { model = "qua_build_wall_2", coords = vector4(81.111, -403.620, 38.073, 250.000) },
                            { model = "qua_build_wall_3", coords = vector4(82.148, -403.985, 38.073, 250.000) },
                            { model = "qua_build_wall_4", coords = vector4(83.185, -404.350, 38.073, 250.000) },
                            { model = "qua_build_wall_5", coords = vector4(84.222, -404.715, 38.073, 250.000) },
                            { model = "qua_build_wall_6", coords = vector4(85.259, -405.080, 38.073, 250.000) },
                            { model = "qua_build_wall_5", coords = vector4(86.296, -405.445, 38.073, 250.000) },
                            { model = "qua_build_wall_4", coords = vector4(87.537, -406.012, 38.073, -110.000) },
                            { model = "qua_build_wall_3", coords = vector4(88.328, -406.291, 38.073, -110.000) },
                            { model = "qua_build_wall_2", coords = vector4(89.361, -406.670, 38.073, -110.000) },
                            { model = "qua_build_wall_1", coords = vector4(90.395, -407.039, 38.073, -110.000) },
                            { model = "qua_build_wall_2", coords = vector4(91.437, -407.395, 38.073, -110.000) },
                            { model = "qua_build_wall_3", coords = vector4(92.469, -407.771, 38.073, -110.000) },
                            { model = "qua_build_wall_4", coords = vector4(93.508, -408.128, 38.073, -110.000) },
                            { model = "qua_build_wall_5", coords = vector4(94.539, -408.513, 38.073, -110.000) },
                            { model = "qua_build_wall_6", coords = vector4(95.559, -408.858, 38.073, -106.522) },
                            { model = "qua_build_wall_1", coords = vector4(96.327, -409.132, 38.073, -110.000) },

                            { model = "qua_build_wall_1", coords = vector4(97.404, -409.610, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(98.430, -409.976, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(99.450, -410.338, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(100.481, -410.703, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(101.507, -411.066, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(102.538, -411.435, 38.231, 70.424) },
                            { model = "qua_build_wall_1", coords = vector4(103.561, -411.799, 38.231, 70.424) },
                        },
                    },
                    {
                        key = "object_placement",

                        infoTexts = {
                            "Go to the marked on leader's map to get the van.",
                            "Go to the marked work zone to get the pipes from the van and place them one by one.",
                            "After placing all the pipes, proceed to the next step.",
                        },

                        objects = {
                            { model = "edw_pipes_l",     coords = vector4(65.500, -416.828, 37.112, -20.686) },
                            { model = "edw_pipes_10",    coords = vector4(65.355, -417.562, 37.112, 70.661) },
                            { model = "edw_pipes_10",    coords = vector4(65.029, -418.497, 37.112, 70.661) },
                            { model = "edw_pipes_10",    coords = vector4(64.720, -419.435, 37.112, 70.661) },
                            { model = "edw_pipes_15",    coords = vector4(64.316, -420.611, 37.112, 71.122) },
                            { model = "edw_pipes_l",     coords = vector4(64.030, -421.440, 37.112, -107.59), rotation = vector3(90.82, -0.02, -107.59) },
                            { model = "edw_pipes_05",    coords = vector4(64.004, -421.550, 36.618, 36.783) },

                            { model = "edw_pipes_10",    coords = vector4(65.764, -415.147, 37.061, -20.842) },
                            { model = "edw_pipes_l",     coords = vector4(66.494, -415.305, 37.058, -110.628) },
                            { model = "edw_pipes_10",    coords = vector4(66.710, -414.719, 37.063, 70.199) },
                            { model = "edw_pipes_10",    coords = vector4(67.036, -413.784, 37.059, -109.131) },
                            { model = "edw_pipes_10",    coords = vector4(67.371, -412.852, 37.064, 70.595) },
                            { model = "edw_pipes_15",    coords = vector4(67.795, -411.682, 37.066, 69.992) },
                            { model = "edw_pipes_15",    coords = vector4(68.301, -410.279, 37.067, 70.020) },
                            { model = "edw_pipes_l",     coords = vector4(68.599, -409.446, 37.067, 70.847),  rotation = vector3(0.020, 0.001, 70.847) },
                            { model = "edw_pipes_15",    coords = vector4(69.562, -409.673, 37.061, -19.847) },
                            { model = "edw_pipes_l",     coords = vector4(70.378, -409.975, 37.063, -21.899) },
                            { model = "edw_pipes_vana2", coords = vector4(70.409, -410.203, 37.070, -21.974), rotation = vector3(87.831, -0.413, -21.974) },
                        },
                    },
                    {
                        key = "welding",
                        infoTexts = {
                            locale("welding.info_texts.1"),
                            locale("welding.info_texts.2"),
                            locale("welding.info_texts.3"),
                        },

                        points = {
                            { coords = vector4(32.0483, -419.4027, 45.5509, 68.1821) },
                            { coords = vector4(29.4102, -418.5815, 45.5504, 256.6776) },
                            { coords = vector4(25.6903, -435.2539, 45.5037, 81.0667) },
                            { coords = vector4(39.3681, -440.3204, 45.5042, 248.1971) },
                            { coords = vector4(51.9112, -408.1862, 45.5007, 334.5702) },
                            { coords = vector4(48.9833, -394.3319, 45.5008, 89.7037) },
                            { coords = vector4(41.5044, -391.3643, 45.5466, 41.9872) },
                            { coords = vector4(33.7930, -388.7259, 45.5020, 77.9387) },
                            { coords = vector4(37.5701, -378.0388, 45.5009, 76.6336) },
                            { coords = vector4(53.0122, -383.5724, 45.5007, 47.3969) },
                            { coords = vector4(47.7690, -393.6120, 55.2849, 268.3160) },
                            { coords = vector4(52.9250, -383.6385, 55.2852, 112.0130) },
                            { coords = vector4(37.5649, -378.1448, 55.2843, 112.0669) },
                            { coords = vector4(33.8133, -388.6052, 55.2842, 99.7910) },
                            { coords = vector4(29.6219, -398.3288, 55.2842, 166.2000) },
                            { coords = vector4(25.5998, -434.1697, 55.2838, 130.2688) },
                            { coords = vector4(39.4224, -440.1649, 55.2279, 250.2909) },
                            { coords = vector4(27.0177, -452.5454, 55.4771, 140.9103) },
                            { coords = vector4(24.2333, -434.5094, 55.2279, 260.8975) },
                            { coords = vector4(25.7709, -437.9605, 55.2849, 76.3401) },
                        }
                    },
                },

                object_clearing = {
                    { model = -1951226014, coords = vector3(92.116, -408.970, 36.548) },
                }
            }
        },
    }
}
