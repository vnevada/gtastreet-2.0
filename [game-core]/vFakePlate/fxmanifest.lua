fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'client/**.lua',
}

server_script {
    'server/**.lua',
    
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/config.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}
