fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client/**/client.lua',
    'client/function.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/**/server.lua',
    'client/function.lua',

}

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}