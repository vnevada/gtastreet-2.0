fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client.lua'
}

exports {
    'IsPlayerInArrest',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}