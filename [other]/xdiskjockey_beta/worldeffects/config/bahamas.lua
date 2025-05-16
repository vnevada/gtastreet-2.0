local smokeHeight = 31.5


-- The key must be same like in Config.MixerList otherwise it wont show in mixer
Config.WorldEffects["Bahama Mamas"] = {
    effects = {
        {
            label = "Sparklers",
            name = Effects.SPARKLERS,

            ButtonType = ButtonType.BUTTON,

            -- this variable will work only with Button type effects
            RemoveAfterTime = 10000,

            -- this is working for both vanilla unicorn + gabz map aswell
            position = {
                {
                    mixerPosition = vec3(-1389.742, -605.194, 31.518),
                    particlesPosition = {
                        { pos = vec3(-1392.263, -604.283, 32.390), rot = vector4(0, 0, 0, 0.1) },
                        { pos = vec3(-1395.812, -608.019, 31.483), rot = vector4(0, 0, 0, 0.1) },
                        { pos = vec3(-1404.199, -600.798, 35.363), rot = vector4(0, 0, 0, 0.1) },
                        { pos = vec3(-1407.393, -610.357, 35.363), rot = vector4(0, 0, 0, 0.1) },
                        { pos = vec3(-1386.826, -606.239, 30.214), rot = vector4(0, 0, 0, 0.1) },
                        { pos = vec3(-1392.193, -604.169, 30.214), rot = vector4(0, 0, 0, 0.1) },

                    }
                },
            },
        },

        {
            label = "Smoke floor",
            name = Effects.SMOKE_FLOOR,

            ButtonType = ButtonType.TOGGLE,

            -- this is working for both vanilla unicorn + gabz map aswell
            position = {
                {
                    mixerPosition = vec3(-1389.742, -605.194, 31.518),
                    particlesPosition = {
                        { pos = vector3(-1397.294, -601.306, smokeHeight), rot = vector4(0, 0, 0, 1.2) },
                        { pos = vector3(-1402.125, -611.069, smokeHeight), rot = vector4(0, 0, 0, 1.2) },

                        { pos = vector3(-1398.520, -617.804, smokeHeight), rot = vector4(0, 0, 0, 1.2) },
                    }
                },
            },
        },

        {
            label = "Gold bars",
            name = Effects.YELLOW_BAR,

            ButtonType = ButtonType.TOGGLE,

            position = {
                {
                    mixerPosition = vec3(-1389.742, -605.194, 31.518),
                    particlesPosition = {
                        { pos = vector3(-1390.529, -615.386, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                        { pos = vector3(-1395.138, -613.619, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                    }
                },
            },
        },

        {
            label = "Red bars",
            name = Effects.RED_BAR,

            ButtonType = ButtonType.TOGGLE,

            position = {
                {
                    mixerPosition = vec3(-1389.742, -605.194, 31.518),
                    particlesPosition = {
                        { pos = vector3(-1390.529, -615.386, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                        { pos = vector3(-1395.138, -613.619, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                    }
                },
            },
        },

        {
            label = "RGB",
            name = Effects.RGB,

            ButtonType = ButtonType.TOGGLE,

            position = {
                {
                    mixerPosition = vec3(-1389.742, -605.194, 31.518),
                    particlesPosition = {
                        { pos = vector3(-1403.655, -617.778, 30.214), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                        { pos = vector3(-1392.158, -593.706, 30.213), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                        { pos = vector3(-1400.717, -620.888, 35.363), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                    }
                },
            },
        },
    },
}

CreateThread(function()
    local breakme = 10
    while not IsResourceOnServer("cfx-gabz-bahama") do
        Wait(1000)
        breakme = breakme - 1
        if breakme == 0 then
            return
        end
    end

    local subtractSmokeZ = 3
    Config.WorldEffects["Bahama Mamas"] = {
        effects = {
            {
                label = "Smoke floor",
                name = Effects.SMOKE_FLOOR,

                ButtonType = ButtonType.TOGGLE,

                -- this is working for both vanilla unicorn + gabz map aswell
                position = {
                    {
                        mixerPosition = vector3(-1389.32, -615.96, 29.72),
                        particlesPosition = {
                            { pos = vector3(-1397.294, -601.306, smokeHeight), rot = vector4(0, 0, 0, 1.2) },
                            { pos = vector3(-1402.125, -611.069, smokeHeight), rot = vector4(0, 0, 0, 1.2) },

                            { pos = vector3(-1398.520, -617.804, smokeHeight), rot = vector4(0, 0, 0, 1.2) },
                        }
                    },
                },
            },

            {
                label = "Sparklers",
                name = Effects.SPARKLERS,

                ButtonType = ButtonType.BUTTON,

                -- this variable will work only with Button type effects
                RemoveAfterTime = 10000,

                position = {
                    {
                        mixerPosition = vector3(-1389.32, -615.96, 29.72),
                        particlesPosition = {
                            { pos = vector3(-1403.74,-602.07,30.7), rot = vector4(0.0, 0, 0, 0.5) },
                            { pos = vector3(-1399.11,-598.92,30.7), rot = vector4(0.0, 0, 0, 0.5) },
                        }
                    },
                },
            },

            {
                label = "Gold bars",
                name = Effects.YELLOW_BAR,

                ButtonType = ButtonType.TOGGLE,

                position = {
                    {
                        mixerPosition = vector3(-1389.32, -615.96, 29.72),
                        particlesPosition = {
                            { pos = vector3(-1390.529, -615.386, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                            { pos = vector3(-1395.138, -613.619, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                        }
                    },
                },
            },

            {
                label = "Red bars",
                name = Effects.RED_BAR,

                ButtonType = ButtonType.TOGGLE,

                position = {
                    {
                        mixerPosition = vector3(-1389.32, -615.96, 29.72),
                        particlesPosition = {
                            { pos = vector3(-1390.529, -615.386, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                            { pos = vector3(-1395.138, -613.619, 30.214), rot = vector4(90.0, 0, 0, 1.0) },
                        }
                    },
                },
            },

            {
                label = "RGB",
                name = Effects.RGB,

                ButtonType = ButtonType.TOGGLE,

                position = {
                    {
                        mixerPosition = vector3(-1389.32, -615.96, 29.72),
                        particlesPosition = {
                            -- intensity, how fast the colors are changing                        { pos = vector3(-1393.256, -617.432, 30.214), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },

                            { pos = vector3(-1403.655, -617.778, 30.214), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                            { pos = vector3(-1392.158, -593.706, 30.213), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                            { pos = vector3(-1400.717, -620.888, 35.363), rot = vector4(0.0, 0, 0, 0.0), intensity = 10.0, lerpColor = 1.0, },
                        }
                    },
                },
            },
        },
    }
end, "thread for checking for certain assets on server and updating the config accordingly")