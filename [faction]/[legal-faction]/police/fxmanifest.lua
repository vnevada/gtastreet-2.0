fx_version  'adamant'
game        'gta5'
lua54       'yes'

author      'v.cartier'

client_scripts {
    -- 'doors/config.lua',
    -- 'doors/client.lua',

    -- 'spikes/client.lua',
    'handcuff/client.lua',
    'tasergun/client.lua',
    'helicam/client.lua',
    'megaphone/client.lua',
    'tackles/client.lua',
    'client.lua'
}

server_scripts {
    -- 'doors/config.lua',
    -- 'doors/server.lua',

    -- 'spikes/server.lua',

    'handcuff/server.lua',
    'tasergun/server.lua',
    'helicam/server.lua',
    'megaphone/server.lua',
    'tackles/server.lua',
    'server.lua',
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {    
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

exports {
    'GetPlayerMegaphone'
}