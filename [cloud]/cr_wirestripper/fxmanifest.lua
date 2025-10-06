fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'cr_wirestripper'
author 'Crossroads Development'
description 'Strip wiring from map A/C units with skill checks, multi-framework & multi-inventory support'
version '1.2.0'


escrow_ignore {
  'config.lua',
  'locales/*.lua',
  'shared/*.lua',
}

shared_scripts {
  '@ox_lib/init.lua',        -- optional; soft dependency
  '@lation_ui/init.lua',     -- optional; if your using ox_lib & LationUI
  'config.lua',
  'locales/*.lua',
  'shared/bridge_*.lua',
}

client_scripts {
  'client/targets.lua',
  'client/dispatch.lua',
  'client/main.lua',
}

server_scripts {
  '@oxmysql/lib/MySQL.lua', -- optional future use; safe to leave
  'server/main.lua',
}

dependencies {
  -- Soft deps: any of these can be used; auto-switch via bridges
  -- 'qb-core', 'es_extended', 'qbx-core',
  -- 'ox_inventory', 'qb-inventory', 'ps-inventory',
  -- 'ox_target', 'qb-target',
  -- 'ox_lib', 'qb-menu', 'ps-ui', 'qb-skillbar'
}

provide 'cr_wirestripper'

dependency '/assetpacks'