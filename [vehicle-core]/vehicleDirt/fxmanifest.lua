fx_version 'cerulean'
game 'gta5'
lua54 'yes'


version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
    '@oxmysql/lib/MySQL.lua',
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'es_extended',
    'ox_lib',
    'oxmysql'
}