fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'
version     '1.0.0'

client_scripts {
    'client/*.lua',
    'client/interaction/*.lua',
    
    '@PolyZone/client.lua',
    '@PolyZone/BoxZone.lua',
    '@PolyZone/EntityZone.lua',
    '@PolyZone/CircleZone.lua',
    '@PolyZone/ComboZone.lua',
}

server_script {
    'server/**.lua',
    
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/**.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}