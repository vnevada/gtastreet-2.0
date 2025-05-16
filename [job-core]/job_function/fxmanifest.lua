fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

server_scripts {
    'server/sv.lua'
}

client_scripts {
    'client/cl.lua'
}

shared_scripts {
    '@oxmysql/lib/MySQL.lua',
    '@es_extended/imports.lua'
}

export {
    'SetPlayerJob',
    'GetPlayerJob'
}