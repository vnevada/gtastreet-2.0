fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client.lua',
    'function.lua',
}

server_script {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'   
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'nui/index.html'

files {
	'nui/index.html',
	'nui/style.css',
	'nui/app.js',
    'nui/images/**.png',
}