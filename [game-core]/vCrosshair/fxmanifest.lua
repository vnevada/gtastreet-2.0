fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier - lavie'
description "Crosshair system"
version     '1.0.0'

client_scripts {
    'client/**.lua',
}

server_script {
    'server/**.lua',

    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/**.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'web/index.html'

files {
	'web/*',
    'web/**/*'
}


