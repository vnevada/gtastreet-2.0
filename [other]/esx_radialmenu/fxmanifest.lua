fx_version 'cerulean'
game 'gta5'

description 'QB-RadialMenu REWORKED FOR ESX BY aymantv.tebex.io'
version '1.0.0'

ui_page 'html/index.html'

client_scripts {
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}

files {
    'html/index.html',
    'html/css/main.css',
    'html/js/main.js',
    'html/js/RadialMenu.js',
}

shared_scripts { 
	'@es_extended/imports.lua', -- uncomment this if you're using ESX Legacy | leave it commented if you're using ESX 1.2 or below
	'config.lua'
}
