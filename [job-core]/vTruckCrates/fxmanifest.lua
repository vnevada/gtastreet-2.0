fx_version  'adamant'
game        'gta5'
lua54       'yes'

author 'v.cartier'

client_scripts {
    'client/*.lua',
}

server_scripts {
    'server/*.lua',

    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}

exports {
    'ShowMenu',
    'IsPlayerCrateMenu',
    'CloseMenu',
}

ui_page 'web/index.html'

files {
	'web/**',
}