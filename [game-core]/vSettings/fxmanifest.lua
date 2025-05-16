fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client/**.lua',
}

server_script {
    '@oxmysql/lib/MySQL.lua',
    'server/**.lua'   
}

shared_scripts {
    'shared/**.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

exports {
    'ShowPlayerOutfit'
}

ui_page 'web/index.html'

files {
	'web/*',
}