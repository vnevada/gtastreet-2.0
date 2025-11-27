fx_version 'cerulean'
game 'gta5'
lua54 'yes'

description 'A Controller for all Items used'
version '1.0.0'

client_scripts {
    'cl.lua',
    'lockpick/cl.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'sv.lua',
    'lockpick/sv.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

dependencies {
    'ox_inventory',
    'ox_doorlock',
}

