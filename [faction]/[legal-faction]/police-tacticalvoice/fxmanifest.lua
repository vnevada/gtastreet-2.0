fx_version  'cerulean'
game        'gta5'
lua54       'yes'

client_scripts {
    'cl.lua',
    'notice/client.lua',
}

server_scripts {
    'sv.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
    '@oxmysql/lib/MySQL.lua',
}