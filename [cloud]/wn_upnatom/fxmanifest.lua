fx_version 'cerulean'
game 'gta5'

author 'mrshortyno'
description 'Up N Atom job for ESX and QB'
version '1.0.0'
lua54 'yes'

client_scripts {
    'client/*.lua',
}

server_scripts {
    'server/*.lua',
}

ui_page 'web/index.html'

files {
	'web/script.js',
	'web/index.html',
    'web/main.css',
}

shared_scripts {
	'@ox_lib/init.lua',
	'config.lua',
}

escrow_ignore {
    'locales/*.lua',
    'config.lua',
    'client/functions.lua',
    'server/functions.lua',
    'install/*.txt',
    'install/*.sql',
    'install/images/.png',
    'web/script.js',
	'web/index.html',
    'web/main.css',
    'web/upnatom_menu.png',
}

files {
	'locales/en.json'
}

dependency '/assetpacks'