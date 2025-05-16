fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    '@PolyZone/client.lua',
    '@PolyZone/BoxZone.lua',
    '@PolyZone/EntityZone.lua',
    '@PolyZone/CircleZone.lua',
    '@PolyZone/ComboZone.lua',
    
    'client/*.lua',
    'sellfish/client.lua',
    'data/fishconfig/cl.lua',
    'data/special_zone/cl.lua'
}


server_scripts {
    'server/*.lua',
    'sellfish/server.lua',
    'data/fishconfig/sv.lua',
    'data/special_zone/sv.lua',

    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/config.lua',

    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}

export {
    'GetPlayerFishing'
}

ui_page 'web/index.html'

files {
	'web/*',
}