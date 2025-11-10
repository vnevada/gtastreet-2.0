Config = {}

Config.Animations = {
    police = {
        title = 'Rút từ hông của bạn',
        description = 'Thiết lập animation rút súng kiểu cảnh sát!',
        anim = { 'reaction@intimidation@cop@unarmed', 'intro', 200, 'reaction@intimidation@cop@unarmed', 'outro', 200 }
    },
    default_ox = {
        title = 'Rút từ phía sau lưng',
        description = 'Thiết lập animation mặc định!',
        anim = { 'reaction@intimidation@1h', 'intro', 1200, 'reaction@intimidation@1h', 'outro', 1400 }
    },
    pistol = {
        title = 'Rút từ phía trước',
        description = 'Thiết lập animation rút súng ngắn từ trước!',
        anim = { 'weaponanimation@wlz', 'wlz_clip', 400, 'weaponanimation@wlz', 'wlz_clip', 450 }
    },
    rifle = {
        title = 'Rút từ ngực',
        description = 'Thiết lập animation rút súng từ trước ngực!',
        anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
    },
    heavy = {
        title = 'Heavy Weapon Animation',
        description = 'Animation for heavy weapons',
        anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
    },
    shotgun = {
        title = 'Shotgun Animation',
        description = 'Animation dành cho các loại shotgun',
        anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
    },
    smg = {
        title = 'SMG Animation',
        description = 'Animation dành cho các loại súng tiểu liên (SMG)',
        anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
    },
    melee = {
        title = 'Melee Animation',
        description = 'Animation dành cho các loại vũ khí cận chiến',
        anim = { 'melee@holster', 'unholster', 200, 'melee@holster', 'holster', 600 }
    }
}

Config.Groups = {
    "GROUP_PISTOL",
    "GROUP_HEAVY",
    "GROUP_SHOTGUN",
    "GROUP_RIFLE",
    "GROUP_SMG",
    "GROUP_MELEE",
    "GROUP_STUNGUN"
}

Config.DefaultAnimations = {
    [`GROUP_PISTOL`] = 'pistol',
    [`GROUP_HEAVY`] = 'heavy',
    [`GROUP_SHOTGUN`] = 'shotgun',
    [`GROUP_RIFLE`] = 'rifle',
    [`GROUP_SMG`] = 'smg',
    [`GROUP_MELEE`] = 'melee',
    [`GROUP_STUNGUN`] = 'pistol'
}

Config.FallbackAnim = { 'reaction@intimidation@1h', 'intro', 1200, 'reaction@intimidation@1h', 'outro', 1400 }
