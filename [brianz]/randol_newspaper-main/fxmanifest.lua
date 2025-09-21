fx_version 'cerulean'
game 'gta5'

author 'Randolio'
description 'Newspaper Delivery.'

shared_scripts {
    'config.lua',
    'logs.lua',
    'shared.lua',
    '@ox_lib/init.lua',
}

client_scripts {
    'bridge/client/**.lua',
    'cl_delivery.lua',
}

server_scripts {
    'bridge/server/**.lua',
    'sv_delivery.lua',
}

lua54 'yes'
