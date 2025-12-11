fx_version  'adamant'
game        'gta5'
lua54       'yes'

author 'v.cartier'

client_scripts {
    'main/client.lua',
    'function/client.lua',
}

server_scripts {
    'main/server.lua',
    'function/server.lua',
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
    '@vCore/shared/init.lua',
}

exports {
    'IsPlayerOwnedVehicle',
    'GetVehiclePersonalData',
    'SpawnVehicle',
    'RemoveVehicle',
}

ui_page 'NUI/index.html'

files {
	'NUI/index.html',
	'NUI/style.css',
    'NUI/font/JosefinSans-Bold.ttf',
	'NUI/JS/**.js',
	'NUI/imgs/**.png'
}

dependency 'vCore'