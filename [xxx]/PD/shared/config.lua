Config = {}

--Animation
Config.CuffAnims = {
    Aggressive = {
        Cop = {dict = "mp_arrest_paired", anim = "cop_p2_back_left", duration = 4000},
        Target = {dict = "mp_arrest_paired", anim = "crook_p2_back_left", duration = 4500}
    },
    Normal = {
        Cop = {dict = "mp_arresting", anim = "a_uncuff", duration = 2000}
    },
    Idle = {dict = "mp_arresting", anim = "idle"},
    UncuffReaction = {dict = "mp_arresting", anim = "b_uncuff"}
}

--Object model
Config.CuffModels = {
    cuffs = `police_cuffs`
}

--Object offset
Config.AttachOffset = {
    cuffs = {
        x = 0.01, y = 0.03, z = 0.0,
        rotX = 10.0, rotY = 115.0, rotZ = -65.0
    }
}

--Giới hạn
Config.MaxCuffDistance = 3.0
