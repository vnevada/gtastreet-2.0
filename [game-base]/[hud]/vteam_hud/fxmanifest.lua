fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'
description 'House System'
version     '1.0.0'

client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

shared_scripts {
    '@es_extended/imports.lua'
}

ui_page 'ui/index.html'

files {
	'ui/index.html',
	'ui/**.css',
	'ui/app.js',
}