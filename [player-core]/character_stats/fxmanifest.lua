fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/sv.lua'
}

client_scripts {
    'client/cl.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}



dependency {
    'cd_easytime'
}