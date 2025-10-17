fx_version 'cerulean'
games { 'gta5' }
lua54 'yes'

description 'wheel damage'
version '1.0'

server_scripts {
    'config.lua',
    'server/server.lua',
}

client_scripts {
    'config.lua',
    'client/client.lua',
    'client/editable/editable.lua',
}


dependency '/assetpacks'