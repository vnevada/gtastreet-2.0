fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    'config.lua',

    'dmv/cl.lua',
    'impound/cl.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'dmv/sv.lua',
    'impound/sv.lua'
}

shared_scripts {
    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}

