fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'config.lua',
    'client.lua',

    'weed/client.lua',
    'cocaine/client.lua',
    'heroine/client.lua',
    'methamphetamine/client.lua',
}

server_scripts {
    'config.lua',
    'server.lua',

    'weed/server.lua',
    'cocaine/server.lua',
    'heroine/server.lua',
    'methamphetamine/server.lua',
    
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}