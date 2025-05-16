fx_version 'cerulean'
game 'gta5'

client_scripts {
    'money/client.lua',
    'vehicle/client.lua',
}

exports {
    'SetHUDPlayer',
    'SetHUDMoney'
}

shared_scripts {
    '@es_extended/imports.lua',
}