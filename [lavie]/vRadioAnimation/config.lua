Config = {}

Config.DisableInVehicle = true
Config.DisableWhenDead = true

Config.Anims = {
    ['left'] = {
        name = "Cầm tay trái (Prop)",
        animDict = "anim@radio_left",
        animAnim = "radio_left_clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 60309,
            xPos = 0.0750, 
            yPos = 0.0470, 
            zPos = 0.0110, 
            xRot = -97.9442, 
            yRot = 3.7058, 
            zRot = -23.2367,
        }
    },
    ['right'] = {
        name = "Cầm tay phải (Prop)",
        animDict = "anim@male@holding_radio",
        animAnim = "holding_radio_clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 28422,
            xPos = 0.0750,
            yPos = 0.0230,
            zPos = -0.0230,
            xRot = -90.0000,
            yRot = 0.0,
            zRot = -59.9999,
        }
    },
    ['default'] = {
        name = "Default (Only Anim)",
        animDict = "random@arrests",
        animAnim = "generic_radio_enter",
        playAnimArgs = { 8.0, 2.0, -1, 50, 2.0, 0, 0, 0 }, -- speed, speedMultiplier, duration, flag, playbackRate, lockX, lockY, lockZ
        stopAnimArgs = { -4.0 }, -- blendOut
    },
    ['default2'] = {
        name = "Default 2 (Only Anim)",
        animDict = "anim@cop_mic_pose_001",
        animAnim = "chest_mic",
    },
    ['pradioa'] = {
        name = "New Radio 1",
        animDict = "pazeee@radioa@animations",
        animAnim = "pazeee@radioa@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = -0.010,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    },
    ['pradiob'] = {
        name = "New Radio 2",
        animDict = "pazeee@radiob@animations",
        animAnim = "pazeee@radiob@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 18905,
            xPos = 0.141,
            yPos = 0.066,
            zPos = 0.0110,
            xRot = -120.8,
            yRot = -33.752,
            zRot = -32.259,
        }
    },
    ['pradioc'] = {
        name = "New Radio 3",
        animDict = "pazeee@radioc@animations",
        animAnim = "pazeee@radioc@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = 0.0,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    },
    ['pradiod'] = {
        name = "New Radio 4",
        animDict = "pazeee@radiod@animations",
        animAnim = "pazeee@radiod@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 18905,
            xPos = 0.154,
            yPos = 0.067,
            zPos = 0.010,
            xRot = -120.8,
            yRot = -33.752,
            zRot = -32.259,
        }
    },
    ['pradioe'] = {
        name = "New Radio 5",
        animDict = "pazeee@radioe@animations",
        animAnim = "pazeee@radioe@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = 0.0,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    },
    ['pradiof'] = {
        name = "New Radio 6",
        animDict = "pazeee@radiof@animations",
        animAnim = "pazeee@radiof@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 18905,
            xPos = 0.154,
            yPos = 0.067,
            zPos = 0.010,
            xRot = -120.8,
            yRot = -33.752,
            zRot = -32.259,
        }
    },
    ['pradiog'] = {
        name = "New Radio 7",
        animDict = "pazeee@radiog@animations",
        animAnim = "pazeee@radiog@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = -0.010,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    },
    ['pradioh'] = {
        name = "New Radio 8",
        animDict = "pazeee@radioh@animations",
        animAnim = "pazeee@radioh@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 18905,
            xPos = 0.154,
            yPos = 0.067,
            zPos = 0.010,
            xRot = -120.8,
            yRot = -33.752,
            zRot = -32.259,
        }
    },
    ['pradioi'] = {
        name = "New Radio 9",
        animDict = "pazeee@radioi@animations",
        animAnim = "pazeee@radioi@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = 0.0,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    },
    ['pradioj'] = {
        name = "New Radio 10",
        animDict = "pazeee@radioj@animations",
        animAnim = "pazeee@radioj@clip",
        prop = 'prop_cs_hand_radio',
        AttachArguments = {
            Bone = 57005,
            xPos = 0.160,
            yPos = 0.060,
            zPos = 0.0,
            xRot = -119.52,
            yRot = -157.824,
            zRot = 46.041,
        }
    }
}

Config.CurrentAnim = Config.Anims['default']