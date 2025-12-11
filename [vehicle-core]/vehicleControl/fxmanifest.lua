fx_version  'adamant'
game        'gta5'
lua54       'yes'

author 'v.cartier'

client_scripts {
    'client.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua',
}

server_exports {
    'SetVehicleEngine',
    'SetPlayerKeys'
}

client_export 'ClientAddKey'

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}