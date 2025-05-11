fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'ticket/client.lua',
    'paytax/client.lua',
}

server_scripts {
    'ticket/server.lua',
    'paytax/server.lua',

    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'NUI/index.html'

files {
	'NUI/index.html',
	'NUI/css/**.css',
	'NUI/scripts/**.js',
	'NUI/**.png'
}