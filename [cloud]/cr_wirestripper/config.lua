Config = {}

Config.Models = {
  `prop_util_pole_01`,
  `prop_util_pole_02`,
  `prop_util_pole_03`,
  `prop_util_pole_04`,
  `prop_util_pole_05`,
}

Config.InteractionLabel    = 'Sửa cột điện'
Config.InteractionIcon     = 'fa-solid fa-screwdriver-wrench'
Config.InteractionDistance = 4.0

Config.RequiredItem = nil
Config.Rewards = {}

Config.Skill = {
  provider     = 'ox_lib',                
  inputs       = { 'w','a','s','d' },
  difficulties = { 'easy','easy','medium' },
  durationMs   = 6500,                     
}

Config.EntityCooldownSeconds = 3600        
Config.PlayerCooldownSeconds = 0           

Config.Shock = {
  enabled   = true,
  damage    = 5,
  ragdollMs = 2500,
  camShake  = 0.15,
  ptfxScale = 1.2,
}

Config.Framework = 'standalone'
Config.Inventory = 'standalone'
Config.Target    = 'auto'
Config.Menu      = 'auto'

Config.Dispatch = {
  mode   = 'none',
  chance = 0,
}

Config.PoliceRequirement = {
  enabled       = false,
  min           = 0,
  jobs          = { 'police' },
  requireOnDuty = false,
  message       = 'Not enough police on duty (%d/%d).',
}

Config.Debug = false
