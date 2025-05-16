fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.nevada'

client_scripts {
    'client/**.lua',
}

server_scripts {
    'server/**.lua',

    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/**.lua',

    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}