fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client/nui.lua',
    'client/*.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua',
}

shared_scripts {
    'shared/config.lua',
    'shared/function.lua',
    'shared/VehicleList.lua',

    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}

ui_page 'web/index.html'

files {
	'web/*',
	'web/**',
}