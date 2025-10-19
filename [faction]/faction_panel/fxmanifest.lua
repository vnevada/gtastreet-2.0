fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client.lua',
    'data/client.lua',
    'vehicles/client.lua',
    'lockers/client.lua',

    'business/client.lua'
}

server_scripts {
    'server.lua',
    '@oxmysql/lib/MySQL.lua',
    'data/server.lua',
    'vehicles/server.lua',
    'lockers/server.lua',

    'business/server.lua'
} 

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

export {
    'GetPlayerPermission',
    'ExportFactionData',
}

ui_page 'NUI/index.html'

files {
	'NUI/index.html',
	'NUI/style.css',
	'NUI/JS/**.js',
	'NUI/images/**.png'
}

dependency 'vCore'