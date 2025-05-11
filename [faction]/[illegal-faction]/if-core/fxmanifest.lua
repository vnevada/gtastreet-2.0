fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

shared_scripts {    
    '@oxmysql/lib/MySQL.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}