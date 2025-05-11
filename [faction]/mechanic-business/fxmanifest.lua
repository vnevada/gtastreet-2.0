fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client/**/client.lua',
    'client/function.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',

    'server/**/server.lua'
} 

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}