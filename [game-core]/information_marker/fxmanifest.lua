fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'cartier'
description 'by V:TEAM'
version     '1.0.0'

client_scripts {
    'client.lua'
}

server_script {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'   
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'ui/index.html'

files {
	'ui/index.html',
	'ui/style.css',
	'ui/app.js',
	'ui/images/**.png'
}