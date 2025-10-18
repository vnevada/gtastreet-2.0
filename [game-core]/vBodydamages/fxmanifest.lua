fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'
version     '1.0.0'


shared_scripts {
    'shared/config.lua',
    'shared/**.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

client_scripts {
    'client/**.lua',
}

server_script {
    'server/**.lua',
    
    '@oxmysql/lib/MySQL.lua',
}



ui_page 'web/index.html'

files {
	'web/*',
}