fx_version  'adamant'
game        'gta5'
lua54       'yes'

author 'v.cartier'

client_scripts {
    '@PolyZone/client.lua',
    '@PolyZone/BoxZone.lua',
    '@PolyZone/EntityZone.lua',
    '@PolyZone/CircleZone.lua',
    '@PolyZone/ComboZone.lua',

    'client/**.lua',
}

server_scripts {
    'server.lua',
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'config.lua',

    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}

exports {
    'GetPlayerInGarage',
    'GetGarageName'
}