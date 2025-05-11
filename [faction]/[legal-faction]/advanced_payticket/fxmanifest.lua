fx_version  'adamant'
game        'gta5'
lua54       'yes'
----------------------------------
author      'v.cartier'
----------------------------------
client_scripts {
    'client.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua',
}

shared_scripts {
    'config.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'NUI/index.html'

files {
	'NUI/index.html',
	'NUI/style.css',
	'NUI/JS/app.js',
}