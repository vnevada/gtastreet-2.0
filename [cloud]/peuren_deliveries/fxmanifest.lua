fx_version 'cerulean'
game 'gta5'

this_is_a_map 'yes'

author 'PEUREN DEVELOPMENT - peuren.dev'
version '0.0.1'
lua54 'yes'

client_scripts { 'client/**/**' }
shared_scripts { 'shared/sh_main.lua', 'shared/sh_locations.lua'  }
server_scripts { 'server/**/**' }

files { 
    'locales/*.json', 
    "web/dist/**/*",
	'data/handling.meta',
    'data/vehicles.meta',
    'data/carvariations.meta',
}

data_file 'DLC_ITYP_REQUEST' 'stream/box.ytyp'
dependency 'peuren_lib'

-- ui_page "http://localhost:5173/"
ui_page "web/dist/index.html"

data_file 'VEHICLE_LAYOUTS_FILE' 'data/vehiclelayouts.meta'
data_file 'VEHICLE_LAYOUTS_FILE' 'data/vehiclelayouts_newsvan.meta'
data_file 'CARCOLS_FILE' 'data/carcols.meta'
data_file 'HANDLING_FILE' 'data/handling.meta'
data_file 'VEHICLE_METADATA_FILE' 'data/vehicles.meta'
data_file 'VEHICLE_VARIATION_FILE' 'data/carvariations.meta'

escrow_ignore { '**/**' }
dependency '/assetpacks'
dependency '/assetpacks'