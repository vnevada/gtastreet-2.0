fx_version 'cerulean'
game 'gta5'

author 'Maji'
description 'Smash and Grab - Vehicle item stealing system'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'bridge/init.lua',
    'bridge/client.lua',
    'client/*.lua'
}

server_scripts {
    'bridge/init.lua',
    'bridge/server.lua',
    'server/*.lua'
}

dependencies {
    'ox_target',
    'tom_interaction',
    'ox_lib'
}

lua54 'yes'
