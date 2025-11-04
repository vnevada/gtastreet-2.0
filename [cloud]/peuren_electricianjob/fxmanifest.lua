fx_version 'cerulean'
game 'gta5'

author 'PEUREN DEVELOPMENT - peuren.dev'
lua54 'yes'

client_scripts { 
    'client/**/**',
    'data/names.lua'
}

shared_scripts {
    'shared/sh_main.lua',
    'shared/sh_skills.lua',
    'shared/sh_minigames.lua',
    'shared/sh_locations.lua',
    'shared/sh_laptops.lua',
}

server_scripts {
    'server/**/**'
}

files {
    'locales/*.json',
    'web/dist/**/**',
    "audioconfig/*.dat151.rel",
	"audioconfig/*.dat54.rel",
	"audioconfig/*.dat10.rel",
	"audioconfig/sfx/**/*.awc",
	'data/**',
}

dependency 'peuren_lib'

-- ui_page "http://localhost:5173/"
ui_page "web/dist/index.html"

--Credits for the default nspeedo model used <3: https://www.gta5-mods.com/vehicles/vapid-speedo-express-add-on-liveries

data_file "AUDIO_SYNTHDATA" "audioconfig/nspeedo_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/nspeedo_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/nspeedo_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_nspeedo"

data_file 'HANDLING_FILE' 'data/handling.meta'
data_file 'VEHICLE_METADATA_FILE' 'data/vehicles.meta'
data_file 'CARCOLS_FILE' 'data/carcols.meta'
data_file 'VEHICLE_VARIATION_FILE' 'data/carvariations.meta'

escrow_ignore { '**/**' }
dependency '/assetpacks'
dependency '/assetpacks'