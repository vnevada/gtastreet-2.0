vlib = exports.core_function

Config = {}

Config.Debug = true

Config.Default = {
    ['Lockpick'] = { Pin =  5, Difficulty = 2},
    ['Breakin']  = { Pin =  5, Difficulty = 2}
}

Config.Alarm = {
    [1] = {
        Name = 'Standard Alarm',
        Alarm = 15000,
        Report = true,
        Sensitivity = false, --- Sensitivity thành false: Honk & Report sẽ hoạt động khi /lockpick.
                             --- Sensitivity thành true:  Honk & Report sẽ khởi động khi /breakin.
    },
    [2] = {
        Name = 'Advanced Alarm',
        Alarm = 30000,
        Report = true,
        Sensitivity = false,
    },
    [3] = {
        Name = 'High-class Alarm',
        Alarm = 60000,
        Report = true,
        Sensitivity = true,
    },
}

Config.Lock = {
    [1] = {
        Name = 'Standard Lock',
        Lockpick = { Difficulty = 3, Pin = 6 }
    },
    [2] = {
        Name = 'Advanced Lock',
        Lockpick = { Difficulty = 2, Pin = 9 }
    },
    [3] = {
        Name = 'High-class Lock',
        Lockpick = { Difficulty = 1, Pin = 9 }
    },
}


Config.Installation = {
    Durration = 2000,
}

Config.Meele = {
    ['WEAPON_BAT'] = `WEAPON_BAT`,
    ['WEAPON_CROWBAR'] = `WEAPON_CROWBAR`,
    ['WEAPON_HAMMER'] = `WEAPON_HAMMER`,
    ['WEAPON_HATCHET'] = `WEAPON_HATCHET`,
    ['WEAPON_MACHETE'] = `WEAPON_MACHETE`,
    ['WEAPON_NIGHTSTICK'] = `WEAPON_NIGHTSTICK`,
    ['WEAPON_WRENCH'] = `WEAPON_WRENCH`,
    ['WEAPON_BATTLEAXE'] = `WEAPON_BATTLEAXE`,
    ['WEAPON_BATON'] = `WEAPON_BATON`,
}