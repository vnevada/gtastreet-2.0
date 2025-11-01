Config = {}

------------------------------------------------------------
-- 🧟 ZOMBIE SETTINGS
------------------------------------------------------------

Config.ZombieTypes = {
    normal = {
        models = { 'a_m_m_tramp_01', 'a_m_m_hillbilly_01', 'a_f_m_tramp_01' },
        damage = 15,
        speed = 1.8,
        ragdollChance = 10,
        clipsets = { "move_m@drunk@verydrunk" }
    },
    fast = {
        models = { 'a_m_y_runner_01', 'a_f_y_runner_01' },
        damage = 10,
        speed = 2.8,
        ragdollChance = 5,
        clipsets = { "move_m@drunk@moderatedrunk" }
    },
    tank = {
        models = { 'a_m_m_hillbilly_02', 'a_m_m_fatlatin_01' },
        damage = 25,
        speed = 1.1,
        ragdollChance = 80,
        clipsets = { "move_m@injured" }
    }
}

------------------------------------------------------------
-- ⚙️ SPAWN & AI (KHỚP client FX edition)
------------------------------------------------------------
Config.SpawnZombie       = 10    -- zombie tối đa quanh người chơi
Config.MinSpawnDistance  = 70
Config.MaxSpawnDistance  = 100
Config.DespawnDistance   = 150

-- hành vi tấn công
Config.ZombieAttackInterval = 900  -- ms
Config.ZombieDamage         = 25   -- sát thương mỗi cú cắn
Config.InfectChance         = 30   -- % bị phơi nhiễm khi bị cắn

-- nếu zombie-player giết người thì lây
Config.EnableDirectTransformOnKill = true

------------------------------------------------------------
-- 🚗 VEHICLE INTERACTION (nếu bạn thêm phần này sau)
------------------------------------------------------------
Config.ZombiesCanPullOut      = true  -- zombie kéo người khỏi xe
Config.PullOutChance          = 40    -- %
Config.VehicleDamageOnAttack  = 15    -- damage vào xe mỗi đòn
Config.VehicleAttackDistance  = 1.6
Config.VehiclePullOutDistance = 3.0
Config.PushForce              = 2.2
Config.DistanceTarget         = 5.0

------------------------------------------------------------
-- 👁️ VISION & HEARING
------------------------------------------------------------
Config.DayVisionDistance       = 100.0
Config.NightVisionDistance     = 60.0
Config.SearchTime              = 10000
Config.HearingRadius           = 250.0
Config.NoiseMemoryTime         = 15000
Config.FootstepsNoiseRadius    = 30.0
Config.VehicleHighSpeedNoise   = 100.0
Config.VehicleSpeedThreshold   = 15.0
Config.ClaxonNoiseRadius       = 80.0
Config.CollisionNoiseRadius    = 120.0
Config.CollisionSpeedDrop      = 10.0
Config.AttackRadius            = 500.0

------------------------------------------------------------
-- 🌍 MÔI TRƯỜNG (xoá NPC/xe)
------------------------------------------------------------
Config.EmptyWorld = true  -- giữ true vì client đã clear NPC & xe

------------------------------------------------------------
-- 💰 LOOT (off by default)
------------------------------------------------------------
Config.EnableZombieLoot  = false
Config.LootKey           = 38 -- E
Config.LootDistance      = 4.0
Config.ZombieLootItems = {
    { item = 'bandage', min = 1, max = 3, chance = 50 },
    { item = 'water',   min = 1, max = 2, chance = 30 },
    { item = 'bread',   min = 1, max = 2, chance = 20 }
}

------------------------------------------------------------
-- 📍 BLIPS & ZONES
------------------------------------------------------------
Config.ShowZombieBlips   = true
Config.ZombieBlipRadius  = 80.0
Config.ZombieBlip = {
    Sprite = 1,
    Colour = 1,
    Scale  = 0.7,
    Name   = "Zombie"
}

Config.ShowRedZoneBlips = true
Config.RedZoneBlip = {
    Sprite = 310,
    Colour = 1,
    Scale  = 1.0,
    Name   = "Red Zone"
}
Config.RedZones = {
    { coords = vector3(-2050.8552, -574.9294, 4.7846), radius = 800.0 },
}

Config.ShowSafeZoneBlips = true
Config.SafeZoneBlip = {
    Sprite = 305,
    Colour = 2,
    Scale  = 1.0,
    Name   = "Safe Zone"
}
Config.SafeZones = {
    { coords = vector3(-2080.5789, -500.3755, 6.8020), radius = 50.0 },
}

------------------------------------------------------------
-- 🧾 BẢO ĐẢM GIÁ TRỊ MẶC ĐỊNH
------------------------------------------------------------
Config.SpawnZombie       = Config.SpawnZombie       or 10
Config.MinSpawnDistance  = Config.MinSpawnDistance  or 80
Config.MaxSpawnDistance  = Config.MaxSpawnDistance  or 100
Config.DespawnDistance   = Config.DespawnDistance   or 120
Config.ZombieDamage      = Config.ZombieDamage      or 20
Config.InfectChance      = Config.InfectChance      or 30
