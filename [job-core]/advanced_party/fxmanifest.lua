fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.nevada'

client_scripts {
    'client.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',

    'server.lua'
}

shared_scripts {
    'config.lua',
    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}