local Config = {}

Config.currentZone = 0

Config.totalZone = 5

Config.item = {
    {name = 'money',              special = false, amount = 0, rateMin =    0, rateMax =   5},
    {name = 'iron',               special = false, amount = 0, rateMin =    4, rateMax =  20},
    {name = 'scrapmetal',         special = false, amount = 0, rateMin =   21, rateMax =  45},
    {name = 'steel',              special = false, amount = 0, rateMin =   46, rateMax =  60},
    {name = 'aluminum',           special = false, amount = 0, rateMin =   61, rateMax =  70},
    {name = 'copper',             special = false, amount = 0, rateMin =   71, rateMax =  80},
    {name = 'plastic',            special = false, amount = 0, rateMin =   81, rateMax = 100},
    {name = 'rubber',             special = false, amount = 0, rateMin =  101, rateMax = 110},
    {name = 'brass',              special = false, amount = 0, rateMin =  111, rateMax = 150},
    {name = 'none',               special = false, amount = 0, rateMin =  151, rateMax = 190},
    {name = 'lockpick',           special = false, amount = 0, rateMin =  191, rateMax = 195, metadata = {durability = 20}},
    
    {name = 'phone',              special = true,  amount = 0, rateMin =   1, rateMax =   2, metadata = 'Illegal'},
    {name = 'WEAPON_KNUCKLE',     special = true,  amount = 0, rateMin =   3, rateMax =   7, metadata = {durability = 20}},
    {name = 'WEAPON_HAMMER',      special = true,  amount = 0, rateMin =   7, rateMax =   15, metadata = {durability = 20}},
    {name = 'WEAPON_MACHETE',     special = true,  amount = 0, rateMin =   16, rateMax =  18, metadata = {durability = 20}},
    {name = 'WEAPON_BOTTLE',      special = true,  amount = 0, rateMin =  19, rateMax =  23, metadata = {durability = 20}},
    {name = 'WEAPON_SWITCHBLADE', special = true,  amount = 0, rateMin =  24, rateMax =  27, metadata = {durability = 20}},
    {name = 'WEAPON_BATTLEAXE',   special = true,  amount = 0, rateMin =  28, rateMax =  30, metadata = {durability = 20}},
    {name = 'WEAPON_BAT',         special = true,  amount = 0, rateMin =  31, rateMax =  40, metadata = {durability = 20}},
    {name = 'grip',               special = true,  amount = 0, rateMin =  41, rateMax =  45},
    {name = 'suppresor',          special = true,  amount = 0, rateMin =  46, rateMax =  48},
    {name = 'flashlight',         special = true,  amount = 0, rateMin =  49, rateMax =  50},
}

Config.Timing = 1800

Config.zone = {
    [1] = {
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1163.975342, -3047.585449, 5.902140), heading = 268.944 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1163.878784, -3044.994385, 5.901047), heading = 273.564 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1163.969849, -3042.423096, 5.902138), heading = 267.791 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1163.939819, -3039.823486, 5.902140), heading = 281.807 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1163.878662, -3037.160645, 5.902141), heading = 274.462 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1164.087402, -3031.620117, 5.901038), heading = 273.474 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1164.024414, -3029.002197, 5.901040), heading = 277.123 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1164.086792, -3026.375244, 5.901041), heading = 271.649 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1164.091553, -3023.830078, 5.901041), heading = 275.721 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1164.006958, -3021.073486, 5.902138), heading = 271.241 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1150.000000, -3020.994873, 5.901043), heading = 270.669 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1150.090332, -3023.793945, 5.901043), heading = 276.891 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1150.077637, -3026.246338, 5.901043), heading = 270.840 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1150.087036, -3028.899414, 5.901043), heading = 267.088 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1150.082397, -3031.587402, 5.901042), heading = 268.950 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.868164, -3037.096680, 5.902138), heading = 280.196 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.884521, -3039.670166, 5.901044), heading = 267.290 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.844482, -3042.278564, 5.901043), heading = 272.586 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.884766, -3044.838135, 5.901043), heading = 264.490 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.884277, -3047.598145, 5.901043), heading = 277.550 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.819458, -3047.517090, 5.901045), heading = 91.560 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.840210, -3044.868652, 5.901040), heading = 93.972 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.808350, -3042.250488, 5.901040), heading = 98.031 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1135.957397, -3031.588623, 5.901041), heading = 263.060 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1136.086792, -3028.930664, 5.901041), heading = 267.260 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1136.029541, -3026.475342, 5.901036), heading = 276.716 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1135.994507, -3023.745605, 5.901044), heading = 267.422 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1136.029419, -3021.035400, 5.901043), heading = 268.992 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.076782, -3021.144287, 5.901040), heading = 273.132 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.046265, -3023.780518, 5.901040), heading = 276.783 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.080322, -3026.284912, 5.901040), heading = 270.105 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.985107, -3029.041992, 5.901040), heading = 276.837 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.994995, -3031.700439, 5.901040), heading = 270.317 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.076782, -3037.003418, 5.901041), heading = 264.460 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.001099, -3039.637939, 5.901041), heading = 271.064 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.501099, -3042.167480, 5.901041), heading = 94.795 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.591309, -3044.953369, 5.901041), heading = 97.232 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.509644, -3047.531250, 5.901041), heading = 95.567 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1106.727173, -3047.669922, 5.901042), heading = 93.146 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1106.744995, -3045.067627, 5.901042), heading = 89.327 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1106.787476, -3042.483398, 5.901042), heading = 88.882 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1106.822632, -3039.810303, 5.901042), heading = 88.531 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1106.812866, -3037.206787, 5.901042), heading = 87.880 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.997437, -3028.794189, 5.901042), heading = 265.047 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.911987, -3026.308105, 5.901043), heading = 273.517 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.938477, -3023.566895, 5.901042), heading = 277.558 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.980835, -3021.078125, 5.901042), heading = 272.874 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.077759, -3021.113037, 5.901040), heading = 276.282 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.121948, -3023.781982, 5.901040), heading = 279.679 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.053345, -3026.390869, 5.901040), heading = 273.903 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.104248, -3028.980469, 5.901043), heading = 272.699 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.114868, -3031.631592, 5.901043), heading = 268.846 },
    
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1176.911011, -2994.865479, 5.902144), heading = 94.033 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1176.911621, -2992.197021, 5.902144), heading = 91.366 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1176.913208, -2989.589355, 5.902141), heading = 92.900 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1176.937866, -2986.962891, 5.902141), heading = 96.406 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1176.916504, -2984.226074, 5.902141), heading = 96.205 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1162.826904, -2978.645020, 5.902110), heading = 90.458 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1162.773193, -2975.933838, 5.902109), heading = 99.290 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1162.756470, -2973.422607, 5.902109), heading = 94.783 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1162.754883, -2970.734375, 5.902107), heading = 96.481 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1162.857910, -2968.121826, 5.902109), heading = 91.763 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.700439, -2968.035156, 5.901182), heading = 95.482 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.670288, -2970.698975, 5.901183), heading = 91.889 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.671631, -2973.250732, 5.901183), heading = 100.582 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.751221, -2976.073975, 5.901183), heading = 90.658 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.672119, -2978.555908, 5.901183), heading = 101.016 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.954712, -2984.519287, 5.901043), heading = 273.606 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.862183, -2987.115479, 5.901043), heading = 268.807 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1149.942993, -2989.858398, 5.901043), heading = 276.010 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.884033, -2992.254883, 5.901043), heading = 95.654 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1148.915527, -2994.892578, 5.901043), heading = 92.989 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.890747, -2994.774658, 5.901044), heading = 92.813 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.827026, -2992.240234, 5.901043), heading = 91.034 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.855469, -2989.647217, 5.901043), heading = 91.978 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.814453, -2986.850098, 5.901043), heading = 96.705 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1134.817261, -2984.289062, 5.901042), heading = 89.549 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.955566, -2968.344971, 5.901186), heading = 273.541 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.954956, -2970.954346, 5.901186), heading = 273.592 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.935425, -2973.469238, 5.901186), heading = 262.053 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1122.002808, -2976.089844, 5.901186), heading = 262.703 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1121.910522, -2978.671387, 5.901186), heading = 263.643 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.732178, -2984.776367, 5.901047), heading = 84.803 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.786133, -2987.209473, 5.901043), heading = 91.592 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.781982, -2989.947998, 5.901042), heading = 99.975 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.802368, -2992.680420, 5.901042), heading = 87.111 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1120.802856, -2995.131592, 5.901042), heading = 102.251 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.148071, -2984.246826, 5.901045), heading = 90.119 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1108.012085, -2978.925781, 5.901183), heading = 271.360 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1107.931030, -2976.116211, 5.901183), heading = 278.549 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1108.015381, -2973.480957, 5.901183), heading = 265.702 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1108.005615, -2971.060303, 5.901188), heading = 278.363 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1108.020508, -2968.293701, 5.901186), heading = 272.180 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.138550, -2987.063477, 5.901044), heading = 275.879 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.231934, -2989.693848, 5.901043), heading = 269.147 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.239014, -2992.245117, 5.901043), heading = 278.721 },
        { stash = nil, zone = 1, status = false, timing = Config.Timing, coords = vec3(1094.242188, -2995.035156, 5.901043), heading = 274.331 },
    },
    [2] = {
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.906128, -3101.437988, 5.901040), heading = 272.053 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.905640, -3098.668945, 5.901041), heading = 264.832 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.908081, -3096.107178, 5.901041), heading = 282.434 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.891724, -3093.502441, 5.901044), heading = 268.029 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.894653, -3090.890625, 5.901044), heading = 268.672 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1049.058716, -3085.401123, 5.901041), heading = 276.278 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.990479, -3082.857666, 5.901046), heading = 270.106 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.961304, -3080.156006, 5.901045), heading = 268.199 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1049.044800, -3077.610840, 5.901036), heading = 269.938 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1048.981689, -3074.939697, 5.901041), heading = 273.498 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.962769, -3074.888916, 5.901043), heading = 279.813 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.896362, -3077.577148, 5.901042), heading = 270.727 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.897827, -3080.193848, 5.901042), heading = 276.218 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.949463, -3082.758545, 5.901043), heading = 267.354 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.931885, -3085.463623, 5.901042), heading = 270.276 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.307251, -3090.803223, 5.901039), heading = 93.462 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.213501, -3093.383057, 5.901036), heading = 91.070 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.297729, -3096.179688, 5.901041), heading = 87.668 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.311646, -3098.683105, 5.901041), heading = 91.536 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1034.216675, -3101.262207, 5.901042), heading = 96.522 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1019.865295, -3101.266113, 5.901037), heading = 93.359 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1019.865784, -3098.728271, 5.901038), heading = 93.991 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1019.868286, -3096.114258, 5.901045), heading = 92.340 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1021.403625, -3085.407959, 5.901043), heading = 268.654 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1021.323975, -3082.696533, 5.901042), heading = 262.612 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1021.418335, -3080.232178, 5.901042), heading = 275.726 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1021.338318, -3077.540039, 5.901042), heading = 272.541 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1021.411804, -3074.848389, 5.901042), heading = 270.336 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1007.018982, -3074.821777, 5.901043), heading = 273.283 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1006.965454, -3077.471680, 5.901043), heading = 270.644 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1007.053955, -3080.053223, 5.901043), heading = 267.333 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1006.963867, -3082.717529, 5.901043), heading = 270.248 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1007.013733, -3085.422607, 5.901043), heading = 265.086 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1006.964539, -3090.839355, 5.901047), heading = 266.285 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1006.964661, -3093.514648, 5.901041), heading = 269.839 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1005.712280, -3095.954834, 5.901040), heading = 83.674 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1005.819824, -3098.699219, 5.901041), heading = 87.512 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(1005.715271, -3101.290039, 5.901040), heading = 98.906 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(992.978760, -3085.465332, 5.901042), heading = 270.509 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(992.932373, -3082.852783, 5.901042), heading = 274.364 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(992.984985, -3080.125977, 5.901042), heading = 273.856 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(992.966675, -3077.476074, 5.901042), heading = 271.310 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vec3(992.912354, -3074.562500, 5.901042), heading = 279.782 },
       
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(993.199097, -3047.706543, 5.900769), heading = 281.436 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(993.212158, -3045.191162, 5.900769), heading = 272.424 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(993.175293, -3042.474854, 5.900769), heading = 271.098 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(993.170898, -3039.877441, 5.900766), heading = 278.482 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(992.886047, -3031.562012, 5.900768), heading = 267.698 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(992.987976, -3028.913330, 5.900767), heading = 273.614 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(992.885864, -3026.354980, 5.900767), heading = 270.758 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(992.882996, -3023.681885, 5.900766), heading = 268.951 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(992.897095, -3021.029785, 5.900765), heading = 271.868 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1006.854675, -3021.073242, 5.901040), heading = 275.713 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1006.847168, -3023.690186, 5.901041), heading = 276.206 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1006.800232, -3026.170898, 5.901041), heading = 267.478 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1006.855774, -3028.833496, 5.901042), heading = 264.753 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1006.853027, -3031.607422, 5.901039), heading = 267.783 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1007.032776, -3037.089844, 5.901041), heading = 266.397 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1007.063904, -3039.660889, 5.901040), heading = 266.730 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1019.766418, -3047.478027, 5.901043), heading = 100.890 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1019.779114, -3044.891357, 5.901043), heading = 88.208 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1019.857727, -3042.257568, 5.901043), heading = 90.249 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1020.821045, -3031.674072, 5.901040), heading = 277.583 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1020.863403, -3028.938477, 5.901041), heading = 269.731 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1020.862549, -3026.348633, 5.901039), heading = 266.761 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1020.857422, -3023.595215, 5.901041), heading = 262.322 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1020.803101, -3020.992920, 5.901038), heading = 262.726 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.852783, -3021.053467, 5.901040), heading = 271.554 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.863647, -3023.687256, 5.901041), heading = 270.847 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.867310, -3026.305908, 5.901041), heading = 272.809 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.857056, -3029.054688, 5.901038), heading = 275.770 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.854126, -3037.061035, 5.901042), heading = 264.250 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.857788, -3039.743408, 5.901040), heading = 272.415 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.771851, -3042.333008, 5.901042), heading = 264.415 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.859131, -3044.827148, 5.901043), heading = 262.320 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1034.846924, -3047.506836, 5.901043), heading = 267.336 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1048.960815, -3031.615479, 5.901040), heading = 274.285 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1048.996460, -3028.850830, 5.901037), heading = 261.554 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1048.962524, -3026.284912, 5.901040), heading = 263.618 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1048.960938, -3023.767578, 5.901037), heading = 271.527 },
        { stash = nil, zone = 2, status = false, timing = Config.Timing, coords = vector3(1048.961060, -3021.004150, 5.901037), heading = 263.361 },
    },
    [3] = {
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.638672, -2995.046631, 5.901043), heading = 264.101 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.711182, -2992.387939, 5.901041), heading = 263.917 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.653442, -2989.727295, 5.901044), heading = 276.228 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.654297, -2987.273682, 5.901045), heading = 272.619 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.697876, -2984.501221, 5.901042), heading = 263.824 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.976074, -2979.239746, 5.901042), heading = 269.814 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.971680, -2976.510010, 5.901041), heading = 268.374 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.959717, -2973.910889, 5.901043), heading = 268.301 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.959229, -2971.266846, 5.901039), heading = 267.485 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1048.972168, -2968.656982, 5.900827), heading = 273.715 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1035.052979, -2976.160400, 5.900825), heading = 261.903 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1034.988647, -2973.518555, 5.900829), heading = 266.482 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1035.057373, -2970.873779, 5.900827), heading = 265.809 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1035.011475, -2968.334717, 5.900828), heading = 263.056 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.000916, -2995.112549, 5.901043), heading = 264.784 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.027710, -2992.444824, 5.901041), heading = 273.305 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.003235, -2989.835693, 5.901040), heading = 267.455 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.094116, -2987.153809, 5.901043), heading = 260.136 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.027771, -2984.576904, 5.901040), heading = 267.266 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.028442, -2979.226562, 5.901039), heading = 269.010 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1021.055176, -2976.572266, 5.901042), heading = 269.024 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1020.962097, -2973.977539, 5.901039), heading = 269.676 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1020.914612, -2971.252686, 5.900825), heading = 265.733 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1020.965210, -2968.592529, 5.900824), heading = 266.415 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.956909, -2987.283936, 5.900827), heading = 266.950 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.964355, -2984.717529, 5.900828), heading = 287.060 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.965088, -2979.276611, 5.900825), heading = 265.525 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.912292, -2976.629883, 5.900827), heading = 268.997 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.935791, -2973.940674, 5.900826), heading = 268.709 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.962280, -2971.407715, 5.900826), heading = 262.164 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(1006.962280, -2968.735352, 5.900826), heading = 260.604 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.062256, -2968.332520, 5.900828), heading = 259.860 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.059937, -2971.083008, 5.900828), heading = 264.591 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.052612, -2973.634766, 5.900828), heading = 269.571 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.056274, -2976.378418, 5.900823), heading = 262.407 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.087341, -2979.018799, 5.900765), heading = 267.699 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.069641, -2985.521240, 5.900764), heading = 268.630 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.010803, -2988.183350, 5.900764), heading = 264.195 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.004456, -2990.737305, 5.900764), heading = 264.628 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(993.009949, -2993.394043, 5.900764), heading = 265.759 },
        
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.235413, -2995.120117, 5.901163), heading = 85.473 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.231018, -2992.534912, 5.901162), heading = 89.960 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.231384, -2989.976318, 5.901163), heading = 98.036 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.206482, -2987.276855, 5.901161), heading = 90.240 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.222168, -2984.742920, 5.901164), heading = 77.466 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.385315, -2978.796387, 5.901158), heading = 86.534 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.379578, -2976.088135, 5.901162), heading = 85.637 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.382568, -2973.498779, 5.901162), heading = 106.301 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.381653, -2970.919922, 5.901161), heading = 90.125 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(965.381409, -2968.237549, 5.901161), heading = 83.473 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(951.385254, -2976.166504, 5.901157), heading = 88.581 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(951.338318, -2973.513184, 5.901162), heading = 84.572 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(951.384827, -2970.969727, 5.901161), heading = 86.687 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(951.372070, -2968.313232, 5.901161), heading = 85.875 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(938.368286, -2995.079346, 5.900763), heading = 261.070 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(938.356873, -2992.478516, 5.900763), heading = 267.800 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(938.297119, -2989.877441, 5.900764), heading = 268.352 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(938.274719, -2987.239990, 5.900764), heading = 264.706 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(938.275024, -2984.625488, 5.900764), heading = 265.778 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.477234, -2995.085205, 5.900764), heading = 259.894 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.499695, -2992.429688, 5.900764), heading = 266.909 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.487366, -2979.240234, 5.900765), heading = 267.920 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.503418, -2976.577148, 5.900762), heading = 267.016 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.488953, -2973.857422, 5.900763), heading = 268.864 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.542053, -2971.265381, 5.900763), heading = 261.656 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(924.577576, -2968.603516, 5.901158), heading = 268.920 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(909.300415, -2995.209229, 5.900778), heading = 89.149 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(909.299622, -2992.535400, 5.900779), heading = 89.733 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(909.297791, -2989.896240, 5.900779), heading = 86.209 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(909.297791, -2987.259521, 5.900780), heading = 89.887 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(909.302734, -2984.602783, 5.900780), heading = 91.179 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(910.477051, -2979.240234, 5.900766), heading = 264.963 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(910.476990, -2976.458008, 5.900762), heading = 265.473 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(910.525696, -2973.956055, 5.900763), heading = 266.488 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(910.485413, -2971.191895, 5.900760), heading = 283.514 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(910.476685, -2968.624023, 5.900762), heading = 269.225 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(896.407898, -2979.122803, 5.900765), heading = 265.103 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(896.401428, -2976.561768, 5.900762), heading = 293.275 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(896.401245, -2973.816162, 5.900765), heading = 259.445 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(896.480164, -2971.308838, 5.900764), heading = 275.425 },
        { stash = nil, zone = 3, status = false, timing = Config.Timing, coords = vector3(896.401367, -2968.561523, 5.900766), heading = 265.724 },
            
    },
    [4] = {
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.549805, -3085.387939, 5.900764), heading = 268.636 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.566895, -3082.802490, 5.900764), heading = 269.029 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.486145, -3080.146240, 5.900764), heading = 273.410 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.474365, -3077.452637, 5.900760), heading = 267.227 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.465820, -3074.884521, 5.900763), heading = 262.129 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.258667, -3101.311523, 5.900683), heading = 263.761 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.285889, -3098.739990, 5.900761), heading = 264.625 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.288391, -3096.083984, 5.900763), heading = 268.148 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.274963, -3093.562500, 5.900764), heading = 262.745 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.333191, -3090.801270, 5.900764), heading = 263.981 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.509033, -3082.953613, 5.900764), heading = 268.048 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.512146, -3080.341064, 5.900764), heading = 261.114 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.573914, -3077.714355, 5.900764), heading = 262.785 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.477417, -3075.137695, 5.900767), heading = 257.891 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.683777, -3101.460449, 5.900691), heading = 264.482 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.684143, -3098.834229, 5.900762), heading = 296.653 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.692444, -3096.195557, 5.900762), heading = 265.016 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.700806, -3093.423584, 5.900763), heading = 267.024 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.762939, -3090.766602, 5.900763), heading = 256.989 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.525024, -3085.447266, 5.900764), heading = 262.815 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.501465, -3082.753418, 5.900764), heading = 265.315 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.572815, -3080.145752, 5.900766), heading = 263.161 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.518433, -3077.549805, 5.900764), heading = 264.826 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.476746, -3074.917236, 5.900763), heading = 260.964 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(909.476746, -3101.318848, 5.900685), heading = 91.370 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(909.466187, -3098.750732, 5.900762), heading = 87.876 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(909.485168, -3096.248291, 5.900763), heading = 87.756 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479431, -3093.581787, 5.900763), heading = 268.745 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.477417, -3090.769531, 5.900763), heading = 294.421 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479553, -3085.611816, 5.900763), heading = 273.794 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479553, -3082.765137, 5.900764), heading = 259.747 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.501892, -3080.201904, 5.900765), heading = 264.047 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.489136, -3077.548584, 5.900764), heading = 275.050 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479675, -3074.869141, 5.900764), heading = 256.507 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.403870, -3082.710449, 5.900768), heading = 272.951 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.430969, -3080.231934, 5.900764), heading = 289.208 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.403748, -3077.603760, 5.900764), heading = 265.149 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.413879, -3074.584717, 5.900764), heading = 271.94 },

        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(965.127502, -3047.442871, 5.902038), heading = 85.016 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(965.054749, -3044.783936, 5.902037), heading = 83.499 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(965.049866, -3042.098877, 5.902039), heading = 87.712 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(965.147400, -3039.516602, 5.902041), heading = 96.742 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(965.092712, -3036.808350, 5.902040), heading = 89.857 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.511047, -3031.629150, 5.902039), heading = 266.702 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.504761, -3028.917725, 5.902036), heading = 259.729 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.467163, -3026.382568, 5.902037), heading = 265.997 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.561096, -3023.697754, 5.902037), heading = 268.690 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(952.486938, -3021.070557, 5.902037), heading = 283.389 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.300964, -3047.576660, 5.902036), heading = 265.564 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.274597, -3045.023193, 5.902041), heading = 264.138 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.276428, -3042.295898, 5.902039), heading = 265.015 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.297729, -3039.652100, 5.902042), heading = 266.391 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.324524, -3037.084717, 5.902041), heading = 269.620 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.466003, -3031.558838, 5.902040), heading = 265.453 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.476685, -3028.927979, 5.902040), heading = 258.273 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.473938, -3026.271240, 5.902041), heading = 262.613 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.479004, -3023.808838, 5.902041), heading = 283.843 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(938.649597, -3021.045654, 5.902041), heading = 261.595 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.384277, -3047.735352, 5.902039), heading = 276.079 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.513000, -3044.995361, 5.902042), heading = 276.618 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.476013, -3040.310059, 5.902040), heading = 266.815 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.475220, -3037.824951, 5.902040), heading = 270.490 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.562317, -3031.730469, 5.902039), heading = 268.515 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.446899, -3028.977783, 5.902040), heading = 263.862 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.476746, -3026.380127, 5.902039), heading = 262.095 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.476868, -3023.706543, 5.902039), heading = 261.029 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(924.476624, -3021.021973, 5.902039), heading = 263.137 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(909.235474, -3044.623291, 5.902039), heading = 87.642 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.505127, -3039.665039, 5.902040), heading = 266.535 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.575867, -3037.032959, 5.902042), heading = 263.572 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.543945, -3031.698242, 5.902040), heading = 269.437 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479553, -3029.041016, 5.902040), heading = 267.929 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.542297, -3026.265381, 5.902040), heading = 265.670 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.479797, -3023.649170, 5.902040), heading = 257.926 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(910.549805, -3020.952393, 5.902040), heading = 262.436 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.302612, -3047.468262, 5.902039), heading = 264.083 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.403748, -3031.744385, 5.902037), heading = 263.594 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.396484, -3029.044678, 5.902037), heading = 264.631 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.436096, -3026.370117, 5.902037), heading = 268.100 },
        { stash = nil, zone = 4, status = false, timing = Config.Timing, coords = vector3(896.403809, -3023.735596, 5.902037), heading = 263.793 },
    },
    [5] = {
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.079041, -3101.270752, 5.900807), heading = 277.618 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(858.986694, -3098.641602, 5.900831), heading = 264.894 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.050049, -3095.937256, 5.900857), heading = 268.074 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.058472, -3093.390137, 5.900882), heading = 268.233 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.005310, -3090.652344, 5.900907), heading = 262.308 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.185547, -3085.289062, 5.900955), heading = 265.043 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.187439, -3082.694092, 5.900976), heading = 270.100 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.183716, -3079.944092, 5.901001), heading = 262.862 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(859.215820, -3077.360840, 5.901019), heading = 267.232 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(858.985535, -3074.661865, 5.901021), heading = 267.569 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(845.188965, -3101.602295, 5.900807), heading = 259.396 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(844.089905, -3098.458740, 5.900831), heading = 86.585 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(844.080872, -3095.954590, 5.900831), heading = 82.049 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(845.185425, -3093.184570, 5.900832), heading = 265.252 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(845.184814, -3090.563721, 5.900829), heading = 254.582 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(830.070496, -3101.535156, 5.900829), heading = 89.291 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(830.066223, -3098.914307, 5.900829), heading = 87.436 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.183289, -3093.223145, 5.900829), heading = 266.901 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.184631, -3090.808105, 5.900829), heading = 265.536 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.184692, -3085.419922, 5.900832), heading = 255.580 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.185486, -3082.583984, 5.900827), heading = 269.202 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.184021, -3079.919189, 5.900830), heading = 259.803 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.244080, -3077.345947, 5.900831), heading = 267.940 },
        { stash = nil, zone = 5, status = false, timing = Config.Timing, coords = vector3(831.260437, -3074.627441, 5.900832), heading = 261.992 },
    },
}

lib.callback.register('ContainerRobbery:server:GetData', function(radius)
    return Config
end)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        Config.currentZone = math.random(1, Config.totalZone)
        for i = 1, Config.totalZone do
            for _, v in pairs(Config.zone[i]) do
                if not v.stash then
                    local stash = {
                        id = 'container'..i,
                        label = 'Container #'..i,
                        slots = 10,
                        weight = 8000,
                        owner = false
                    }
                    exports.ox_inventory:RegisterStash(stash.id, stash.label, stash.slots, stash.weight, stash.owner)
                end
            end
        end
    end
end)

local allEvents = {
    ["ContainerRobbery:server:RegisterStash"]   = false,
    ["ContainerRobbery:server:Status"]          = false,
    ["ContainerRobbery:server:RestartZone"]     = false,
    ["ContainerRobbery:server:UpdateDurability"]= false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterServerEvent('ContainerRobbery:server:RegisterStash', function(id)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    RegisterStash()
end)

RegisterServerEvent('ContainerRobbery:server:RestartZone', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    Config.currentZone = tonumber(data)
end)

RegisterServerEvent('ContainerRobbery:server:Status', function(type, id)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    
    if type == 'complete' then
        for i, v in pairs(Config.zone[Config.currentZone]) do
            if i == id then
                while not v.stash do Wait(100) RegisterStash() end
                v.status = true

                local serverHour = tonumber(os.date('%H'))
                local randomSlot, randomCount = 1, 1
                if serverHour >= 0 and serverHour < 8 then
                    randomCount = 2
                    randomSlot  = 1
                end
                if serverHour >= 8 and serverHour < 18 then
                    randomCount = 2
                    randomSlot  = 1
                end
                if serverHour >= 18 and serverHour < 24 then
                    randomCount = math.random(3, 6)
                    randomSlot  = 3
                end
                local returnItem = RandomItem(v.stash, randomSlot, randomCount)
                
                local logs = '\n\n[Vật phẩm có trong Container]'
                for _, data in pairs(returnItem) do
                    logs = ('%s\nItem: %s - Count: %s'):format(logs, data.name, data.count)
                end

                local data = {
                    color = 'green',
                    title = ('%s - Robbery complete'):format(xPlayer.getName()),
                    content = ('**%s** đã phá **thành công** khóa Container #%s.\n%s'):format(xPlayer.getName(), id, logs)
                }
                TriggerEvent('AdminLog:server:AddLog', 'container', data.color, data.title, data.content)
                break
            end
        end
    elseif type == 'fail' then
        local count = 0
        for i, v in pairs(GetPlayers()) do
            if Player(v).state.factionCategory == 'police' then
                if Player(v).state.RobberyNotice then
                    TriggerClientEvent('ContainerRobbery:client:SendClientMessage', v, ('~r~[CCTV]~w~ Tại ~r~cảng Terminal~w~ đang có đối tượng phá khóa thùng Container ~r~(%s)~w~.'):format(os.date("%X")))
                    count = count + 1
                end
            end
        end
        local data = {
            color = 'red',
            title = ('%s - Robbery Fail'):format(xPlayer.getName()),
            content = ('**%s** đã **thất bại** trong việc phá khóa Container\n\
                        CCTV đã thông báo đến %s Police trong máy chủ.'):format(xPlayer.getName(), count)
        }
        TriggerEvent('AdminLog:server:AddLog', 'container', data.color, data.title, data.content)
    elseif type == 'breaking' then
        for i, v in pairs(Config.zone[Config.currentZone]) do
            if i == id then
                v.breaking = not v.breaking
            end
        end
    end
end)

RegisterServerEvent('ContainerRobbery:server:UpdateDurability', function(slot, durability)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local ox_inventory = exports.ox_inventory
 
    ox_inventory:SetDurability(source, slot, durability)
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        local breaked = 0
        for i, v in pairs(Config.zone[Config.currentZone]) do
            if v.status then
                breaked += 1
            end
        end
        if breaked == #Config.zone[Config.currentZone] then
            local random = math.random(1, Config.totalZone)
            while random == Config.currentZone do
                random = math.random(1, Config.totalZone)
            end
            Wait(10000)
            Config.currentZone = random
            for i, v in pairs(Config.zone[Config.currentZone]) do
                if v.status then
                    v.status = false
                    v.timing = Config.Timing
                end
            end
            TriggerEvent('AdminLog:server:AddLog', 'container', 'green', 'THAY ĐỔI VỊ TRÍ KHU VỰC', ('Hệ thống đã thay đổi sang khu vực %s.'):format(random))
        end
    end
end)

function RegisterStash()
    for i, v in pairs(Config.zone[Config.currentZone]) do
        if not v.stash then
            local stash = {
                id = 'container'..i,
                label = 'Container #'..i,
                slots = 5,
                weight = 8000,
                owner = false
            }
            exports.ox_inventory:RegisterStash(stash.id, stash.label, stash.slots, stash.weight, stash.owner)
            v.stash = 'container'..i
        end
    end
end

function RandomItem(stash, slot, count)
    local returnItem = {}
    for i = 1, slot do
        local random = math.random(224)
        local special = math.random(10)
        for _, v in pairs(Config.item) do
            if special == 8 and v.special then
                random = math.random(10)
                if v.rateMin < random and v.rateMax > random then
                    exports.ox_inventory:AddItem(stash, v.name, 1, v.metadata)
                    break
                end
            end
            if v.rateMin < random and v.rateMax > random then
                local rand = math.random(2, 5)
                exports.ox_inventory:AddItem(stash, v.name, rand)
                table.insert(returnItem, {name = v.name, count = rand})
                break
            end
        end
    end
    return returnItem
end