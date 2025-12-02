Config.GarageThemes = {
    {
        GarageThemeImage = 'garage2.png',-- web/assets/*.png
        GarageLabel = 'Premium Garage',
        Ipl = 'qua_int_placement_xm3_interior_1_dlc_int_02_xm3_milo_', -- If you don't know IPL, you can write nil.
        InHouse = false, -- Activate this if the garage is inside the house.
        GarageEnterCoord = vector4(519.7830, -2638.7751, -38.6916, 343.2502),
        GarageParkCoords = {
            {State = false, Coord = vec4(514.4383, -2612.6721, -39.0003, 274.1918)},
            {State = false, Coord = vec4(514.4879, -2616.6702, -39.0006, 274.1838)},
            {State = false, Coord = vec4(514.3720, -2620.6768, -39.0003, 274.1891)},
            {State = false, Coord = vec4(514.3495, -2624.6777, -39.0005, 274.1892)},
            {State = false, Coord = vec4(514.4037, -2628.6765, -39.0002, 274.1837)},
            {State = false, Coord = vec4(514.3548, -2632.6812, -39.0005, 274.1834)},
            {State = false, Coord = vec4(523.8234, -2612.4009, -39.0002, 99.1836)},
            {State = false, Coord = vec4(525.1952, -2616.7732, -39.0016, 93.8991)},
            {State = false, Coord = vec4(525.2364, -2620.6472, -38.9987, 92.5212)},
            {State = false, Coord = vec4(525.1260, -2624.6538, -38.9999, 92.5225)},
            {State = false, Coord = vec4(525.3015, -2628.6465, -39.0003, 92.5232)},
            {State = false, Coord = vec4(525.2893, -2632.6470, -39.0004, 92.5235)},
        },
        
        GarageThemes = {
            {IPL = 'red', Price = 10}
        }
    },

    {
        GarageThemeImage = 'garage.png',
        GarageLabel = 'GarageHouse',
        InHouse = 'GarageHouse',
        Ipl = 'qua_garagehouse_milo',
        GarageEnterCoord = vec4(34.9580, -682.1025, 265.2764, 94.0523),
        GarageParkCoords = {
            {State = false, Coord = vec4(22.7143, -677.7077, 265.2823, 186.1259)},
            {State = false, Coord = vec4(23.7760, -689.0375, 265.2826, 4.5283)},
            {State = false, Coord = vec4(13.7212, -677.7878, 265.2820, 184.3751)},
            {State = false, Coord = vec4(14.7638, -688.7426, 265.2823, 4.0162)},
            {State = false, Coord = vec4(4.9054, -679.4103, 265.2830, 184.9932)},
            {State = false, Coord = vec4(5.6571, -689.7520, 265.2829, 4.7334)},
            {State = false, Coord = vec4(-15.2186, -685.1269, 265.2824, 97.3613)},
        },

        GarageThemes = false
    }
}