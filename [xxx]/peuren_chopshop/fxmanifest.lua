fx_version 'cerulean'
game 'gta5'

this_is_a_map 'yes'

author 'PEUREN DEVELOPMENT - peuren.tebex.io'
version '0.0.1'
lua54 'yes'

shared_scripts { 'shared/sh_main.lua', 'shared/sh_tasks.lua', 'shared/sh_locations.lua', 'shared/sh_rewards.lua', 'shared/sh_carrying.lua'  }
client_scripts { 'client/adapter/tom_target.lua', 'client/**/**' }
server_scripts {  'shared/sh_apikeys.lua', 'server/**/**' }

files { 'locales/*.json', "web/build/**/*" }

dependencies { 'peuren_lib', 'tom_interaction' }

--ui_page "http://localhost:5173/"
ui_page "web/build/index.html"

escrow_ignore { '**/**' }
dependency '/assetpacks'
dependency '/assetpacks'