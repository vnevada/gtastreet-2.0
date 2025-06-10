Config = {}

-- Animation Cuff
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

-- Object Model (prop còng tay)
Config.CuffModels = {
    cuffs = `police_cuffs`
}

-- Offset attach object còng vào player
Config.AttachOffset = {
    cuffs = {
        x = 0.01, y = 0.03, z = 0.0,
        rotX = 10.0, rotY = 115.0, rotZ = -65.0
    }
}

-- Giới hạn khoảng cách cho phép còng / escort
Config.MaxCuffDistance = 3.0

-- Escort animation (người bị dắt)
Config.EscortAnim = {
    Dict = "anim@move_m@prisoner_cuffed",
    Anim = "walk"
}

-- Escort animation (cảnh sát dắt người)
Config.EscortPoliceAnim = {
    Dict = "amb@world_human_drinking@coffee@female@base",
    Anim = "base"
}
