fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'cartier'
description 'by V:TEAM'
version     '1.0.0'

client_scripts {
    'client.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'index.html'

files {
	'index.html',
	'style.css',
	'script.js',
    'blackscreen.png'
}