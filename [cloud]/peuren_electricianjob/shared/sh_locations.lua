Config.MarkerColor = {
    r = 255,
    g = 255,
    b = 0,
    a = 250
}

Config.RepairProgress = 5000--Progress bar time when trying to repair the problem

Config.Job = {
    rewards = {--Payout after doing the jobs
        account = 'cash',
        groupMultiplier = true, --Multiply this reward by the group count
        amount = { min = 15 , max = 15 } --Per fixed electrical problem
    },

    timeBetweenNewCalls = { min = 15, sec = 0 },--Time in seconds between new calls popping up
    blackout = {
        enabled = true,--Enable or disable blackouts when there is too many power outages
        minReportedPowerOutages = 10,--Minimum amount of reported power outages to trigger a blackout
        sendNotification = true,--Enable/disable notification when blackout starts
    }
}

Config.Toolbox = {
    ['tools'] = {
        title = "Repair tools",
        icon = 'fas fa-toolbox',
        description = "All tools you need to fix electrical problems",
        carrying = {
            propPlacement = { 0.3900, -0.0600, -0.0000, -100.00, -180.00, -78.00 },
            dict = "move_weapon@jerrycan@generic",
            model = "ch_prop_toolbox_01a",
            propBone = 57005,
            anim = "idle",
        }
    },
    ['cables'] = {
        title = "Cable repair kit",
        icon = 'fas fa-ethernet',
        description = "Useful when you need to fix defected cables",
        carrying = {
            propPlacement = { 0.3900, -0.0600, -0.0000, -100.00, -180.00, -78.00 },
            dict = "move_weapon@jerrycan@generic",
            model = "ch_prop_toolbox_01a",
            propBone = 57005,
            anim = "idle",
        }
    },
    ['fuzepattern'] = {
        title = "Fuze kit",
        icon = 'fas fa-car-battery',
        description = "Useful when you need to replace broken fuzes",
        carrying = {
            propPlacement = { 0.3900, -0.0600, -0.0600, -100.00, -180.00, -78.00 },
            dict = "move_weapon@jerrycan@generic",
            model = "xm3_prop_xm3_tool_box_01a",
            propBone = 57005,
            anim = "idle",
        }
    },
    ['distributor'] = {
        title = "Voltage meter",
        icon = 'fas fa-mobile-retro',
        description = "Useful when you need to measure voltage to distribute it correctly",
        carrying = {
            propPlacement = { 0.3900, -0.0600, -0.0600, -100.00, -180.00, -78.00 },
            dict = "move_weapon@jerrycan@generic",
            model = "xm3_prop_xm3_tool_box_01a",
            propBone = 57005,
            anim = "idle",
        }
    }
}

-- MINIGAME TYPES:
--      distributor
--      fuzepattern
--      tools
--      cables

Config.Locations = {
    {--Vinewood electrical grid
        pos = vector3(-1797.0602, 201.8594, 71.2376),--Zone center
        breakChance = 30, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1978.79, 687.88),
            vector2(-2059.09, 506.06),
            vector2(-2031.82, 295.45),
            vector2(-1954.55, 113.64),
            vector2(-1837.88, 89.39),
            vector2(-1789.39, 183.33),
            vector2(-1710.61, 268.18),
            vector2(-1621.21, 298.48),
            vector2(-1551.52, 248.48),
            vector2(-1428.79, 281.82),
            vector2(-1377.27, 363.64),
            vector2(-1262.12, 400.00),
            vector2(-1025.76, 393.94),
            vector2(-803.03, 445.45),
            vector2(-650.00, 487.88),
            vector2(-534.85, 493.94),
            vector2(-116.67, 428.44),
            vector2(234.85, 440.57),
            vector2(265.15, 664.89),
            vector2(325.76, 943.78),
            vector2(13.64, 1049.88),
            vector2(-271.21, 1052.91),
            vector2(-416.67, 910.44),
            vector2(-589.39, 974.10),
            vector2(-762.12, 983.19),
            vector2(-971.21, 886.19),
            vector2(-1165.15, 868.00),
            vector2(-1353.03, 740.68),
            vector2(-1434.85, 868.00),
            vector2(-1498.48, 934.69),
            vector2(-1807.58, 858.90)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-1843.6396, 148.6671, 79.1806, 145.9618), task = 'tools' },
            { pos = vector4(-1779.2463, 215.0117, 69.0836, 45.3484), task = 'fuzepattern' },
            { pos = vector4(-1801.3986, 186.3936, 73.2735, 36.5533), task = 'tools' },
            { pos = vector4(-1697.8044, 270.8792, 62.4746, 50.0150), task = 'cables' },
            { pos = vector4(-1595.6990, 278.8218, 58.6585, 301.4261), task = 'fuzepattern' },
        }
    },
    {--Beach electrical grid
        pos = vector3(-2015.1783, -277.7507, 64.4724),--Zone center
        breakChance = 10, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1587.88, -180.83),
            vector2(-1687.88, -359.68),
            vector2(-1866.67, -226.30),
            vector2(-2030.30, -162.64),
            vector2(-2124.24, -253.58),
            vector2(-2157.58, -314.21),
            vector2(-2081.82, -477.90),
            vector2(-1584.85, -893.21),
            vector2(-1381.82, -702.23),
            vector2(-1227.27, -596.13)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-1958.8394, -246.1377, 34.9231, 55.5994), task = 'tools' },
            { pos = vector4(-2064.5986, -312.9096, 13.2839, 188.6271), task = 'cables' },
            { pos = vector4(-2071.6501, -345.0877, 13.2251, 356.0273), task = 'fuzepattern' },
            { pos = vector4(-1901.7721, -314.3788, 49.3712, 231.7207), task = 'tools' },
            { pos = vector4(-1913.5905, -208.6453, 35.8370, 332.8137), task = 'fuzepattern' },
            { pos = vector4(-2063.0571, -165.8359, 24.7784, 195.6240), task = 'tools' },
        }
    },
    {--Vespucci electrical grid
        pos = vector3(138.2, 313.63, 112.14),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1541.67, -903.55),
            vector2(-1387.12, -1112.72),
            vector2(-1341.67, -1324.92),
            vector2(-1214.39, -1540.15),
            vector2(-1078.03, -1728.09),
            vector2(-659.85, -1283.23),
            vector2(-796.21, -1080.13),
            vector2(-908.33, -901.28),
            vector2(-1068.94, -764.86),
            vector2(-1223.48, -595.11)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(129.59, 271.59, 110.12, 158.23), task = 'tools' },
            { pos = vector4(142.06, 280.08, 109.97, 257.53), task = 'cables' },
            { pos = vector4(155.83, 293.12, 110.84, 187.13), task = 'fuzepattern' },
            { pos = vector4(196.12, 301.87, 105.54, 264.98), task = 'tools' },
            { pos = vector4(197.75, 327.79, 105.43, 272.33), task = 'fuzepattern' },
            { pos = vector4(193.89, 314.63, 105.39, 95.32), task = 'tools' },
        }
    },
    {--Vespucci boulevard electrical grid
        pos = vector3(-1100.6707, -768.3656, 55.7897),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1049.73, -742.71),
            vector2(-916.40, -648.72),
            vector2(-837.61, -548.66),
            vector2(-686.10, -548.66),
            vector2(-543.67, -554.73),
            vector2(-431.55, -575.95),
            vector2(-410.34, -757.87),
            vector2(-410.34, -1242.98),
            vector2(-634.58, -1258.14)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-1110.0789, -759.2105, 19.3658, 121.5644), task = 'tools' },
            { pos = vector4(-1189.9016, -743.5294, 20.3721, 135.2474), task = 'cables' },
            { pos = vector4(-1168.3442, -757.3606, 18.9288, 168.9480), task = 'fuzepattern' },
            { pos = vector4(-1182.0128, -904.0457, 13.4728, 31.3058), task = 'tools' },
            { pos = vector4(-992.2822, -716.1880, 21.6629, 89.3447), task = 'fuzepattern' },
        }
    },
    {--Rockford Hills electrical grid
        pos = vector3(-1518.6991, -318.9734, 72.8078),--Zone center
        breakChance = 20, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1543.67, -187.86),
            vector2(-1389.13, -54.45),
            vector2(-1195.19, -112.06),
            vector2(-1040.64, -172.70),
            vector2(-813.37, -75.68),
            vector2(-616.40, -42.33),
            vector2(-495.19, -139.35),
            vector2(-431.55, -278.82),
            vector2(-601.25, -348.55),
            vector2(-646.70, -448.61),
            vector2(-822.46, -472.86),
            vector2(-961.85, -530.47),
            vector2(-1173.98, -627.49)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-1563.3337, -233.4868, 49.4525, 313.9774), task = 'tools' },
            { pos = vector4(-1567.5979, -231.4426, 49.4662, 53.7788), task = 'cables' },
            { pos = vector4(-1581.1331, -259.4549, 48.4283, 81.0783), task = 'fuzepattern' },
            { pos = vector4(-1533.2235, -340.1532, 45.8157, 319.9000), task = 'tools' },
            { pos = vector4(-1469.1588, -411.5994, 36.3818, 146.4823), task = 'fuzepattern' },
            { pos = vector4(-1438.4739, -408.4775, 35.9660, 213.1010), task = 'tools' },
        }
    },
    {--Downtown electrical grid
        pos = vector3(-504.7044, -924.6518, 46.5282),--Zone center
        breakChance = 40, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-419.70, -567.18),
            vector2(-237.88, -548.99),
            vector2(28.79, -512.60),
            vector2(174.24, -561.11),
            vector2(362.12, -633.88),
            vector2(513.64, -655.10),
            vector2(519.70, -864.31),
            vector2(522.73, -1052.29),
            vector2(510.61, -1182.66),
            vector2(174.24, -1167.50),
            vector2(-392.42, -1182.66)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-437.7855, -822.1231, 30.9369, 357.8810), task = 'tools' },
            { pos = vector4(-441.1683, -865.4019, 25.8990, 258.6461), task = 'cables' },
            { pos = vector4(-504.3328, -974.3838, 23.5586, 176.1441), task = 'fuzepattern' },
            { pos = vector4(-495.0215, -976.8066, 23.5492, 174.9178), task = 'tools' },
            { pos = vector4(-549.7106, -979.4648, 23.3600, 270.3595), task = 'fuzepattern' },
            { pos = vector4(-546.8414, -941.3714, 23.8363, 47.7384), task = 'tools' },
        }
    },
    {--Los santos south side electrical grid
        pos = vector3(138.7676, -1848.3262, 28.9712),--Zone center
        breakChance = 70, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(116.67, -2016.72),
            vector2(383.33, -2198.64),
            vector2(495.45, -2037.94),
            vector2(598.48, -1953.05),
            vector2(571.21, -1880.28),
            vector2(586.36, -1692.30),
            vector2(559.09, -1528.58),
            vector2(513.64, -1237.51),
            vector2(171.21, -1234.48),
            vector2(-395.45, -1249.64),
            vector2(-359.09, -1598.31)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(74.6128, -1896.6736, 21.7265, 245.2270), task = 'tools' },
            { pos = vector4(82.3987, -1829.2544, 25.7797, 319.0866), task = 'cables' },
            { pos = vector4(-5.6393, -1837.2887, 24.9832, 134.1465), task = 'fuzepattern' },
            { pos = vector4(123.0435, -1812.7113, 27.1697, 56.8783), task = 'tools' },
            { pos = vector4(118.7214, -1750.0261, 29.0660, 319.8855), task = 'fuzepattern' },
        }
    },
    {--Los santos popular street electrical grid
        pos = vector3(712.7422, -699.5328, 35.8925),--Zone center
        breakChance = 80, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(681.52, -657.88),
            vector2(887.58, -764.00),
            vector2(993.64, -970.18),
            vector2(1030.00, -1258.21),
            vector2(790.61, -1485.61),
            vector2(714.85, -1549.28),
            vector2(636.06, -1261.24)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(684.1727, -663.9182, 25.7241, 354.0578), task = 'tools' },
            { pos = vector4(651.0809, -716.0717, 24.3207, 99.7090), task = 'cables' },
            { pos = vector4(723.5488, -711.9270, 26.6080, 268.0721), task = 'fuzepattern' },
            { pos = vector4(759.8342, -672.3453, 28.8783, 87.6647), task = 'tools' },
            { pos = vector4(732.9022, -659.6788, 28.1139, 166.8931), task = 'fuzepattern' },
            { pos = vector4(730.3988, -716.1877, 26.7059, 2.5472), task = 'tools' },
        }
    },
    {--Los santos Mirror park electrical grid
        pos = vector3(1191.2836, -436.3413, 67.1043),--Zone center
        breakChance = 90, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(788.79, -84.84),
            vector2(1031.21, -206.12),
            vector2(1211.82, -281.32),
            vector2(1296.67, -438.37),
            vector2(1287.58, -520.23),
            vector2(1451.21, -574.81),
            vector2(1408.79, -632.42),
            vector2(1284.55, -623.32),
            vector2(1308.79, -693.06),
            vector2(1199.70, -799.17),
            vector2(1036.06, -796.14),
            vector2(899.70, -656.67),
            vector2(814.85, -550.55),
            vector2(878.49, -459.59),
            vector2(1005.76, -392.89),
            vector2(1057.27, -347.41),
            vector2(899.70, -329.22),
            vector2(730.00, -344.38),
            vector2(678.49, -308.00)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(1139.4573, -436.0566, 67.2942, 164.8891), task = 'tools' },
            { pos = vector4(1225.1071, -490.7629, 66.4006, 161.8418), task = 'cables' },
            { pos = vector4(1237.3848, -415.4695, 68.9117, 157.3069), task = 'fuzepattern' },
            { pos = vector4(1115.1539, -335.8469, 67.0974, 302.4860), task = 'tools' },
            { pos = vector4(1172.1315, -449.6404, 66.5820, 77.8911), task = 'fuzepattern' },
            { pos = vector4(1148.3368, -310.4438, 69.0235, 11.9121), task = 'tools' },
        }
    },
    {--Los santos industrial electrical grid
        pos = vector3(839.4098, -1644.6365, 30.1463),--Zone center
        breakChance = 40, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(725.15, -1635.87),
            vector2(988.79, -1363.00),
            vector2(1025.15, -1581.30),
            vector2(1037.27, -2057.31),
            vector2(1034.24, -2475.72),
            vector2(646.36, -2457.53)
        },
        tasks = {--Task locations in the zone
            {pos = vector4(808.0875, -1717.8208, 29.3041, 75.8047), task = 'tools' },
            { pos = vector4(882.1779, -1663.3369, 30.3135, 271.5863), task = 'cables' },
            { pos = vector4(870.5759, -1618.3918, 30.3350, 271.1152), task = 'fuzepattern' },
            { pos = vector4(964.0819, -1782.2308, 31.2355, 268.0123), task = 'tools' },
            { pos = vector4(978.9996, -1750.2069, 31.2479, 356.3176), task = 'fuzepattern' },
            { pos = vector4(803.1091, -1693.7004, 30.8644, 194.0452), task = 'tools' },
        }
    },
    {--Los santos West Eclipse boulevard electrical grid
        pos = vector3(-1000.9865, 375.5377, 72.2236),--Zone center
        breakChance = 20, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1171.21, 370.76),
            vector2(-889.39, -90.10),
            vector2(-616.67, 6.92),
            vector2(-298.48, -29.46),
            vector2(-77.27, -99.20),
            vector2(28.79, 249.48),
            vector2(53.03, 340.44),
            vector2(-110.61, 428.36),
            vector2(-416.67, 479.91),
            vector2(-701.52, 464.75)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-1150.0223, 322.3137, 68.4412, 122.1356), task = 'tools' },
            { pos = vector4(-1171.5602, 346.9868, 70.7254, 159.3517), task = 'cables' },
            { pos = vector4(-1197.5640, 386.1517, 74.2641, 265.7508), task = 'fuzepattern' },
            { pos = vector4(-1149.4502, 238.0776, 66.4831, 19.6086), task = 'tools' },
            { pos = vector4(-958.6455, 356.5462, 72.2001, 342.2871), task = 'fuzepattern' },
            { pos = vector4(-941.4181, 321.9222, 71.3519, 84.3288), task = 'tools' },
        }
    },
    {--Los santos lower vinewood electrical grid
        pos = vector3(177.6702, 301.6023, 105.3670),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(59.09, 313.18),
            vector2(274.24, 419.30),
            vector2(462.12, 316.22),
            vector2(719.70, 197.97),
            vector2(777.27, 110.04),
            vector2(640.91, -44.59),
            vector2(510.61, -111.29),
            vector2(504.55, -214.38),
            vector2(410.61, -405.39),
            vector2(119.70, -317.46),
            vector2(-101.52, -223.47)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(155.7300, 293.1005, 110.8360, 175.2489), task = 'tools' },
            { pos = vector4(172.0955, 293.7943, 110.8296, 204.2413), task = 'cables' },
            { pos = vector4(185.7070, 308.2200, 105.3913, 12.7846), task = 'fuzepattern' },
            { pos = vector4(196.1742, 301.9495, 105.5368, 274.5505), task = 'tools' },
            { pos = vector4(193.8816, 314.7199, 105.3928, 101.0641), task = 'fuzepattern' },
            { pos = vector4(197.7540, 327.9371, 105.4389, 264.8744), task = 'tools' },
        }
    },
    {--Los santos east side electrical grid
        pos = vector3(1198.8413, -1313.1353, 35.2360),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(1156.06, -1227.40),
            vector2(1104.55, -1312.27),
            vector2(1095.45, -1435.03),
            vector2(1087.88, -1533.55),
            vector2(1136.36, -1677.52),
            vector2(1269.70, -2041.26),
            vector2(1392.42, -1950.33),
            vector2(1416.67, -1794.22),
            vector2(1346.97, -1610.84),
            vector2(1480.30, -1491.11),
            vector2(1443.94, -1457.77),
            vector2(1366.67, -1501.72),
            vector2(1310.61, -1530.51),
            vector2(1253.03, -1397.14),
            vector2(1243.94, -1204.67)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(1198.6007, -1276.6173, 35.3694, 172.5070), task = 'tools' },
            { pos = vector4(1182.7483, -1300.3422, 34.9781, 253.5148), task = 'cables' },
            { pos = vector4(1170.1333, -1314.1150, 34.9545, 108.8832), task = 'fuzepattern' },
            { pos = vector4(1186.0659, -1388.7755, 35.1460, 92.8629), task = 'tools' },
            { pos = vector4(1173.6062, -1410.0457, 34.9538, 86.2409), task = 'fuzepattern' },
            { pos = vector4(1180.0312, -1408.1595, 34.9981, 352.9036), task = 'tools' },
        }
    },
    {--Sandy shores electrical grid
        pos = vector3(1778.5583, 3777.3662, 33.7797),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(1687.37, 3880.27),
            vector2(1828.28, 3942.40),
            vector2(1938.13, 3928.76),
            vector2(1985.86, 3847.68),
            vector2(2068.43, 3698.40),
            vector2(1690.40, 3492.28),
            vector2(1599.49, 3471.06),
            vector2(1266.16, 3528.65),
            vector2(1235.86, 3626.41)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(1700.4175, 3759.0798, 34.4244, 136.2780), task = 'tools' },
            { pos = vector4(1833.9581, 3790.7358, 33.2850, 252.1310), task = 'cables' },
            { pos = vector4(1865.6182, 3716.6543, 33.0686, 36.4598), task = 'fuzepattern' },
            { pos = vector4(1870.8604, 3714.5730, 33.0597, 118.2544), task = 'tools' },
            { pos = vector4(1741.1051, 3883.5857, 34.7619, 45.7207), task = 'fuzepattern' },
            { pos = vector4(1736.7615, 3696.4248, 34.4374, 17.2925), task = 'tools' },
        }
    },
    {--Los santos oil rig electrical grid
        pos = vector3(1392.1681, -2200.6882, 61.3314),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(1439.90, -1629.19),
            vector2(1753.54, -1409.44),
            vector2(1783.84, -1560.99),
            vector2(1753.54, -1711.03),
            vector2(1723.23, -1956.56),
            vector2(1674.75, -2094.47),
            vector2(1635.35, -2233.90),
            vector2(1662.63, -2336.96),
            vector2(1611.11, -2409.71),
            vector2(1374.75, -2459.72),
            vector2(1373.23, -2323.32),
            vector2(1338.38, -2177.83),
            vector2(1324.75, -2052.04),
            vector2(1429.29, -1995.96)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(1409.4486, -2302.2261, 66.1322, 320.0886), task = 'tools' },
            { pos = vector4(1364.7396, -2193.2361, 60.1711, 195.2911), task = 'cables' },
            { pos = vector4(1387.8973, -2076.9954, 51.9997, 216.3336), task = 'fuzepattern' },
            { pos = vector4(1217.6244, -2362.8564, 50.4132, 144.8127), task = 'tools' },
            { pos = vector4(1415.1223, -2220.6606, 61.8883, 8.1679), task = 'fuzepattern' },
        }
    },
    {--Grapeseed electrical grid
        pos = vector3(1669.4822, 4856.0229, 42.0624),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(2504.55, 4126.47),
            vector2(2636.36, 4318.95),
            vector2(2710.61, 4378.06),
            vector2(2769.70, 4391.70),
            vector2(2595.45, 5100.98),
            vector2(2543.94, 5078.25),
            vector2(2468.18, 5094.92),
            vector2(2398.48, 5143.42),
            vector2(2377.27, 5205.56),
            vector2(2328.79, 5204.04),
            vector2(2277.27, 5169.18),
            vector2(2195.45, 5202.53),
            vector2(2103.03, 5214.65),
            vector2(1968.18, 5125.23),
            vector2(1921.21, 5137.36),
            vector2(1866.67, 5093.40),
            vector2(1768.18, 5011.56),
            vector2(1690.91, 4949.43),
            vector2(1636.36, 4887.29),
            vector2(1630.30, 4816.06),
            vector2(1640.91, 4717.54),
            vector2(1650.00, 4626.61),
            vector2(1722.73, 4590.24),
            vector2(1831.82, 4531.13),
            vector2(1943.94, 4567.50),
            vector2(2062.12, 4662.98),
            vector2(2151.52, 4747.86),
            vector2(2321.21, 4684.20),
            vector2(2404.55, 4611.46),
            vector2(2466.67, 4502.33),
            vector2(2460.61, 4381.09),
            vector2(2440.91, 4293.19),
            vector2(2434.85, 4217.41)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(1646.5063, 4842.3623, 42.0233, 278.5686), task = 'tools' },
            { pos = vector4(1641.8834, 4851.1582, 42.0201, 243.4794), task = 'cables' },
            { pos = vector4(1645.0955, 4867.6274, 42.0292, 5.0539), task = 'fuzepattern' },
            { pos = vector4(1699.4623, 4917.2905, 42.0781, 318.8695), task = 'tools' },
            { pos = vector4(1727.1069, 4716.7432, 42.0750, 107.6829), task = 'fuzepattern' },
            { pos = vector4(1702.6095, 4818.3501, 41.9593, 94.5910), task = 'tools' },
        }
    },
    {--Paleto bay electrical grid
        pos = vector3(-163.0644, 6216.4258, 31.1847),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(258.59, 6553.03),
            vector2(164.65, 6651.54),
            vector2(-14.14, 6674.27),
            vector2(-126.26, 6603.04),
            vector2(-229.29, 6489.38),
            vector2(-344.44, 6396.93),
            vector2(-492.93, 6319.63),
            vector2(-547.47, 6165.05),
            vector2(-588.38, 6083.20),
            vector2(-545.96, 6033.19),
            vector2(-371.72, 5871.03),
            vector2(-18.69, 6195.36),
            vector2(240.40, 6368.13)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-112.2758, 6219.3247, 31.3218, 298.4736), task = 'tools' },
            { pos = vector4(24.4056, 6292.4775, 31.4079, 19.4119), task = 'cables' },
            { pos = vector4(-64.5817, 6369.3027, 31.4903, 313.9285), task = 'fuzepattern' },
            { pos = vector4(-159.2265, 6299.0591, 31.3738, 215.5988), task = 'tools' },
            { pos = vector4(-281.7350, 6158.7480, 31.5007, 231.5468), task = 'fuzepattern' },
            { pos = vector4(-401.5877, 6098.4541, 31.4562, 312.6869), task = 'tools' },
        }
    },
    {--Los santos air port electrical grid
        pos = vector3(-833.4810, -2320.6475, 60.0316),--Zone center
        breakChance = 60, --The chance of the electrical systems breaking in zone, 0-100
        grid = {
            vector2(-1044.44, -1909.57),
            vector2(-1208.08, -2049.01),
            vector2(-1470.20, -2377.88),
            vector2(-1859.60, -2752.23),
            vector2(-1986.87, -3032.61),
            vector2(-1923.23, -3099.29),
            vector2(-1961.11, -3167.49),
            vector2(-1817.17, -3262.97),
            vector2(-1762.63, -3179.62),
            vector2(-980.30, -3626.56),
            vector2(-733.00, -3227.56),
            vector2(-920.88, -3106.42),
            vector2(-799.67, -2912.58),
            vector2(-733.00, -2797.49),
            vector2(-817.85, -2664.23),
            vector2(-514.82, -2282.62)
        },
        tasks = {--Task locations in the zone
            { pos = vector4(-889.6096, -2387.7180, 14.0242, 157.7102), task = 'tools' },
            { pos = vector4(-775.4319, -2613.6235, 13.9396, 62.9313), task = 'cables' },
            { pos = vector4(-882.8864, -2376.2170, 14.0244, 234.2469), task = 'fuzepattern' },
            { pos = vector4(-700.4990, -2436.2153, 13.9444, 42.1383), task = 'tools' },
            { pos = vector4(-688.5331, -2420.5918, 13.9445, 240.7256), task = 'fuzepattern' },
            { pos = vector4(-691.4883, -2411.4023, 13.9445, 135.0546), task = 'tools' },
        }
    }
}